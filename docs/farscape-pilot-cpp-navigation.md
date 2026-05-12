# Farscape Pilot: C++ Driver-Space Navigation

## Design Analysis for Mixed C/C++ API Discovery

---

## 1. Problem Statement

Driver libraries like XRT present a mixed C/C++ API surface. The C subset covers some operations, but critical functionality (NPU hw_context path, modern kernel dispatch) is exposed only through C++ classes. The current Pilot classifies headers as `CHeader` or `CppHeader` and raises diagnostic signals (`ExternCDetected`, `MixedLanguage`), but all code generators return `None`/`GNone` for `OnClass`. The entire C++ class surface is invisible to binding generation.

The Pilot needs to navigate this space and produce a deterministic pathway: which APIs to bind via `extern "C"` (existing path), which require C++ class bindings (new path), and what signals to raise so the downstream code generation pipeline knows which strategy to apply.

The XRT driver space concretely illustrates the challenge:

| Operation | C API | C++ Class | NPU-Compatible |
|-----------|-------|-----------|----------------|
| Device open | `xrtDeviceOpen` | `xrt::device(uint)` | Both |
| Xclbin load | `xrtDeviceLoadXclbinFile` | `device.load_xclbin()` | **C++ only** |
| Xclbin register | — | `device.register_xclbin()` | **C++ only** |
| Hardware context | — | `xrt::hw_context(...)` | **C++ only** |
| Kernel (NPU path) | — | `xrt::kernel(hw_context&, ...)` | **C++ only** |
| Buffer alloc | `xrtBOAlloc` | `xrt::bo(device&, ...)` | Both |
| Run dispatch | `xrtRunOpen` + `xrtRunSetArg` | `xrt::run(kernel&)` | Both |
| UUID extraction | `xrtXclbinGetUUID` | `xclbin::get_uuid()` | Both |

The Pilot must detect this pattern: a library where the C API covers partial functionality and the C++ API is required for the complete operational surface. It must then signal which classes need pimpl-aware bindings.

## 2. Current Pilot Infrastructure

### 2.1 Header Classification (PilotDiscovery.fs)

`FileClassification` distinguishes five file types. For C++ navigation, the relevant ones are:

- `CHeader(path, isUmbrella, isInternal)`: Contains `extern "C"` or no C++ indicators
- `CppHeader(path, hasExternC, isInternal)`: Contains `namespace`, `class`, `template<`, `std::`, access specifiers

The `hasExternC` flag on `CppHeader` is the first signal: a C++ header with `extern "C"` blocks indicates a mixed-language API where some functions have C linkage.

### 2.2 Declaration Algebra (DeclarationAlgebra.fs)

The catamorphism `cataDeclarations` applies an algebra to a declaration list. The `OnClass` handler exists in the algebra type but is effectively dead code in all consumers:

| Algebra | OnClass behavior |
|---------|------------------|
| `structNameAlgebra` | Methods-free classes treated as struct names |
| `definedStructNameAlgebra` | Same as above |
| `declarationNameAlgebra` | Extracts non-empty class names |
| `functionNameAlgebra` (Pilot) | Returns `None` |
| `generationAlgebra` (Fidelity) | Returns `GNone` |
| `wrapperAlgebra` (Wrapper) | Returns `WNone` |

### 2.3 CppParser ClassDecl *(updated)*

The parser extracts class structure from clang AST JSON, including constructor and special member triviality:

```fsharp
type ClassDecl = {
    Name: string
    Methods: Declaration list          // CXXMethodDecl → Function declarations
    Constructors: Declaration list     // CXXConstructorDecl → Function declarations
    Fields: FieldDecl list
    Documentation: string option
    IsAbstract: bool
    HasUserDestructor: bool            // non-implicit CXXDestructorDecl present
    HasUserCopyConstructor: bool       // non-implicit copy ctor (const T& param)
    HasUserMoveConstructor: bool       // non-implicit move ctor (T&& param)
}
```

Methods are parsed with `IsVirtual`, `IsStatic`, `IsInline` flags, and full parameter/return type signatures. The constructor extraction captures `CXXConstructorDecl` inner nodes separately from methods (constructors do not appear in the `Methods` list). Special member detection uses clang's `isImplicit` attribute and parameter type inspection via `qualType` to distinguish copy constructors (single `const ClassName &` parameter) from move constructors (single `ClassName &&` parameter).

## 3. Proposed Pilot Signals for C++ Classes

### 3.1 New Diagnostic Signals

Extend the diagnostic signal set with class-aware signals:

