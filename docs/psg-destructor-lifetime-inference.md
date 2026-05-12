# PSG Elaboration and Saturation for Destructor Lifetime Inference

## Design Analysis for Pimpl Object Lifecycle in Composer

---

## 1. Problem Statement

When Clef code constructs a C++ pimpl object via FidelityExtern, the PSG must infer where the destructor call belongs. Today, the Composer's escape analysis (`EscapeAnalysis.fs`) identifies four escape paths for allocating sites: `StackScoped`, `EscapesViaReturn`, `EscapesViaClosure`, `EscapesViaByRef`. The destructor placement follows directly from the escape classification:

| EscapeKind | Destructor Placement |
|-----------|---------------------|
| StackScoped | Scope exit of defining function |
| EscapesViaReturn | Caller's responsibility (no dtor in this function) |
| EscapesViaClosure (ByValue) | Copy ctor at capture site; dtor when closure env is reclaimed |
| EscapesViaClosure (ByRef) | Dtor at original scope exit (closure borrows, does not own) |
| EscapesViaByRef | Dtor at original scope exit (address taken, object pinned) |

The PSG must be elaborated and saturated to ensure that:

1. Pimpl construction sites are recognized as allocating sites
2. The escape analysis correctly classifies pimpl bindings
3. The destructor symbol is available as a coeffect at emission time
4. The witness can emit `func.call @ffi.<dtor>` at the correct scope boundary

## 2. Existing Infrastructure

### 2.1 EscapeAnalysis.fs

The escape analysis operates in two phases:

**Phase 1: `findAllocatingSites`** scans PSG nodes for allocation patterns:
- `DUConstruct` → `DUConstruction`
- `RecordExpr` → `RecordConstruction`
- String-returning `Application` → `StringReturningCall`
- `Lambda` with captures → `ClosureConstruction`

**Phase 2: `analyzeAllocSite`** determines escape kind per site:
- Closures always `EscapesViaReturn` (conservative)
- Others: check if the binding escapes the defining function scope
- Transitive return detection: if the value flows to a return node, it escapes

The key function `getEscapeKindOrDefault` defaults to `StackScoped` when no allocating site is detected. This default is important: pimpl objects that aren't recognized as allocating sites would get `StackScoped` by default, which happens to be the correct behavior for the common case.

### 2.2 SSAAssignment.fs (Coeffect Pre-computation)

SSA slots are pre-allocated per node during elaboration. The `ExternCall` path in `SSAAssignment.fs` computes slot counts based on argument types and return types:
- Direct return: 1 result SSA + 11 per arg (for FFI marshaling)
- Option return: 11 base SSAs + 11 per arg

For pimpl construction, the SSA assignment needs to account for:
- The memref alloca for pimpl storage (1 SSA)
- The constructor call (1 result SSA, arguments as per ExternCall)
- The destructor call at scope exit (1 SSA for the func.call)

### 2.3 PlatformBindingResolution.fs

This module resolves `[<FidelityExtern>]` attributes to `ExternCall` coefficients during PSG elaboration. The `ExternCall(library, symbol)` binding is stored in `Platform.Bindings[nodeId]`. The witness reads this to emit the `func.call` with the correct symbol name.

For pimpl constructors and destructors, the same mechanism applies. The constructor is already an `ExternCall`. The destructor is a *new* call that doesn't correspond to any source-level application node; it's synthesized by the lifecycle coeffect.

## 3. New AllocSiteKind: CppPimplConstruction

### 3.1 Detection

A new pattern in `findAllocatingSites` recognizes pimpl construction:

```fsharp
| Application(funcId, argIds) when hasCppPimplAttribute funcId ->
    Some { NodeId = node.Id; Kind = CppPimplConstruction; BindingId = parentBindingId }
```

The `hasCppPimplAttribute` check looks up whether the called function's declaration carries the `CppPimpl` attribute (or, in Phase 1, whether the FidelityExtern symbol matches a known constructor pattern like `_Z*C1*`).

### 3.2 Escape Classification

For `CppPimplConstruction`:
- Default behavior follows the existing analysis: check if the binding escapes its scope
- `StackScoped` → destructor at scope exit (most common for driver objects)
- `EscapesViaReturn` → no destructor in this function; ownership transfers
- `EscapesViaClosure(ByValue)` → copy constructor at capture, destructor on closure teardown
- `EscapesViaClosure(ByRef)` → destructor at original scope (closure borrows the reference)

