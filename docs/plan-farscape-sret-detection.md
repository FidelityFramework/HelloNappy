# Plan: Farscape Pilot Sret Detection for C++ Method Return Types

## Context

HelloNappy's `device.register_xclbin()` crashed with "double free or corruption" because `xrt::uuid` (16 bytes) is classified as MEMORY under SysV x86_64 ABI, triggering hidden sret (struct-return) pointer convention. The Clef binding passed two arguments (this, xclbin) but the callee expected three (sret, this, xclbin). The sret pointer landed in `rdi`, overwriting the device's `shared_ptr` storage with uuid bytes.

The existing pimpl lifetime design doc (Section 4.3) incorrectly states: "XrtUuid (16 bytes, align 1, POD) is returned in rax:rdx per SysV x86_64 convention." Empirical testing proves this wrong: `xrt::uuid` has user-defined constructors, making it non-trivially copyable, which triggers MEMORY classification and sret return.

This plan covers two deliverables:
1. Implement sret detection in Farscape's Pilot pre-analysis phase
2. Update the pimpl lifetime design document to reflect the sret discovery

## Implementation Plan

### Step 1: Extend CppParser.fs to capture constructors and destructors

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/CppParser.fs`

The `CXXRecordDecl` handler (lines 589-621) currently captures only `CXXMethodDecl` and `FunctionDecl` inner nodes. It does not capture `CXXConstructorDecl` or `CXXDestructorDecl`. These are required for triviality analysis.

Changes:
- Add `Constructors: FunctionDecl list` and `HasDestructor: bool` fields to `ClassDecl`
- In the `CXXRecordDecl` processing block, filter for `CXXConstructorDecl` and `CXXDestructorDecl` kinds
- Extract constructor parameter types (needed for copy constructor detection)
- Detect `isImplicit` flag from clang AST to distinguish compiler-generated vs user-defined special members
- Detect `isTrivial` flag when available on `CXXConstructorDecl`/`CXXDestructorDecl` nodes

New `ClassDecl`:
```fsharp
and ClassDecl = {
    Name: string
    Methods: Declaration list
    Constructors: Declaration list       // NEW: CXXConstructorDecl nodes
    HasUserDestructor: bool              // NEW: non-implicit destructor present
    HasUserCopyConstructor: bool         // NEW: non-implicit copy ctor present
    HasUserMoveConstructor: bool         // NEW: non-implicit move ctor present
    Fields: FieldDecl list
    Documentation: string option
    IsAbstract: bool
}
```

### Step 2: Add ABI return classification to CppClassAnalysis.fs (new module)

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/CppClassAnalysis.fs` (new)

This module implements the SysV x86_64 ABI return classification rules. The core question: given a C++ class type, is it returned in registers (`rax:rdx`) or via hidden sret pointer?

Under the Itanium C++ ABI / SysV x86_64 ABI:
- A type is classified as MEMORY if it has a non-trivial copy constructor, non-trivial move constructor, or non-trivial destructor
- A type <= 16 bytes with all-INTEGER eightbytes and trivial special members is returned in `rax:rdx`
- A type > 16 bytes is always MEMORY

The analysis function:
```fsharp
type ReturnConvention =
    | RegisterReturn           // Returned in rax (<=8 bytes) or rax:rdx (<=16 bytes)
    | SretReturn               // Hidden sret pointer as first argument

/// Determine whether a C++ class type uses sret for return values.
/// This affects binding generation for methods that return this type.
let classifyReturnConvention (cls: CppParser.ClassDecl) : ReturnConvention =
    // Non-trivial special members → MEMORY → sret
    if cls.HasUserDestructor || cls.HasUserCopyConstructor || cls.HasUserMoveConstructor then
        SretReturn
    // Size > 16 bytes → MEMORY → sret
    elif computeClassSize cls > 16 then
        SretReturn
    // Abstract classes are never returned by value
    elif cls.IsAbstract then
        SretReturn
    else
        RegisterReturn
```