```fsharp
// New DiagSuggestion variants
| PimplClassDetected of className: string * size: int * hasDestructor: bool
| CppOnlyOperations of operations: string list
| MangledSymbolsAvailable of count: int
| ExternCGapDetected of cppOps: string list * cOps: string list
```

**`PimplClassDetected`**: Raised when a class has exactly one non-static field that is a smart pointer (matching patterns like `std::shared_ptr<...>`, `std::unique_ptr<...>`, or the XRT `detail::pimpl<T>` base class). The signal carries the class name, computed ABI size, and whether a non-trivial destructor exists.

**`CppOnlyOperations`**: Raised when operations identified in C++ class methods have no corresponding `extern "C"` function with matching semantics. This is the "gap analysis" signal, computed by correlating C++ method names with C function names from the same library.

**`MangledSymbolsAvailable`**: Raised after checking the library's `.dynsym` table for mangled symbols matching the discovered classes. Confirms that dynamic binding is feasible.

**`ExternCGapDetected`**: The composite signal. Lists operations available only in C++ (gap) versus operations available in both C and C++ (covered). This gives the downstream pipeline a clear decision: use `extern "C"` for covered operations, use mangled C++ for gap operations, or bind everything via C++ for consistency.

### 3.2 Class Analysis Pipeline

The analysis runs in three stages:

**Stage 1: Structure Classification** *(implemented in CppClassAnalysis.fs)*

For each `ClassDecl` in a `CppHeader`, classify the class:

```fsharp
type CppClassKind =
    | PimplClass of implType: string * size: int
    | ValueClass of size: int * returnConvention: ReturnConvention
    | InterfaceClass    // pure virtual, abstract
    | OpaqueClass       // no fields visible, opaque pointer patterns
    | PODClass of size: int   // trivially copyable, no destructor
```

The `ReturnConvention` discriminated union captures the SysV x86_64 ABI return behavior:

```fsharp
type ReturnConvention =
    | RegisterReturn    // rax or rax:rdx, trivially-copyable <= 16 bytes
    | SretReturn        // hidden first parameter (rdi) for caller-allocated storage
```

**Triviality analysis:** A C++ class is non-trivially copyable (triggering `SretReturn`) if it has a user-defined destructor, copy constructor, or move constructor. This is detected from the clang AST's `CXXRecordDecl` inner nodes. `CppParser.fs` now extracts `HasUserDestructor`, `HasUserCopyConstructor`, and `HasUserMoveConstructor` by filtering for `CXXDestructorDecl` / `CXXConstructorDecl` nodes that are not implicit. Parameter type inspection distinguishes copy constructors (const lvalue ref to self) from move constructors (rvalue ref to self) using the `qualType` field from the AST JSON.

Detection heuristics for `PimplClass`:
- Single non-static field of smart pointer type
- Inherits from a `detail::pimpl<T>` or similar base
- Constructor/destructor both declared (non-trivial lifecycle)
- All methods are non-virtual (pimpl delegates to impl)

Detection for `PODClass`:
- No user destructor, copy constructor, or move constructor
- All fields are scalars or fixed-size arrays
- Trivially copyable (no virtual, no smart pointers)

**sret implications for method return types:** The `analyzeMethodReturn` function cross-references each method's return type against the set of known class declarations. If the return type is a non-trivially-copyable class, `SretReturn` is signaled. The code generator inserts a hidden `retStorage: nativeint` parameter as the first argument, shifting `this` to the second position and all other arguments by one register. This was empirically confirmed on Strix Halo: `xrt::device::register_xclbin` returns `xrt::uuid` via sret despite uuid being only 16 bytes, because uuid has user-defined constructors.

**Stage 2: Symbol Correlation**

Cross-reference class methods against the library's `.dynsym`:

```fsharp
type SymbolAvailability = {
    ClassName: string
    Constructors: (string * string) list    // (signature, mangled_symbol)
    Destructor: string option                // mangled D1 symbol
    Methods: (string * string * string) list // (method_name, signature, mangled_symbol)
    MissingFromDynsym: string list           // methods declared but not exported
}
```

This stage reads the shared library via `nm -D` (or ELF parsing) and matches demangled names against the parsed class methods. Methods that are declared in headers but not exported in `.dynsym` (e.g., inline-only methods) are flagged as `MissingFromDynsym`, since they cannot be bound dynamically.

**Stage 3: Gap Analysis**

Compare the C++ class method surface against the `extern "C"` function surface:

```fsharp
type DriverSpaceAnalysis = {
    CoveredByCApi: string list         // operations available in both C and C++
    CppOnlyOps: string list            // operations available only in C++
    CApiOnlyOps: string list           // operations only in C (no class equivalent)
    RecommendedStrategy: BindingStrategy
}

type BindingStrategy =
    | PureC                 // All needed ops have C equivalents
    | PureCpp               // C API is insufficient; bind entire surface via C++
    | Hybrid of cOps: string list * cppOps: string list
```