The analysis for `CppPimplConstruction` follows the same `analyzeAllocSite` logic as other allocation kinds. The difference is in the *emission* phase, where the destructor call must be synthesized.

## 4. PimplLifecycle Coeffect

### 4.1 Definition

Parallel to `ClosureLayout`, the `PimplLifecycle` coeffect pre-computes everything the witness needs:

```fsharp
type PimplLifecycle = {
    /// PSG node where the constructor is called
    ConstructNodeId: NodeId
    /// PSG node for the let-binding that holds the pimpl value
    BindingNodeId: NodeId
    /// Mangled D1 destructor symbol (from CppPimpl attribute)
    DestructorSymbol: string
    /// Mangled copy constructor symbol (for ByValue closure capture)
    CopyCtorSymbol: string option
    /// Escape classification from EscapeAnalysis
    EscapeKind: EscapeKind
    /// Pre-allocated SSA for the destructor func.call
    DestructorCallSSA: SSA
    /// Pre-allocated SSA for the storage memref.alloca
    StorageAllocaSSA: SSA
    /// ABI size in bytes (typically 16 for shared_ptr pimpl)
    StorageSize: int
    /// ABI alignment in bytes (typically 8)
    StorageAlign: int
}
```

### 4.2 Elaboration

The `PimplLifecycle` coeffect is computed during PSGElaboration, after escape analysis runs:

1. For each `CppPimplConstruction` allocating site:
   a. Look up the function's `CppPimpl` attribute to get dtor/copy ctor symbols
   b. Read the `EscapeKind` from escape analysis
   c. Allocate SSAs for storage alloca and destructor call
   d. Store as `PimplLifecycle` in the coeffect map

2. The coeffect is keyed by `ConstructNodeId` in the PSG coeffect store.

### 4.3 Saturation

Saturation ensures the destructor placement is fully determined before Alex traversal begins. The Photographer Principle applies: all analysis runs before emission. Saturation checks include:

- Every `CppPimplConstruction` has a corresponding `PimplLifecycle` coeffect
- Every `StackScoped` pimpl has a destructor symbol resolved
- Every `EscapesViaClosure(ByValue)` pimpl has a copy constructor symbol resolved
- No `EscapesViaByRef` pimpl is used after its defining scope exits (byref safety)

If saturation fails (e.g., missing destructor symbol, unresolvable escape path), the Composer emits a diagnostic error, preventing silent resource leaks from reaching the generated binary.

## 5. Witness Emission

### 5.1 Construction Site

The existing `pExternCallResolved` pattern handles the constructor call. No changes needed; the constructor is already a FidelityExtern with an `ExternCall` coeffect. The only addition is emitting the `memref.alloca` for pimpl storage (if StackScoped) and passing the storage pointer as the first argument.

For the `memref.alloca`:
```mlir
%storage = memref.alloca() : memref<16xi8>
%storage_ptr = memref.extract_aligned_pointer_as_index %storage : memref<16xi8> -> index
%storage_i64 = index.casts %storage_ptr : index to i64
func.call @ffi._ZN3xrt6deviceC1Ej(%storage_i64, %device_index) : (i64, i32) -> ()
```

This follows the existing FFI pointer extraction pattern from `PlatformPatterns.fs`.

### 5.2 Destructor at Scope Exit

A new witness (or extension to PlatformWitness) handles destructor emission. When the Alex traversal reaches the scope exit of a binding with a `PimplLifecycle` coeffect where `EscapeKind = StackScoped`:

```mlir
// At scope exit, before the func.return:
%storage_ptr = memref.extract_aligned_pointer_as_index %storage : memref<16xi8> -> index
%storage_i64 = index.casts %storage_ptr : index to i64
func.call @ffi._ZN3xrt6deviceD1Ev(%storage_i64) : (i64) -> ()
```

### 5.3 Scope Exit Identification

The key question: where does "scope exit" occur in the PSG and Alex traversal?

