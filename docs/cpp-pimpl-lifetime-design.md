# C++ Pimpl Object Lifetime Management at the Farscape/Clef FFI Boundary

## Design Analysis for XRT NPU Bindings

---

## 1. Problem Statement

XRT's NPU dispatch path requires six C++ classes: `xrt::device`, `xrt::xclbin`, `xrt::hw_context`, `xrt::kernel`, `xrt::bo`, and `xrt::run`. Each follows the pimpl idiom with a sole `std::shared_ptr<impl>` member. The classes expose no `extern "C"` surface for the NPU-critical operations (`hw_context`, `register_xclbin`). Binding these from Clef requires:

1. Allocating storage for the 16-byte pimpl object on the Clef side
2. Calling the C1 Itanium constructor into that storage via mangled symbol
3. Passing the object to subsequent methods via `const&` (pointer-to-storage at ABI level)
4. Guaranteeing exactly-once D1 destructor invocation when the object's lifetime ends
5. Integrating with Clef's escape analysis so the compiler knows when destruction is safe

The fundamental challenge: these are not opaque handles (single `nativeint`). They are **owned value types with destructor obligations**. The object storage belongs to the caller. The `shared_ptr` inside manages the impl's refcount, but the `shared_ptr` itself must be properly constructed and destructed by Clef.

## 2. ABI Verification

Empirically confirmed on the target (x86_64, GCC Itanium ABI, libxrt_coreutil.so):

| Type | Size | Align | Layout |
|------|------|-------|--------|
| `xrt::device` | 16 | 8 | `shared_ptr<xrt_core::device>` |
| `xrt::hw_context` | 16 | 8 | `shared_ptr<hw_context_impl>` via `detail::pimpl` |
| `xrt::kernel` | 16 | 8 | `shared_ptr<kernel_impl>` |
| `xrt::run` | 16 | 8 | `shared_ptr<run_impl>` |
| `xrt::bo` | 16 | 8 | `shared_ptr<bo_impl>` |
| `xrt::xclbin` | 16 | 8 | `shared_ptr<xclbin_impl>` via `detail::pimpl` |
| `xrt::uuid` | 16 | 1 | `unsigned char[16]` (POD, no destructor) |
| `std::string` | 32 | 8 | SSO buffer + pointer + size + capacity |
| `std::string_view` | 16 | 8 | `const char*` + `size_t` (POD, no destructor) |

All six pimpl classes are identical in layout: two 64-bit words (the `shared_ptr` control pointer and object pointer). A zeroed 16-byte region is equivalent to an empty/null `shared_ptr`, confirmed by test.

Constructor calling convention (Itanium C1):
- Implicit `this` pointer as first argument (pointer to caller-owned uninitialized storage)
- Remaining arguments follow standard parameter ABI
- Return type is `void` (the constructor populates `this` in-place)

Destructor calling convention (Itanium D1):
- Implicit `this` pointer as sole argument
- Decrements `shared_ptr` refcount; may free the impl if refcount reaches zero
- After D1 returns, the 16-byte storage is inert

All symbols resolved successfully via `dlsym` against mangled names from `libxrt_coreutil.so`'s `.dynsym` table.

## 3. Existing Infrastructure in Composer

### 3.1 Escape Analysis

`EscapeAnalysis.fs` computes per-node `EscapeKind` before Alex transfer begins:

- **`StackScoped`**: Value's lifetime is contained within its defining function. Safe for stack allocation. Destructor can be inserted at scope exit.
- **`EscapesViaReturn`**: Value is returned from its function. Requires arena/heap allocation. Ownership transfers to caller.
- **`EscapesViaClosure`**: Value captured by a closure targeting another scope. Ownership is subsumed by the closure environment.
- **`EscapesViaByRef`**: Value escapes via address-of. Requires pinned or heap allocation.

The `AllocSiteKind` discriminated union currently covers `DUConstruction`, `RecordConstruction`, `StringReturningCall`, and `ClosureConstruction`. A new variant would be needed for C++ pimpl construction.