For XRT, the analysis would produce `Hybrid`: UUID extraction via C API, device/context/kernel/bo/run via C++ classes.

### 3.3 pilot.toml Extensions

The pilot configuration needs a new section for C++ class binding control:

```toml
[options]
opaque_handles = true
flags_enums = true
cpp_classes = true                    # NEW: enable C++ class analysis

[cpp]                                 # NEW section
symbol_library = "libxrt_coreutil.so"  # library to scan for mangled symbols
pimpl_detection = true                # enable pimpl pattern detection
gap_analysis = true                   # compare C vs C++ API surfaces

[[cpp.class]]                         # NEW: per-class overrides
name = "xrt::device"
namespace = "Device"
bind = true

[[cpp.class]]
name = "xrt::hw_context"
namespace = "HwContext"
bind = true

[[cpp.class]]
name = "xrt::uuid"
kind = "pod"                          # override: treat as POD, no destructor
size = 16
```

The `[[cpp.class]]` array allows explicit inclusion/exclusion of classes and namespace assignment, parallel to the existing `[[namespace]]` array for C functions.

## 4. Integration with Declaration Algebra

### 4.1 OnClass Implementation *(implemented)*

The `OnClass` handler is the entry point for C++ class analysis in each algebra:

**FidelityCodeGenerator (generationAlgebra):** *(implemented)*
```fsharp
OnClass = fun c ->
    if c.Name = "" then GNone
    else
        match CppClassAnalysis.classifyClass c with
        | PimplClass(_, size) ->
            GCppClassBindings (generatePimplBindings libraryName knownClasses c size)
        | PODClass size ->
            GCppClassBindings (generatePodBindings c size)
        | ValueClass(size, rc) ->
            GCppClassBindings (generateValueClassBindings libraryName knownClasses c size rc)
        | InterfaceClass -> GNone
        | OpaqueClass -> GNone
```

The `GCppClassBindings` variant carries `FsDecl list` and is collected alongside enums, structs, functions, and macros in the `generateModule` assembly phase. The `knownClasses` map (built by `CppClassAnalysis.buildClassMap`) enables cross-referencing method return types for sret detection.

**PilotAnalyzer (classAnalysisAlgebra):** *(pending)*
```fsharp
OnClass = fun c ->
    let kind = classifyClass c
    let hasExportedMethods = checkDynsym libraryPath c
    Some { Name = c.Name; Kind = kind; Exported = hasExportedMethods }
```

**WrapperCodeGenerator (wrapperAlgebra):** *(deferred)*
Layer 2 wrappers for C++ classes are deferred pending PSG integration. Lifecycle management (construction, destruction) is handled by the PSG's DTS/DMM system via the `PimplLifecycle` coeffect, not by generated wrapper code. Layer 2's role for C++ classes is limited to hiding sret mechanics and providing typed construction helpers, which depends on the PSG's `CppPimpl` attribute integration being specified.

### 4.2 New Generation Result Variants

The `FsDecl` / generation result types need new variants for C++ class output:

```fsharp
type GenerationResult =
    | GNone
    | GDecls of FsDecl list
    | GCppPimplBindings of PimplBindingSet  // NEW
    | GPODTypeDecl of FsDecl                // NEW
```

A `PimplBindingSet` contains:
- The struct type declaration (16 bytes, with `CppPimpl` attribute)
- Constructor FidelityExtern declarations (mangled symbols)
- Destructor FidelityExtern declaration
- Method FidelityExtern declarations
- A companion module with safe wrapper functions

## 5. Symbol Mangling Strategy

### 5.1 From ClassDecl to Mangled Names

The Itanium ABI mangling is deterministic from the class name, method name, and parameter types. Farscape can compute mangled names from the parsed ClassDecl without running the demangler in reverse:

```
_Z                          // Itanium prefix
N                           // nested name
3xrt                        // namespace "xrt" (length-prefixed)
6device                     // class "device" (length-prefixed)
C1                          // C1 = complete object constructor
E                           // end of nested name
j                           // unsigned int parameter
```

The rules for common types:
- `unsigned int` → `j`
- `unsigned long` → `m`
- `int` → `i`
- `void` → `v`
- `const T&` → `RK` + encoding of T
- `T*` → `P` + encoding of T
- `std::string` → `NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE`
- `std::string_view` → `St17basic_string_viewIcSt11char_traitsIcEE`
- `xrt::uuid` → `NS_4uuidE` (within xrt namespace context)