Additionally, integrate with the existing `CppClassKind` classification from the navigation design doc:
```fsharp
type CppClassKind =
    | PimplClass of implType: string * size: int
    | ValueClass of size: int * isTrivial: bool * returnConvention: ReturnConvention
    | InterfaceClass
    | OpaqueClass
    | PODClass of size: int
```

### Step 3: Integrate sret awareness into method binding generation

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/FidelityCodeGenerator.fs`

When `OnClass` generates bindings for C++ class methods, it must check the return type of each method. If the return type is a class with `SretReturn` convention, the generated `FidelityExtern` declaration must include the sret pointer as the first parameter.

For methods returning sret types:
```clef
/// Generated with sret: caller provides return storage
[<FidelityExtern("xrt_coreutil", "_ZN3xrt6device15register_xclbinERKNS_6xclbinE")>]
let deviceRegisterXclbin (retStorage: byref<XrtUuid>) (this: byref<XrtDevice>) (xclbin: inref<XrtXclbin>) : unit =
    NativeDefault.zeroed ()
```

For methods returning register types:
```clef
/// No sret: return value in rax
[<FidelityExtern("xrt_coreutil", "_ZNK3xrt6kernel8group_idEi")>]
let kernelGroupId (this: inref<XrtKernel>) (argno: int) : int =
    NativeDefault.zeroed ()
```

The `generationAlgebra.OnClass` handler needs a new `DeclGroup` variant:
```fsharp
type private DeclGroup =
    | GEnum of FsDecl list
    | GStruct of FsDecl list
    | GFunc of CppParser.FunctionDecl
    | GMacro of FsDecl list
    | GCppPimplBindings of FsDecl list   // NEW
    | GPODTypeDecl of FsDecl list        // NEW
    | GNone
```

### Step 4: Add return type cross-reference in Symbol Correlation

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/CppClassAnalysis.fs`

When correlating class methods against `.dynsym`, extend the `SymbolAvailability` type to include return convention per method:

```fsharp
type MethodBinding = {
    MethodName: string
    MangledSymbol: string
    Parameters: (string * string) list
    ReturnType: string
    ReturnConvention: ReturnConvention    // NEW
}

type SymbolAvailability = {
    ClassName: string
    Constructors: MethodBinding list
    Destructor: MethodBinding option
    Methods: MethodBinding list
    MissingFromDynsym: string list
}
```

The `ReturnConvention` is determined by looking up the return type in the parsed class declarations. If the return type is a known class with non-trivial special members, it gets `SretReturn`. If it's a scalar, pointer, or trivially-copyable struct <= 16 bytes, it gets `RegisterReturn`.

### Step 5: Extend PilotTypes.fs with C++ class configuration

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/PilotTypes.fs`

Add types for C++ class binding configuration as described in the navigation design doc:

```fsharp
/// C++ class binding specification in pilot.toml
type CppClassSpec = {
    /// Fully qualified C++ class name, e.g. "xrt::device"
    Name: string
    /// Clef namespace for generated bindings
    Namespace: string
    /// Whether to generate bindings (default true)
    Bind: bool
    /// Override kind detection: "pimpl", "pod", "value", "interface"
    KindOverride: string option
    /// Override size in bytes (for when clang can't compute it)
    SizeOverride: int option
}

/// C++ binding configuration section in pilot.toml
type CppConfig = {
    /// Library to scan for mangled symbols
    SymbolLibrary: string
    /// Enable pimpl pattern detection
    PimplDetection: bool
    /// Enable C vs C++ gap analysis
    GapAnalysis: bool
    /// Per-class overrides
    Classes: CppClassSpec list
}
```

Extend `PilotProject`:
```fsharp
type PilotProject = {
    // ... existing fields ...
    /// C++ class binding configuration (None = no C++ class analysis)
    CppConfig: CppConfig option
}
```

### Step 6: Add diagnostic signals for sret detection

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/PilotTypes.fs` or a new `PilotDiagnostics.fs`