### 3.2 Flat Closure Model

Closures are represented as flat structs: `{code_ptr, capture_0, capture_1, ...}`. Captures are either `ByValue` (immutable, copied into struct) or `ByRef` (mutable, stored as pointer to alloca). The `ClosureLayout` coeffect pre-computes the entire struct layout, SSA assignments, and heap allocation strategy before emission.

This model is directly relevant because a C++ pimpl object captured by a closure would need its copy constructor called (incrementing the `shared_ptr` refcount) for `ByValue` capture, or its address stored for `ByRef` capture. The flat struct layout means the captured pimpl object has a deterministic offset within the closure, and the closure's destructor (if one is introduced) would know exactly which slots contain destructible objects.

### 3.3 TableGen-Managed Lowering (mlir-plugins)

The `flat-closure-lowering` plugin in `mlir-plugins/` resolves closure-related `unrealized_conversion_cast` chains through three patterns: `Ptr->Int` (function pointer to index), `Int->Ptr` (index to function pointer), and `Int->MemRefDescriptor` (index to 5-element LLVM struct). This is a rewrite-based transform operating on MLIR IR after standard conversions and before `reconcile-unrealized-casts`.

The same pattern-based rewriting may be useful for C++ pimpl lifecycle management if FFI pointer extraction from `memref` storage requires `unrealized_conversion_cast` resolution. However, the pimpl constructor, destructor, and method calls themselves are direct `func.call` operations emitted by the witness, not custom operations requiring dialect lowering. The lifecycle semantics are carried through the PSG coeffect system, not encoded in MLIR operations.

## 4. Architectural Constraints

The pimpl lifecycle feature touches three compiler subsystems (type representation, escape analysis, MLIR emission) and one tool (Farscape). Each has invariants that must be preserved. This section makes those invariants explicit so that implementation choices are understood as consequences of architectural constraints, not arbitrary preferences.

### 4.1 Middle-End Type Discipline

The Composer's middle end operates exclusively through standard MLIR dialects: `memref`, `func`, `arith`, `index`, `scf`, `cf`. LLVM dialect types (`!llvm.struct`, `!llvm.ptr`) appear only in backend lowering passes, after all semantic analysis and optimization is complete. This boundary exists for a specific reason: standard MLIR types have well-defined semantics that MLIR's built-in passes (CSE, DCE, canonicalization, loop invariant code motion) can reason about. LLVM types are opaque to those passes. If pimpl storage were represented as `!llvm.struct<(i64, i64)>`, every standard MLIR optimization pass would treat it as an unknown blob, defeating the purpose of operating in MLIR's semantic layer.

The correct representation for pimpl storage is `memref<16xi8>`. This is already how the Composer represents stack-allocated byte buffers for FFI. The `memref.alloca`, `memref.extract_aligned_pointer_as_index`, and `index.casts` operations compose to produce a platform-word-sized pointer for the extern call. No new type infrastructure is needed.

A custom dialect type (`!fidelity.cpp_pimpl<...>`) would be worse than `!llvm.struct` because it would be opaque to *both* MLIR standard passes and LLVM lowering passes. It would require custom type conversion, custom lowering, and custom round-trip testing, all for a type that is structurally identical to `memref<16xi8>`. The engineering cost is real; the semantic gain is zero. Types describe structure. A 16-byte buffer is a 16-byte buffer regardless of whether a destructor is associated with it.

### 4.2 Coeffect System as Metadata Carrier

The Composer's Photographer Principle states: all complex analysis runs before Alex traversal begins. Witnesses observe pre-computed coeffects and emit MLIR. Coeffects are the mechanism for carrying analysis results from elaboration to emission.

Destructor metadata (which symbol to call, at which scope boundary, in what order) is analysis output. It belongs in the coeffect system alongside `ClosureLayout`, `PlatformResolutionResult`, and `EscapeKind`. Encoding this metadata in MLIR types or custom operations would move analysis concerns into the emission layer, violating the Photographer Principle. The witness should not need to re-derive destructor placement from type metadata at emission time; it should read a pre-computed `PimplLifecycle` coeffect that tells it exactly what to emit.