Farscape would maintain a type-encoding table and compose mangled names from the ClassDecl's parsed signatures.

### 5.2 Validation Against .dynsym

After computing mangled names, validate each against the library's `.dynsym` table. This catches:
- ABI version mismatches (different GCC version, different libstdc++)
- Inline-only methods (no exported symbol)
- Template instantiations that weren't exported

Symbols that fail validation are flagged; the Pilot raises a warning and excludes them from binding generation.

## 6. Putting It Together: XRT Example

Given the xrt-coreutil pilot configuration with `cpp_classes = true`, the analysis would proceed:

1. **Discovery**: PilotDiscovery classifies `xrt_device.h`, `xrt_hw_context.h`, etc. as `CppHeader` with `hasExternC = true` (mixed headers)

2. **Parsing**: CppParser extracts `ClassDecl` for `xrt::device`, `xrt::hw_context`, `xrt::kernel`, `xrt::bo`, `xrt::run`, `xrt::xclbin`, `xrt::uuid`

3. **Classification**:
   - `xrt::device` → `PimplClass("device_impl", 16)` (inherits `detail::pimpl`)
   - `xrt::hw_context` → `PimplClass("hw_context_impl", 16)`
   - `xrt::kernel` → `PimplClass("kernel_impl", 16)`
   - `xrt::bo` → `PimplClass("bo_impl", 16)`
   - `xrt::run` → `PimplClass("run_impl", 16)`
   - `xrt::xclbin` → `PimplClass("xclbin_impl", 16)`
   - `xrt::uuid` → `PODClass(16)` (no destructor, trivially copyable)

4. **Symbol correlation**: nm -D scan confirms mangled symbols for all constructors, destructors, and methods. Reports methods not exported (inline-only).

5. **Gap analysis**: `hw_context`, `register_xclbin`, `kernel(hw_context, ...)` have no C API equivalents → `ExternCGapDetected` raised. Recommendation: `Hybrid` strategy.

6. **Signal emission**:
   - `PimplClassDetected("xrt::hw_context", 16, true)`
   - `CppOnlyOperations(["hw_context construction", "register_xclbin", "kernel via hw_context"])`
   - `MangledSymbolsAvailable(47)` (count of matched symbols)
   - `ExternCGapDetected(cppOps=["hw_context", "register_xclbin", ...], cOps=["xrtDeviceOpen", "xrtBOAlloc", ...])`

7. **Code generation**: FidelityCodeGenerator.OnClass produces `GCppPimplBindings` for each pimpl class, containing FidelityExtern declarations against mangled symbols, with `CppPimpl` attributes carrying destructor symbols.

## 7. Implementation Sequence

1. ~~**Add `CppClassKind` type and `classifyClass` function**~~ *(done)* — `CppClassAnalysis.fs` under Farscape.Core. Includes `ReturnConvention`, `classifyReturnConvention`, `classifyClass`, `analyzeMethodReturn`, `buildClassMap`, and `estimateClassSize`.

2. ~~**Extend `CppParser.ClassDecl`**~~ *(done)* — Added `Constructors`, `HasUserDestructor`, `HasUserCopyConstructor`, `HasUserMoveConstructor` fields. CXXRecordDecl processing captures constructor inner nodes and inspects destructor/copy/move constructor triviality.

3. ~~**Implement OnClass in FidelityCodeGenerator**~~ *(done)* — Layer 1 binding generation for pimpl, POD, and value classes with sret-aware method declarations. Constructors, destructors, and methods emit `FidelityExtern` against mangled symbols.

4. ~~**Extend pilot.toml schema**~~ *(done)* — `[cpp]` section with `symbol_library`, `pimpl_detection`, `gap_analysis`, and `[[cpp.class]]` per-class overrides. Serialization and deserialization in `PilotSerializer.fs`. `CppConfig`, `CppClassSpec`, `CppDiagnostic` types in `PilotTypes.fs`.

5. **Implement symbol correlation** using `nm -D` output parsing (or direct ELF `.dynsym` reading). Cross-reference against ClassDecl methods.

6. **Implement gap analysis** comparing `extern "C"` function names against C++ class method names within the same library.

7. **Add diagnostic signals** to PilotDiscovery for the new signal types.

8. **Implement OnClass in PilotAnalyzer** using the classAnalysisAlgebra pattern.

9. **Implement Itanium name mangling** for the common type subset (scalars, references, std::string, std::string_view, nested class names).

Steps 1-4 are complete. Steps 5-6 are analysis-only and can be validated against XRT without generating bindings. Steps 7-8 integrate the signals into the Pilot report. Step 9 can be deferred if symbol names are read directly from `.dynsym` (matching demangled names against parsed signatures).