New diagnostic signal types:
```fsharp
type CppDiagnostic =
    | PimplClassDetected of className: string * size: int * hasDestructor: bool
    | SretReturnDetected of className: string * methodName: string * returnTypeName: string
    | CppOnlyOperations of operations: string list
    | MangledSymbolsAvailable of count: int
    | ExternCGapDetected of cppOps: string list * cOps: string list
```

The `SretReturnDetected` diagnostic is the new signal that specifically warns about methods requiring hidden sret pointers. This gives the developer visibility into which bindings have non-trivial return conventions.

### Step 7: Update the pimpl lifetime design document

**File**: `/home/hhh/repos/HelloNappy/docs/cpp-pimpl-lifetime-design.md`

Corrections required:
1. Section 2 (ABI Verification): Add `xrt::uuid` row noting it has user-defined constructors, making it non-trivially copyable despite being 16 bytes. Add a column for `Trivially Copyable` to the type table.
2. Section 4.3 (Method Binding): Replace the incorrect claim "XrtUuid (16 bytes, align 1, POD) is returned in rax:rdx per SysV x86_64 convention" with the correct sret analysis.
3. New Section 4.6 (or expand 4.3): Document the sret detection rule and its implications for binding generation.
4. Section 5 (Proposed Design, Method Binding): Update the `registerXclbin` example to show sret-aware binding with `retStorage` parameter.
5. Phase 2 description: Add "sret detection for non-trivially-copyable return types" to Farscape code generation requirements.

### Step 8: Extend PilotSerializer.fs for [cpp] TOML section

**File**: `/home/hhh/repos/Farscape/src/Farscape.Core/PilotSerializer.fs`

Add TOML deserialization for the `[cpp]` section and `[[cpp.class]]` array. This follows the same pattern as existing `[[namespace]]` array deserialization.

## File Summary

| File | Action | Description |
|------|--------|-------------|
| `CppParser.fs` | Modify | Capture constructors, destructors, triviality flags in ClassDecl |
| `CppClassAnalysis.fs` | Create | Return convention classification, class kind analysis |
| `FidelityCodeGenerator.fs` | Modify | OnClass handler produces pimpl/POD bindings with sret awareness |
| `DeclarationAlgebra.fs` | No change | OnClass slot already exists; consumers implement it |
| `PilotTypes.fs` | Modify | CppConfig, CppClassSpec types; CppDiagnostic signals |
| `PilotSerializer.fs` | Modify | TOML deserialization for [cpp] section |
| `CodeAST.fs` | No change | Existing FsDecl variants sufficient |
| `cpp-pimpl-lifetime-design.md` | Modify | Correct sret analysis, update examples |
| `farscape-pilot-cpp-navigation.md` | Modify | Add ReturnConvention to Stage 1 classification |

## Implementation Order

1. CppParser.fs ClassDecl extension (captures data needed by everything else)
2. CppClassAnalysis.fs (pure analysis module, independently testable)
3. PilotTypes.fs (types for configuration and diagnostics)
4. FidelityCodeGenerator.fs OnClass (produces actual bindings)
5. PilotSerializer.fs (TOML integration)
6. Design document updates
7. Test against XRT headers on Strix Halo

Steps 1-2 are analysis-only. Step 3 is type definitions. Step 4 is the code generation. Steps 5-6 are configuration and documentation. Step 7 validates end-to-end.

## Validation

The primary validation target is XRT: parse the XRT C++ headers, detect that `xrt::uuid` has non-trivial constructors (SretReturn), generate bindings for `device::register_xclbin` with the correct sret parameter, and verify the generated `.clef` matches the hand-written fix in `XrtCppBindings.clef`.

Secondary validation: any other XRT method returning a non-trivially-copyable type should also get sret treatment automatically.