This also preserves testability. Coeffects are F# data structures that can be unit-tested independently of MLIR generation. A `PimplLifecycle` coeffect can be validated by inspecting the escape analysis output without running the full compilation pipeline.

### 4.3 ExternCall Convention Reuse

The existing `pExternCallResolved` pattern in `PlatformPatterns.fs` already handles all the machinery needed for FFI calls: argument marshaling (memref → pointer extraction → platform word cast), function declaration emission, `ffi.` prefix for symbol collision avoidance, and `reconcile-ffi-externs` cleanup. Pimpl constructors, destructors, and method calls are all extern calls. They should flow through the same pathway, with the same marshaling, the same SSA pre-allocation strategy, and the same `ffi.` prefix convention.

Inventing a parallel emission path for pimpl calls would duplicate the marshaling logic, create a second set of SSA allocation rules, and introduce a second symbol-naming convention. Each of these is a maintenance surface that can drift. The constraint is: pimpl calls are ExternCalls. They use the ExternCall infrastructure. The only new responsibility is deciding *when* to emit the destructor call, which is a scheduling concern handled by the coeffect, not an emission concern.

### 4.4 Byref Safety Intersection

Clef's byref safety analysis (from the F# heritage) restricts `byref<T>` values to their creating stack frame. They cannot be stored in heap objects, captured by closures, or returned from functions. This restriction is not arbitrary; it prevents dangling interior pointers in managed runtimes.

For pimpl objects, the intersection is precise:

- Constructor `this` parameter is `byref<T>`: the pointer to stack storage. This is within-frame and satisfies byref safety trivially.
- Method `this` parameter is `byref<T>` or `inref<T>`: also within-frame when the pimpl object is `StackScoped`.
- `EscapesViaReturn` transfers the 16-byte value by bitwise copy (trivially relocatable). No byref is exposed; the caller receives a value, not a reference.
- `EscapesViaClosure(ByRef)` captures a pointer to stack storage. Byref safety requires the closure not to outlive the frame. The escape analysis enforces this.

The pimpl lifecycle design does not need to weaken byref safety. It works within the existing constraints. The key insight is that pimpl objects are *values* (16 bytes of data) with *obligations* (destructor must be called), not references. The byref only appears at call sites, not in storage.

### 4.5 Relationship to BAREWire Capability Model

The ByRef Resolved design describes four layers of memory management. Pimpl lifecycle is an instance of Layer 4 (static compilation): the Composer statically determines destructor placement and emits cleanup code at compile time. There is no runtime tracking from the Clef side. The `shared_ptr` inside the pimpl handles C++-side reference counting; Clef's obligation is exactly one destructor call at the right scope boundary.

As the framework matures toward Layer 3 (RAII actor arenas), pimpl objects allocated within an actor's lifetime would have their destructors called during arena reclamation. The `PimplLifecycle` coeffect generalizes to actor scopes: the scope boundary shifts from "function exit" to "actor termination," but the mechanism (coeffect-driven destructor emission) remains the same. Designing the coeffect correctly now, with explicit scope boundary identification, ensures it extends cleanly to actor-scoped lifetimes later.

The capability separation from Layer 1 (BAREWire) is also relevant: the pimpl storage is *owned* by the Clef allocation site, but *access* to the impl (via shared_ptr) is managed by C++. Clef owns the 16-byte envelope; C++ owns the pointee. This is a natural capability boundary. The destructor call transfers the envelope's ownership obligation back to C++, which then decides whether to release the impl based on the refcount.

## 5. Proposed Design

### 4.1 Type Representation

A C++ pimpl type in Clef is a struct with destructor metadata carried as an attribute:

```clef
[<CppPimpl(library = "xrt_coreutil", size = 16, align = 8,
           dtor = "_ZN3xrt6deviceD1Ev",
           copyCtor = "_ZN3xrt6deviceC1ERKS0_")>]
type XrtDevice
```