In Composer's architecture, functions are traversed top-to-bottom. The `func.return` operation is the last emission in a function body. The destructor must be emitted *before* the return. For `StackScoped` pimpl objects, the witness collects all destructors that need to fire at the current function's exit and emits them in reverse construction order (LIFO, matching C++ semantics).

For early returns (multiple return paths in a function with `if/else`), each return path needs its own destructor sequence. This mirrors how C++ compilers handle stack unwinding. The PSG's control flow graph (via `scf.if` / `cf.br` in MLIR) determines which pimpl objects are live at each return point.

### 5.4 Handling Multiple Pimpl Objects

A function may construct several pimpl objects (device, hw_context, kernel, bo, run). The destructor order must be the reverse of construction order. The `PimplLifecycle` coeffects are ordered by `ConstructNodeId`, which reflects source order. Reversing this list gives the correct LIFO destruction sequence.

For the NPU dispatch pattern:
```
// Construction order:
device → xclbin → hw_context → kernel → bo_instr → bo_a → bo_b → bo_out → run

// Destruction order (reverse):
run → bo_out → bo_b → bo_a → bo_instr → kernel → hw_context → xclbin → device
```

Note that `xclbin` may be destructed earlier (after registration, before hw_context), which is a scoping optimization. The escape analysis would detect that `xclbin` is not used after `register_xclbin` returns, enabling the destructor to be placed at the narrower scope.

## 6. Interaction with Byref Safety

The byref safety analysis (inference-supplementary.md) restricts `byref<T>` values to their creating stack frame. For pimpl objects:

- Constructors take `byref<T>` (pointer to uninitialized storage) as implicit `this`
- Methods take `inref<T>` (readonly pointer) or `byref<T>` (mutable pointer)
- Destructors take `byref<T>`

All of these are within-frame operations when the pimpl object is `StackScoped`. The byref safety rules are naturally satisfied: the `byref` never escapes because it's the address of a stack allocation within the same function.

For `EscapesViaReturn`, the byref concern is different: the 16-byte struct is returned by bitwise copy (trivially relocatable), and the byref to the original storage is not exposed. The original storage's destructor is suppressed (ownership transferred).

For `EscapesViaClosure(ByRef)`, the closure captures a pointer to the stack allocation. Byref safety requires the closure not to outlive the stack frame. The existing escape analysis enforces this.

## 7. Connection to BAREWire Capabilities

The ByRef Resolved article describes Fidelity's multi-layered solution to the byref problem:

- **Layer 1 (BAREWire)**: Capability-based memory management separating ownership from access
- **Layer 3 (RAII Actors)**: Deterministic cleanup tied to actor lifecycles
- **Layer 4 (Static Compilation)**: Compile-time insertion of cleanup code

The pimpl lifecycle inference is an instance of Layer 4. The Composer statically determines where destructors belong and emits them at compile time. No runtime tracking, no reference counting from the Clef side (the `shared_ptr` inside the pimpl handles the C++ side). The Clef-side obligation is exactly: call the destructor once, at the right scope boundary.

As Fidelity matures, pimpl objects held by actors would fall under Layer 3: the actor's arena reclamation calls destructors on all pimpl objects allocated within the actor's lifetime. The `PimplLifecycle` coeffect generalizes naturally to actor scopes, not just function scopes.

## 8. Implementation Sequence

1. **Add `CppPimplConstruction` to `AllocSiteKind`** in `EscapeAnalysis.fs`. Add detection logic in `findAllocatingSites` for FidelityExtern calls matching constructor patterns.

2. **Define `PimplLifecycle` type** in `Coeffects.fs` (or a new `PimplLifecycle.fs`). Pre-compute destructor symbol, escape kind, and SSA assignments.

3. **Extend SSAAssignment.fs** to allocate SSAs for destructor calls and storage allocas.

4. **Implement witness emission** for destructor calls at scope exit. This can be a new nanopass (parallel to `PlatformWitness`) or integrated into the existing platform witness.

5. **Handle multiple returns** by emitting destructor sequences at each return point, respecting control flow.

6. **Test with HelloNappy** by removing manual destructor calls from Program.clef and verifying the Composer places them automatically.

Steps 1-3 are PSG elaboration changes (Photographer Principle: analysis before traversal). Steps 4-5 are Alex emission changes (witness observes coeffects). Step 6 validates the complete pipeline.