At the MLIR level, this is `memref<16xi8>` (or `memref<2xi64>` for alignment). There is no custom dialect type and no LLVM-level types in the middle end. The `CppPimpl` attribute exists at the Clef/NativeType level; the destructor symbol and copy constructor symbol are carried through the PSG coeffect system (specifically the `PimplLifecycle` coeffect), not encoded in the MLIR type. Types describe structure. Lifetime behavior is a coeffect observation.

The `CppPimpl` attribute distinguishes this from plain structs and opaque handles:
- `size` and `align`: ABI layout for stack allocation
- `dtor`: Itanium D1 destructor symbol, propagated to PimplLifecycle coeffect
- `copyCtor`: Itanium C1 copy constructor for `ByValue` closure capture (increments refcount)

### 4.2 Constructor Binding

Constructors are bound as functions that take `byref<T>` as the implicit `this` parameter:

```clef
[<FidelityExtern("xrt_coreutil", "_ZN3xrt6deviceC1Ej")>]
let private deviceCtor (this: byref<XrtDevice>) (index: uint32) : unit

module XrtDevice =
    let create (index: uint32) : XrtDevice =
        let mutable dev = Unchecked.defaultof<XrtDevice>
        deviceCtor &dev index
        dev
```

The `byref<XrtDevice>` parameter maps to a pointer at the ABI level, which is exactly what the C1 constructor expects as its implicit `this`. The `Unchecked.defaultof` zeros the 16-byte region (valid empty `shared_ptr` state), and the constructor populates it.

### 4.3 Method Binding and sret Return Convention

Instance methods take `inref<T>` (immutable reference, maps to `const*`) or `byref<T>` (mutable reference). However, the return convention depends on the triviality of the return type.

**SysV x86_64 ABI sret rule:** A type with a non-trivial destructor, copy constructor, or move constructor is classified as MEMORY, regardless of size. Return-by-value uses a hidden first parameter (rdi) for caller-allocated return storage, shifting all other arguments by one register position.

Example: `xrt::device::register_xclbin` returns `xrt::uuid`. Despite `xrt::uuid` being only 16 bytes (a `unsigned char[16]` payload), it has user-defined constructors that make it non-trivially copyable. This triggers the MEMORY classification.

**Empirically confirmed on Strix Halo (AMD Ryzen AI Max+ PRO 395, XDNA2):** A C test harness calling `register_xclbin` with the sret convention succeeded. The function prologue disassembly showed `49 89 fc` (`mov r12, rdi` for sret pointer) and `49 89 f6` (`mov r14, rsi` for this pointer), confirming the three-argument convention: `rdi` = sret, `rsi` = this, `rdx` = xclbin ref.

The previous version of this document incorrectly stated that `xrt::uuid` would return in `rax:rdx` per SysV x86_64 convention. That analysis assumed trivial copyability based on the POD-like payload, but the Itanium ABI classifies based on the *declared* special members, not the underlying data layout. Any user-provided constructor or destructor, even if trivial in implementation, triggers MEMORY classification.

The correct binding form for methods returning non-trivially-copyable types:

```clef
[<FidelityExtern("xrt_coreutil", "_ZN3xrt6device15register_xclbinERKNS_6xclbinE")>]
let registerXclbin (retStorage: nativeint) (this: nativeint) (xclbin: nativeint) : unit
```

At the ABI level:
- `retStorage`: hidden sret pointer (rdi), caller-allocated 16 bytes for the return value
- `this`: pointer to `xrt::device` storage (rsi, shifted from rdi)
- `xclbin`: pointer to `xrt::xclbin` storage (rdx, shifted from rsi)
- Return type is `unit` (the callee writes through the sret pointer; rax returns the sret pointer)

For methods returning trivially-copyable types <= 16 bytes, or void, the standard convention applies with no sret parameter. The `CppClassAnalysis.classifyReturnConvention` function in Farscape detects which convention applies based on the return type's special member analysis.

**Detection in Farscape:** The `CppClassAnalysis` module inspects `ClassDecl.HasUserDestructor`, `HasUserCopyConstructor`, and `HasUserMoveConstructor` fields (extracted from clang AST's `CXXRecordDecl` inner nodes). If any are true, or if the estimated size exceeds 16 bytes, `SretReturn` is signaled. The `FidelityCodeGenerator.OnClass` handler uses this to insert the sret parameter in the generated Layer 1 binding.

### 4.4 Lifetime Management and Escape Analysis Integration

This is the core design question. The escape analysis already tracks four escape paths. For pimpl objects, the behavior under each path is:

**StackScoped (no escape):**

The common case. The pimpl object lives on the stack. The compiler inserts a D1 destructor call at the end of the enclosing scope:

```
// Clef source:
let dev = XrtDevice.create 0u
let uuid = dev.registerXclbin xclbin
// ... use uuid ...
// [compiler inserts: deviceDtor(&dev) here]
```

In MLIR (standard dialects only, no LLVM types in middle end):
```
%dev = memref.alloca() : memref<16xi8>
func.call @ffi._ZN3xrt6deviceC1Ej(%dev_ptr, %idx) : (i64, i32) -> ()
// ... use %dev ...
func.call @ffi._ZN3xrt6deviceD1Ev(%dev_ptr) : (i64) -> ()   // inserted by witness
```

The destructor insertion point is the scope exit of the binding's enclosing function, identical to where a `memref.dealloc` would go for arena-managed values. The escape analysis already identifies `StackScoped` nodes; the new work is recognizing `CppPimplConstruction` as an `AllocSiteKind` and emitting the paired D1 call. The witness emits `func.call` against the mangled symbol (with `ffi.` prefix per existing ExternCall convention); no custom operations needed.

**EscapesViaReturn:**

If the pimpl object is returned from a function, ownership transfers to the caller. No destructor is inserted in the returning function. The caller becomes responsible for destruction:

```clef
let openDevice () : XrtDevice =
    let dev = XrtDevice.create 0u
    dev  // ownership transfers out; no destructor here
```

This is a bitwise copy of the 16-byte struct. Because `shared_ptr` is trivially relocatable (the refcount is in the control block, not in the `shared_ptr` itself), bitwise copy followed by "forgetting" the source (no destructor call) is safe. The refcount remains at 1. This is equivalent to a move in C++ semantics.

**EscapesViaClosure (flat closure capture):**

This is where flat closures fit naturally. When a pimpl object is captured by a closure:

*ByValue capture (immutable binding):* The `shared_ptr` must be copied into the closure struct. This requires calling the copy constructor (`_ZN3xrt6deviceC1ERKS0_`), which increments the refcount. The closure's flat struct contains a 16-byte slot for the copy. When the closure is destroyed (arena reclaim or scope exit), the pimpl object's destructor must be called on that slot.

*ByRef capture (mutable binding):* The closure stores a pointer to the stack-allocated pimpl object. The pimpl object itself stays on the original stack frame. The closure must not outlive the stack frame (enforced by escape analysis). No copy constructor or destructor is needed for the capture slot, but the original binding's destructor must run after the closure's last use.

The flat closure struct already supports heterogeneous capture types at deterministic offsets. Adding a 16-byte pimpl capture slot is a natural extension. The capture extraction patterns in `ClosurePatterns.fs` (`pTypedExtract`) already handle multi-word values; the only new piece is destructor metadata propagation through the closure layout.

**EscapesViaByRef:**

If someone takes the address of a pimpl object, it must be pinned (not moved). The destructor still runs when the original binding goes out of scope, but the compiler must ensure no move/relocation occurs after the address is taken. The existing `MutabilityAnalysis.fs` tracks `AddressedMutableBindings`; pimpl objects with address-of would need similar treatment.

### 4.5 std::string Interop

Two XRT constructors require `const std::string&`: `xrt::xclbin(const string&)` and `xrt::kernel(hw_context&, const string&)`. However, `xrt::xclbin` also exports a `string_view` variant:

```
_ZN3xrt6xclbinC1ERKSt17basic_string_viewIcSt11char_traitsIcEE
```

`string_view` is a POD 16-byte struct: `{const char* data, size_t length}`. This is trivially constructible from a Clef string (memref decomposition yields pointer and length). No constructor/destructor needed.

For `xrt::kernel`, which only has the `std::string` variant, the approach is to construct a temporary `std::string` on the stack. The GCC `std::__cxx11::basic_string` layout is:

```
offset 0:  char* _M_p         // points to local buf or heap
offset 8:  size_t _M_length
offset 16: union { char[16] _M_local_buf; size_t _M_capacity; }
total: 32 bytes, align 8
```

For strings <= 15 bytes (covers most kernel names), SSO applies: `_M_p` points to `_M_local_buf`, no heap allocation. A helper function can construct this in stack memory:

```clef
let private withStdString (s: string) (f: inref<StdString> -> 'T) : 'T =
    let mutable ss = StdString.fromClefString s
    let result = f &ss
    stdStringDtor &ss   // destructor cleans up if heap-allocated
    result
```

This scoped pattern ensures the `std::string` is destroyed regardless of the call outcome.

### 4.6 Emission Strategy (No Custom Dialect)

Pimpl lifecycle operations do not warrant a custom MLIR dialect. The existing `func.call` operation is sufficient for all pimpl interactions: construction, destruction, method dispatch, and copy construction. Custom dialects carry engineering weight (TableGen definitions, lowering passes, type conversion infrastructure, round-trip testing) and should be reserved for cases where standard operations cannot express the required semantics. Here, they can.

The Alex witness (extending or parallel to `PlatformWitness`) observes the `PimplLifecycle` coeffect and emits:

- **Construction**: `func.call @ffi.<mangled_ctor>(%storage_ptr, %arg0, ...) : (...) -> ()`
- **Destruction**: `func.call @ffi.<mangled_dtor>(%storage_ptr) : (i64) -> ()`
- **Method calls**: `func.call @ffi.<mangled_method>(%storage_ptr, %arg0, ...) : (...) -> result_ty`
- **Copy construction**: `func.call @ffi.<mangled_copy_ctor>(%dst_ptr, %src_ptr) : (i64, i64) -> ()`

This follows the same `ffi.` prefix convention used by the existing ExternCall pattern in `PlatformPatterns.fs`. The `reconcile-ffi-externs` plugin strips the prefix after standard lowering. If future analysis requirements demand distinguishing pimpl calls from ordinary extern calls (e.g., for dead construction elimination or destructor motion), this can be achieved through MLIR operation attributes (`{pimpl.role = "dtor"}`) on the existing `func.call` operations, not through a separate dialect.

The `flat-closure-lowering` plugin precedent is relevant for the FFI pointer resolution (extracting `memref` base pointers), not for the call emission itself. Pimpl calls are direct `func.call` operations, not `unrealized_conversion_cast` chains that need pattern-based rewriting.

## 5. Escape Analysis Extension

### 5.1 New AllocSiteKind

```fsharp
type AllocSiteKind =
    | DUConstruction
    | RecordConstruction
    | StringReturningCall
    | ClosureConstruction
    | CppPimplConstruction     // NEW
```

### 5.2 Detection in findAllocatingSites

The PSG node for a pimpl construction would be the `Application` node where the constructor wrapper is called. The semantic graph would need to carry the `CppPimpl` attribute from the type definition through to the application site, so the escape analysis can identify it.

### 5.3 Destructor Coeffect

A new coeffect, parallel to `ClosureLayout`, would pre-compute destructor insertion points:

```fsharp
type PimplLifecycle = {
    ConstructNodeId: NodeId
    BindingNodeId: NodeId
    DestructorSymbol: string
    CopyCtorSymbol: string option
    EscapeKind: EscapeKind
    /// SSA for the stack alloca (if StackScoped)
    StorageSSA: SSA
    /// SSA for the destructor call (if StackScoped)
    DestructorSSA: SSA
}
```

This coeffect is computed during PSGElaboration and consumed by the witness that emits the binding. The witness inserts:
- `func.call @ffi.<mangled_ctor>` at the binding site
- `func.call @ffi.<mangled_dtor>` at scope exit (if `StackScoped`)
- nothing at scope exit (if `EscapesViaReturn`, ownership transferred)
- `func.call @ffi.<mangled_copy_ctor>` at capture site (if `EscapesViaClosure` with ByValue)

## 6. Implementation Phases

**Phase 1: Manual Bindings (HelloNappy unblock)**
Hand-write `XrtBindingsCpp.clef` with `FidelityExtern` declarations against mangled symbols. Use explicit `byref`/`inref` parameters. Manage destructors manually via explicit destructor calls. This proves the ABI layer works end-to-end on hardware without waiting for Farscape or Composer changes.

**Phase 2: Farscape C++ Class Code Generation** *(implemented)*
`OnClass` in `FidelityCodeGenerator.fs` emits pimpl-aware Layer 1 bindings. The pilot TOML gains a `[cpp]` section with `symbol_library`, `pimpl_detection`, and per-class `[[cpp.class]]` overrides. `CppParser.fs` now extracts `CXXConstructorDecl`, `CXXDestructorDecl`, and copy/move constructor presence from the clang AST. `CppClassAnalysis.fs` classifies classes by kind (pimpl, value, POD, interface, opaque) and determines `ReturnConvention` (register vs sret) for each method's return type. The code generator uses these signals to insert sret parameters where required, shifting this-pointer and arguments by one register position. Destructor and constructor externs are emitted with Itanium-mangled symbols.

**Phase 3: Composer Lifecycle Management**
Extend `EscapeAnalysis.fs` with `CppPimplConstruction`. Add the `PimplLifecycle` coeffect. Implement the witness logic for destructor insertion. Create the `pimpl-lifecycle-lowering` mlir-plugin for final MLIR-to-LLVM lowering.

**Phase 4: Closure Integration**
Handle pimpl objects captured in flat closures: copy constructor for ByValue, destructor on closure teardown. This requires the closure's arena/heap allocation path to be lifecycle-aware, calling destructors on any pimpl-typed slots when the closure environment is reclaimed.

## 7. Summary

The architectural fit is strong. Clef's existing escape analysis provides the decision framework (stack vs. heap, escape path classification). The flat closure model provides deterministic layout for captured pimpl objects. The existing `func.call` operation and `ffi.` prefix convention handle all pimpl lifecycle calls without custom dialects. The primary new work is:

1. A `CppPimpl` type attribute carrying size, alignment, destructor, and copy constructor symbols
2. A `CppPimplConstruction` variant in `AllocSiteKind` with corresponding escape analysis logic
3. A `PimplLifecycle` coeffect for pre-computing destructor insertion points
4. A witness extension that emits `func.call @ffi.<mangled_symbol>` for construction, destruction, method dispatch, and copy construction
5. Farscape `OnClass` code generation producing the annotated `.clef` bindings
6. Farscape Pilot driver-space navigation for discovering C++ class APIs and signaling the appropriate binding generation pathway

The `shared_ptr` pimpl pattern is, in a sense, the simplest C++ class binding case: fixed 16-byte size, trivially relocatable (bitwise move is safe), no virtual dispatch, no multiple inheritance, deterministic destructor. It is a good first target for C++ class support in Farscape.

The middle-end representation is entirely standard MLIR: `memref<16xi8>` for storage, `func.call` for lifecycle operations, `memref.extract_aligned_pointer_as_index` for FFI pointer extraction. No LLVM types leak into the middle end. No custom dialects are introduced. Destructor metadata flows through the PSG coeffect system, observed by witnesses, and emitted as standard function calls.
