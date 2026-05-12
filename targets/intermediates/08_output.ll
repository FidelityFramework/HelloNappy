; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

@str_252472541 = private constant [2 x i8] c"\0A\00"
@str_2166136261 = private constant [1 x i8] zeroinitializer
@str_881850561 = private constant [63 x i8] c"  ============================================================\00"
@str_2669768378 = private constant [51 x i8] c"            HelloNappy - NPU Element-wise Multiply\00"
@str_1454584197 = private constant [53 x i8] c"           Clef + Fidelity on AMD XDNA2 (Strix Halo)\00"
@str_2749779032 = private constant [39 x i8] c"  Samples:  64 (4 tiles x 16 elements)\00"
@str_3805254098 = private constant [45 x i8] c"  Kernel:   MLIR_AIE (element-wise multiply)\00"
@str_1348624963 = private constant [38 x i8] c"  API:      XRT C++ (hw_context path)\00"
@str_1789393286 = private constant [37 x i8] c"  [host] Generating input signals...\00"
@str_3381554894 = private constant [45 x i8] c"  Signal A: Triangular (period=32, peak=100)\00"
@str_2459907173 = private constant [43 x i8] c"  ----------------------------------------\00"
@str_2956494562 = private constant [4 x i8] c"  [\00"
@str_2653362157 = private constant [5 x i8] c"] = \00"
@str_1432048819 = private constant [38 x i8] c"  Signal B: Square (period=16, +1/-1)\00"
@str_2813916733 = private constant [36 x i8] c"  [npu] Dispatching A * B to NPU...\00"
@str_2967646602 = private constant [39 x i8] c"  [npu] Constructing xrt::device(0)...\00"
@str_2625141364 = private constant [19 x i8] c"libxrt_coreutil.so\00"
@str_883560074 = private constant [19 x i8] c"_ZN3xrt6deviceC1Ej\00"
@str_3160808782 = private constant [28 x i8] c"  [npu] Device constructed.\00"
@str_2949392193 = private constant [48 x i8] c"  [npu] Loading xclbin: HelloNappyKernel.xclbin\00"
@str_1671089470 = private constant [24 x i8] c"HelloNappyKernel.xclbin\00"
@str_312632585 = private constant [65 x i8] c"  FAILED: HelloNappyKernel.xclbin not found in working directory\00"
@str_3526181431 = private constant [47 x i8] c"  FAILED: xclbin file is empty or lseek failed\00"
@str_2298756870 = private constant [22 x i8] c"  [npu] Xclbin file: \00"
@str_3193265482 = private constant [7 x i8] c" bytes\00"
@str_1695810785 = private constant [29 x i8] c"  FAILED: mmap returned NULL\00"
@str_4272354865 = private constant [43 x i8] c"  FAILED: mmap of xclbin file (MAP_FAILED)\00"
@str_1331060057 = private constant [48 x i8] c"  [npu] Constructing xrt::xclbin from buffer...\00"
@str_148083914 = private constant [25 x i8] c"_ZN3xrt6xclbinC1EPK4axlf\00"
@str_1990372175 = private constant [23 x i8] c"  [npu] Xclbin parsed.\00"
@str_1541936065 = private constant [42 x i8] c"  [npu] Registering xclbin with device...\00"
@str_1421638346 = private constant [46 x i8] c"_ZN3xrt6device15register_xclbinERKNS_6xclbinE\00"
@str_890384660 = private constant [27 x i8] c"  [npu] Xclbin registered.\00"
@str_2313858714 = private constant [35 x i8] c"  [npu] Extracting UUID (C API)...\00"
@str_3471125507 = private constant [23 x i8] c"xrtXclbinAllocFilename\00"
@str_2171443071 = private constant [49 x i8] c"  FAILED: C API xclbin alloc for UUID extraction\00"
@str_985705436 = private constant [17 x i8] c"xrtXclbinGetUUID\00"
@str_2233140893 = private constant [20 x i8] c"xrtXclbinFreeHandle\00"
@str_1993281327 = private constant [36 x i8] c"  FAILED: UUID extraction returned \00"
@str_4241225077 = private constant [24 x i8] c"  [npu] UUID extracted.\00"
@str_5669133 = private constant [54 x i8] c"  [npu] Constructing xrt::hw_context (shared mode)...\00"
@str_2036594552 = private constant [65 x i8] c"_ZN3xrt10hw_contextC1ERKNS_6deviceERKNS_4uuidENS0_11access_modeE\00"
@str_2645884249 = private constant [38 x i8] c"  [npu] Hardware context constructed.\00"
@str_4137818069 = private constant [46 x i8] c"  [npu] Constructing xrt::kernel(MLIR_AIE)...\00"
@str_174970041 = private constant [9 x i8] c"MLIR_AIE\00"
@str_3579619303 = private constant [90 x i8] c"_ZN3xrt6kernelC1ERKNS_10hw_contextERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE\00"
@str_3014418687 = private constant [28 x i8] c"  [npu] Kernel constructed.\00"
@str_521063137 = private constant [57 x i8] c"  [npu] Loading instructions: HelloNappyKernel_insts.bin\00"
@str_727666373 = private constant [27 x i8] c"HelloNappyKernel_insts.bin\00"
@str_1032785844 = private constant [42 x i8] c"  FAILED: could not open instruction file\00"
@str_3562081859 = private constant [52 x i8] c"  FAILED: instruction file is empty or lseek failed\00"
@str_2404049826 = private constant [27 x i8] c"  [npu] Instruction file: \00"
@str_901603428 = private constant [27 x i8] c"_ZNK3xrt6kernel8group_idEi\00"
@str_4268981797 = private constant [40 x i8] c"_ZN3xrt2boC1ERKNS_6deviceEmNS0_5flagsEj\00"
@str_561747758 = private constant [17 x i8] c"_ZN3xrt2bo3mapEv\00"
@str_2133101870 = private constant [33 x i8] c"  FAILED: instruction buffer map\00"
@str_2688837346 = private constant [38 x i8] c"  FAILED: incomplete instruction read\00"
@str_2691639821 = private constant [39 x i8] c"_ZN3xrt2bo4syncE18xclBOSyncDirectionmm\00"
@str_943300581 = private constant [16 x i8] c"  [npu] Loaded \00"
@str_2853519816 = private constant [19 x i8] c" instruction words\00"
@str_3554770186 = private constant [32 x i8] c"  [npu] Data buffers allocated.\00"
@str_2485913001 = private constant [30 x i8] c"  [npu] Staging input data...\00"
@str_2866216931 = private constant [27 x i8] c"  FAILED: map data buffers\00"
@str_25473802 = private constant [27 x i8] c"  [npu] Input data staged.\00"
@str_4025848328 = private constant [40 x i8] c"  [npu] Setting DPU kernel arguments...\00"
@str_3658896503 = private constant [28 x i8] c"_ZN3xrt3runC1ERKNS_6kernelE\00"
@str_3281630182 = private constant [36 x i8] c"_ZN3xrt3run16set_arg_at_indexEiPKvm\00"
@str_1149945587 = private constant [41 x i8] c"_ZN3xrt3run16set_arg_at_indexEiRKNS_2boE\00"
@str_2819387185 = private constant [30 x i8] c"  [npu] Dispatching kernel...\00"
@str_1961933879 = private constant [20 x i8] c"_ZN3xrt3run5startEv\00"
@str_174108613 = private constant [65 x i8] c"_ZNK3xrt3run4waitERKNSt6chrono8durationIlSt5ratioILl1ELl1000EEEE\00"
@str_848811278 = private constant [33 x i8] c"  [npu] Kernel completed (state=\00"
@str_30898590 = private constant [3 x i8] c").\00"
@str_720993828 = private constant [31 x i8] c"  [npu] Reading back result...\00"
@str_3455825181 = private constant [28 x i8] c"  FAILED: map output buffer\00"
@str_498240013 = private constant [16 x i8] c"_ZN3xrt3runD1Ev\00"
@str_1256533708 = private constant [15 x i8] c"_ZN3xrt2boD1Ev\00"
@str_2483709138 = private constant [19 x i8] c"_ZN3xrt6kernelD1Ev\00"
@str_3884416987 = private constant [24 x i8] c"_ZN3xrt10hw_contextD1Ev\00"
@str_2487471693 = private constant [19 x i8] c"_ZN3xrt6deviceD1Ev\00"
@str_1329553900 = private constant [22 x i8] c"  [npu] Cleanup done.\00"
@str_434183522 = private constant [43 x i8] c"  Output: A * B (computed on NPU, 4 tiles)\00"
@str_780913493 = private constant [8 x i8] c"  Done.\00"

declare ptr @malloc(i64)

declare i64 @write(i64, i64, i64)

declare i64 @dlopen(i64, i64)

declare i64 @dlsym(i64, i64)

declare i64 @openat(i64, i64, i64)

declare i64 @lseek(i64, i64, i64)

declare i64 @close(i64)

declare i64 @mmap(i64, i64, i64, i64, i64, i64)

declare i64 @memcpy(i64, i64, i64)

declare i64 @read(i64, i64, i64)

declare i64 @munmap(i64, i64)

define i32 @Fidelity.Libc.IO.lseek(i64 %0, i64 %1, i64 %2) {
  ret i32 0
}

define i32 @Fidelity.Libc.IO.close(i64 %0) {
  ret i32 0
}

define i32 @Fidelity.Libc.IO.read(i64 %0, ptr %1, ptr %2, i64 %3, i64 %4, i64 %5, i64 %6) {
  ret i32 0
}

define i32 @Fidelity.Libc.IO.openat(i64 %0, ptr %1, ptr %2, i64 %3, i64 %4, i64 %5, i64 %6) {
  ret i32 0
}

define i32 @Fidelity.Libc.Memory.mmap(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9) {
  ret i32 0
}

define i32 @Fidelity.Libc.Memory.munmap(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5) {
  ret i32 0
}

define { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %0) {
  %2 = call ptr @malloc(i64 21)
  %3 = alloca i64, i64 1, align 8
  store i64 20, ptr %3, align 4
  %4 = icmp slt i64 %0, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = sub i64 0, %0
  br label %8

7:                                                ; preds = %1
  br label %8

8:                                                ; preds = %5, %7
  %9 = phi i64 [ %0, %7 ], [ %6, %5 ]
  br label %10

10:                                               ; preds = %8
  %11 = alloca i64, i64 1, align 8
  store i64 %9, ptr %11, align 4
  %12 = alloca i1, i64 1, align 1
  store i1 false, ptr %12, align 1
  %13 = load i64, ptr %11, align 4
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %20

15:                                               ; preds = %10
  %16 = load i64, ptr %3, align 4
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 %16
  store i8 48, ptr %17, align 1
  %18 = load i64, ptr %3, align 4
  %19 = sub i64 %18, 1
  store i64 %19, ptr %3, align 4
  store i1 true, ptr %12, align 1
  br label %20

20:                                               ; preds = %15, %10
  br label %21

21:                                               ; preds = %38, %20
  %22 = load i1, ptr %12, align 1
  %23 = xor i1 %22, true
  br i1 %23, label %24, label %39

24:                                               ; preds = %21
  %25 = load i64, ptr %11, align 4
  %26 = srem i64 %25, 10
  %27 = load i64, ptr %3, align 4
  %28 = add i64 %26, 48
  %29 = trunc i64 %28 to i8
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 %27
  store i8 %29, ptr %30, align 1
  %31 = load i64, ptr %3, align 4
  %32 = sub i64 %31, 1
  store i64 %32, ptr %3, align 4
  %33 = load i64, ptr %11, align 4
  %34 = sdiv i64 %33, 10
  store i64 %34, ptr %11, align 4
  %35 = load i64, ptr %11, align 4
  %36 = icmp eq i64 %35, 0
  br i1 %36, label %37, label %38

37:                                               ; preds = %24
  store i1 true, ptr %12, align 1
  br label %38

38:                                               ; preds = %37, %24
  br label %21

39:                                               ; preds = %21
  %40 = icmp slt i64 %0, 0
  br i1 %40, label %41, label %46

41:                                               ; preds = %39
  %42 = load i64, ptr %3, align 4
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 %42
  store i8 45, ptr %43, align 1
  %44 = load i64, ptr %3, align 4
  %45 = sub i64 %44, 1
  store i64 %45, ptr %3, align 4
  br label %46

46:                                               ; preds = %41, %39
  %47 = load i64, ptr %3, align 4
  %48 = add i64 %47, 1
  %49 = load i64, ptr %3, align 4
  %50 = sub i64 20, %49
  %51 = getelementptr i8, ptr null, i64 %50
  %52 = ptrtoint ptr %51 to i64
  %53 = call ptr @malloc(i64 %52)
  %54 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } poison, ptr %53, 0
  %55 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %54, ptr %53, 1
  %56 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %55, i64 0, 2
  %57 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %56, i64 %50, 3, 0
  %58 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %57, i64 1, 4, 0
  br label %59

59:                                               ; preds = %62, %46
  %60 = phi i64 [ %67, %62 ], [ 0, %46 ]
  %61 = icmp slt i64 %60, %50
  br i1 %61, label %62, label %68

62:                                               ; preds = %59
  %63 = getelementptr i8, ptr %2, i64 %48
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 %60
  %65 = load i8, ptr %64, align 1
  %66 = getelementptr inbounds nuw i8, ptr %53, i64 %60
  store i8 %65, ptr %66, align 1
  %67 = add i64 %60, 1
  br label %59

68:                                               ; preds = %59
  ret { ptr, ptr, i64, [1 x i64], [1 x i64] } %58
}

define i32 @Console.write(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) {
  %6 = ptrtoint ptr %1 to i64
  %7 = call i64 @write(i64 1, i64 %6, i64 %3)
  ret i32 0
}

define i32 @Console.writeln(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) {
  %6 = call i32 @Console.write(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4)
  %7 = call i64 @write(i64 1, i64 ptrtoint (ptr @str_252472541 to i64), i64 1)
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.deviceConstruct(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.deviceDestruct(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.deviceRegisterXclbin(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.xclbinConstructFromBuffer(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.hwContextConstruct(i64 %0, i64 %1, i64 %2, i64 %3) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.hwContextDestruct(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.kernelConstruct(i64 %0, i64 %1, i64 %2) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.kernelDestruct(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.kernelGroupId(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.boConstructDevice(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.boDestruct(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.boMap(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.boSync(i64 %0, i64 %1, i64 %2, i64 %3) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.runConstruct(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.runDestruct(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.runSetArgScalar(i64 %0, i64 %1, i64 %2, i64 %3) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.runSetArgBO(i64 %0, i64 %1, i64 %2) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.runStart(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.runWait(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.xclbinAllocFilename(i64 %0) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.xclbinGetUUID(i64 %0, i64 %1) {
  ret i32 0
}

define i32 @HelloNappy.XrtCpp.xclbinFreeHandle(i64 %0) {
  ret i32 0
}

define i64 @main(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) {
  %6 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %7 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_881850561, i64 0, i64 62, i64 1)
  %8 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2669768378, i64 0, i64 50, i64 1)
  %9 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1454584197, i64 0, i64 52, i64 1)
  %10 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_881850561, i64 0, i64 62, i64 1)
  %11 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %12 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2749779032, i64 0, i64 38, i64 1)
  %13 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3805254098, i64 0, i64 44, i64 1)
  %14 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1348624963, i64 0, i64 37, i64 1)
  %15 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %16 = alloca i64, i64 64, align 8
  %17 = alloca i64, i64 64, align 8
  %18 = alloca i64, i64 64, align 8
  %19 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1789393286, i64 0, i64 36, i64 1)
  %20 = alloca i64, i64 1, align 8
  store i64 0, ptr %20, align 4
  br label %21

21:                                               ; preds = %41, %5
  %22 = load i64, ptr %20, align 4
  %23 = icmp slt i64 %22, 64
  br i1 %23, label %24, label %44

24:                                               ; preds = %21
  %25 = load i64, ptr %20, align 4
  %26 = srem i64 %25, 32
  %27 = icmp slt i64 %26, 16
  br i1 %27, label %28, label %34

28:                                               ; preds = %24
  %29 = load i64, ptr %20, align 4
  %30 = mul i64 %26, 200
  %31 = sdiv i64 %30, 16
  %32 = sub i64 %31, 100
  %33 = getelementptr inbounds nuw i64, ptr %16, i64 %29
  store i64 %32, ptr %33, align 4
  br label %41

34:                                               ; preds = %24
  %35 = load i64, ptr %20, align 4
  %36 = sub i64 %26, 16
  %37 = mul i64 %36, 200
  %38 = sdiv i64 %37, 16
  %39 = sub i64 100, %38
  %40 = getelementptr inbounds nuw i64, ptr %16, i64 %35
  store i64 %39, ptr %40, align 4
  br label %41

41:                                               ; preds = %28, %34
  %42 = load i64, ptr %20, align 4
  %43 = add i64 %42, 1
  store i64 %43, ptr %20, align 4
  br label %21

44:                                               ; preds = %21
  %45 = alloca i64, i64 1, align 8
  store i64 0, ptr %45, align 4
  br label %46

46:                                               ; preds = %59, %44
  %47 = load i64, ptr %45, align 4
  %48 = icmp slt i64 %47, 64
  br i1 %48, label %49, label %62

49:                                               ; preds = %46
  %50 = load i64, ptr %45, align 4
  %51 = srem i64 %50, 16
  %52 = icmp slt i64 %51, 8
  br i1 %52, label %53, label %56

53:                                               ; preds = %49
  %54 = load i64, ptr %45, align 4
  %55 = getelementptr inbounds nuw i64, ptr %17, i64 %54
  store i64 1, ptr %55, align 4
  br label %59

56:                                               ; preds = %49
  %57 = load i64, ptr %45, align 4
  %58 = getelementptr inbounds nuw i64, ptr %17, i64 %57
  store i64 -1, ptr %58, align 4
  br label %59

59:                                               ; preds = %53, %56
  %60 = load i64, ptr %45, align 4
  %61 = add i64 %60, 1
  store i64 %61, ptr %45, align 4
  br label %46

62:                                               ; preds = %46
  %63 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %64 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3381554894, i64 0, i64 44, i64 1)
  %65 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2459907173, i64 0, i64 42, i64 1)
  %66 = alloca i64, i64 1, align 8
  store i64 0, ptr %66, align 4
  br label %67

67:                                               ; preds = %70, %62
  %68 = load i64, ptr %66, align 4
  %69 = icmp slt i64 %68, 64
  br i1 %69, label %70, label %93

70:                                               ; preds = %67
  %71 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2956494562, i64 0, i64 3, i64 1)
  %72 = load i64, ptr %66, align 4
  %73 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %72)
  %74 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %73, 0
  %75 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %73, 1
  %76 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %73, 2
  %77 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %73, 3, 0
  %78 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %73, 4, 0
  %79 = call i32 @Console.write(ptr %74, ptr %75, i64 %76, i64 %77, i64 %78)
  %80 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2653362157, i64 0, i64 4, i64 1)
  %81 = load i64, ptr %66, align 4
  %82 = getelementptr inbounds nuw i64, ptr %16, i64 %81
  %83 = load i64, ptr %82, align 4
  %84 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %83)
  %85 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %84, 0
  %86 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %84, 1
  %87 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %84, 2
  %88 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %84, 3, 0
  %89 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %84, 4, 0
  %90 = call i32 @Console.writeln(ptr %85, ptr %86, i64 %87, i64 %88, i64 %89)
  %91 = load i64, ptr %66, align 4
  %92 = add i64 %91, 1
  store i64 %92, ptr %66, align 4
  br label %67

93:                                               ; preds = %67
  %94 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %95 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1432048819, i64 0, i64 37, i64 1)
  %96 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2459907173, i64 0, i64 42, i64 1)
  %97 = alloca i64, i64 1, align 8
  store i64 0, ptr %97, align 4
  br label %98

98:                                               ; preds = %101, %93
  %99 = load i64, ptr %97, align 4
  %100 = icmp slt i64 %99, 64
  br i1 %100, label %101, label %124

101:                                              ; preds = %98
  %102 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2956494562, i64 0, i64 3, i64 1)
  %103 = load i64, ptr %97, align 4
  %104 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %103)
  %105 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %104, 0
  %106 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %104, 1
  %107 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %104, 2
  %108 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %104, 3, 0
  %109 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %104, 4, 0
  %110 = call i32 @Console.write(ptr %105, ptr %106, i64 %107, i64 %108, i64 %109)
  %111 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2653362157, i64 0, i64 4, i64 1)
  %112 = load i64, ptr %97, align 4
  %113 = getelementptr inbounds nuw i64, ptr %17, i64 %112
  %114 = load i64, ptr %113, align 4
  %115 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %114)
  %116 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %115, 0
  %117 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %115, 1
  %118 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %115, 2
  %119 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %115, 3, 0
  %120 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %115, 4, 0
  %121 = call i32 @Console.writeln(ptr %116, ptr %117, i64 %118, i64 %119, i64 %120)
  %122 = load i64, ptr %97, align 4
  %123 = add i64 %122, 1
  store i64 %123, ptr %97, align 4
  br label %98

124:                                              ; preds = %98
  %125 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %126 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2813916733, i64 0, i64 35, i64 1)
  %127 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %128 = alloca i64, i64 1, align 8
  store i64 0, ptr %128, align 4
  %129 = alloca i8, i64 16, align 1
  %130 = alloca i8, i64 16, align 1
  %131 = alloca i8, i64 16, align 1
  %132 = alloca i8, i64 16, align 1
  %133 = alloca i8, i64 16, align 1
  %134 = alloca i8, i64 16, align 1
  %135 = alloca i8, i64 16, align 1
  %136 = alloca i8, i64 16, align 1
  %137 = alloca i8, i64 16, align 1
  %138 = alloca i64, i64 1, align 8
  store i64 0, ptr %138, align 4
  br label %139

139:                                              ; preds = %142, %124
  %140 = load i64, ptr %138, align 4
  %141 = icmp slt i64 %140, 16
  br i1 %141, label %142, label %163

142:                                              ; preds = %139
  %143 = load i64, ptr %138, align 4
  %144 = getelementptr inbounds nuw i8, ptr %129, i64 %143
  store i8 0, ptr %144, align 1
  %145 = load i64, ptr %138, align 4
  %146 = getelementptr inbounds nuw i8, ptr %130, i64 %145
  store i8 0, ptr %146, align 1
  %147 = load i64, ptr %138, align 4
  %148 = getelementptr inbounds nuw i8, ptr %131, i64 %147
  store i8 0, ptr %148, align 1
  %149 = load i64, ptr %138, align 4
  %150 = getelementptr inbounds nuw i8, ptr %132, i64 %149
  store i8 0, ptr %150, align 1
  %151 = load i64, ptr %138, align 4
  %152 = getelementptr inbounds nuw i8, ptr %133, i64 %151
  store i8 0, ptr %152, align 1
  %153 = load i64, ptr %138, align 4
  %154 = getelementptr inbounds nuw i8, ptr %134, i64 %153
  store i8 0, ptr %154, align 1
  %155 = load i64, ptr %138, align 4
  %156 = getelementptr inbounds nuw i8, ptr %135, i64 %155
  store i8 0, ptr %156, align 1
  %157 = load i64, ptr %138, align 4
  %158 = getelementptr inbounds nuw i8, ptr %136, i64 %157
  store i8 0, ptr %158, align 1
  %159 = load i64, ptr %138, align 4
  %160 = getelementptr inbounds nuw i8, ptr %137, i64 %159
  store i8 0, ptr %160, align 1
  %161 = load i64, ptr %138, align 4
  %162 = add i64 %161, 1
  store i64 %162, ptr %138, align 4
  br label %139

163:                                              ; preds = %139
  %164 = alloca i1, i64 1, align 1
  store i1 false, ptr %164, align 1
  %165 = alloca i1, i64 1, align 1
  store i1 false, ptr %165, align 1
  %166 = alloca i1, i64 1, align 1
  store i1 false, ptr %166, align 1
  %167 = alloca i1, i64 1, align 1
  store i1 false, ptr %167, align 1
  %168 = alloca i1, i64 1, align 1
  store i1 false, ptr %168, align 1
  %169 = alloca i1, i64 1, align 1
  store i1 false, ptr %169, align 1
  %170 = alloca i1, i64 1, align 1
  store i1 false, ptr %170, align 1
  %171 = alloca i1, i64 1, align 1
  store i1 false, ptr %171, align 1
  %172 = alloca i1, i64 1, align 1
  store i1 false, ptr %172, align 1
  %173 = ptrtoint ptr %129 to i64
  %174 = ptrtoint ptr %130 to i64
  %175 = ptrtoint ptr %131 to i64
  %176 = ptrtoint ptr %132 to i64
  %177 = ptrtoint ptr %133 to i64
  %178 = ptrtoint ptr %134 to i64
  %179 = ptrtoint ptr %135 to i64
  %180 = ptrtoint ptr %136 to i64
  %181 = ptrtoint ptr %137 to i64
  %182 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2967646602, i64 0, i64 38, i64 1)
  %183 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %184 = call i64 @dlsym(i64 %183, i64 ptrtoint (ptr @str_883560074 to i64))
  %185 = inttoptr i64 %184 to ptr
  %186 = call i32 %185(i64 %173, i64 0)
  store i1 true, ptr %164, align 1
  %187 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3160808782, i64 0, i64 27, i64 1)
  %188 = alloca i64, i64 1, align 8
  store i64 0, ptr %188, align 4
  %189 = alloca i64, i64 1, align 8
  store i64 0, ptr %189, align 4
  %190 = load i64, ptr %128, align 4
  %191 = icmp eq i64 %190, 0
  br i1 %191, label %192, label %260

192:                                              ; preds = %163
  %193 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2949392193, i64 0, i64 47, i64 1)
  %194 = call ptr @malloc(i64 9)
  store i8 1, ptr %194, align 1
  %195 = getelementptr i8, ptr %194, i32 1
  store i64 ptrtoint (ptr @str_1671089470 to i64), ptr %195, align 4
  %196 = load i8, ptr %194, align 1
  %197 = getelementptr i8, ptr %194, i32 1
  %198 = load i64, ptr %197, align 4
  %199 = icmp ne i8 %196, 0
  %200 = select i1 %199, i64 %198, i64 0
  %201 = call i64 @openat(i64 -100, i64 %200, i64 0)
  %202 = icmp slt i64 %201, 0
  br i1 %202, label %203, label %205

203:                                              ; preds = %192
  %204 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_312632585, i64 0, i64 64, i64 1)
  store i64 1, ptr %128, align 4
  br label %259

205:                                              ; preds = %192
  %206 = call i64 @lseek(i64 %201, i64 0, i64 2)
  store i64 %206, ptr %189, align 4
  %207 = call i64 @lseek(i64 %201, i64 0, i64 0)
  %208 = load i64, ptr %189, align 4
  %209 = icmp sle i64 %208, 0
  br i1 %209, label %210, label %213

210:                                              ; preds = %205
  %211 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3526181431, i64 0, i64 46, i64 1)
  %212 = call i64 @close(i64 %201)
  store i64 1, ptr %128, align 4
  br label %258

213:                                              ; preds = %205
  %214 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2298756870, i64 0, i64 21, i64 1)
  %215 = load i64, ptr %189, align 4
  %216 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %215)
  %217 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %216, 0
  %218 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %216, 1
  %219 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %216, 2
  %220 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %216, 3, 0
  %221 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %216, 4, 0
  %222 = call i32 @Console.write(ptr %217, ptr %218, i64 %219, i64 %220, i64 %221)
  %223 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3193265482, i64 0, i64 6, i64 1)
  %224 = call ptr @malloc(i64 9)
  store i8 0, ptr %224, align 1
  %225 = load i64, ptr %189, align 4
  %226 = load i8, ptr %224, align 1
  %227 = getelementptr i8, ptr %224, i32 1
  %228 = load i64, ptr %227, align 4
  %229 = icmp ne i8 %226, 0
  %230 = select i1 %229, i64 %228, i64 0
  %231 = call i64 @mmap(i64 %230, i64 %225, i64 1, i64 2, i64 %201, i64 0)
  %232 = call ptr @malloc(i64 9)
  %233 = icmp ne i64 %231, 0
  %234 = zext i1 %233 to i8
  store i8 %234, ptr %232, align 1
  %235 = getelementptr i8, ptr %232, i32 1
  store i64 %231, ptr %235, align 4
  %236 = getelementptr i8, ptr %232, i32 1
  %237 = load i64, ptr %236, align 4
  %238 = load i8, ptr %232, align 1
  %239 = icmp eq i8 %238, 0
  br i1 %239, label %240, label %243

240:                                              ; preds = %213
  %241 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1695810785, i64 0, i64 28, i64 1)
  %242 = call i64 @close(i64 %201)
  store i64 1, ptr %128, align 4
  br label %257

243:                                              ; preds = %213
  %244 = call i64 @close(i64 %201)
  %245 = icmp eq i64 %237, -1
  br i1 %245, label %246, label %248

246:                                              ; preds = %243
  %247 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_4272354865, i64 0, i64 42, i64 1)
  store i64 1, ptr %128, align 4
  br label %256

248:                                              ; preds = %243
  store i64 %237, ptr %188, align 4
  %249 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1331060057, i64 0, i64 47, i64 1)
  %250 = load i64, ptr %188, align 4
  %251 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %252 = call i64 @dlsym(i64 %251, i64 ptrtoint (ptr @str_148083914 to i64))
  %253 = inttoptr i64 %252 to ptr
  %254 = call i32 %253(i64 %174, i64 %250)
  store i1 true, ptr %165, align 1
  %255 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1990372175, i64 0, i64 22, i64 1)
  br label %256

256:                                              ; preds = %246, %248
  br label %257

257:                                              ; preds = %240, %256
  br label %258

258:                                              ; preds = %210, %257
  br label %259

259:                                              ; preds = %203, %258
  br label %260

260:                                              ; preds = %259, %163
  %261 = load i64, ptr %128, align 4
  %262 = icmp eq i64 %261, 0
  br i1 %262, label %263, label %270

263:                                              ; preds = %260
  %264 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1541936065, i64 0, i64 41, i64 1)
  %265 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %266 = call i64 @dlsym(i64 %265, i64 ptrtoint (ptr @str_1421638346 to i64))
  %267 = inttoptr i64 %266 to ptr
  %268 = call i64 %267(i64 %173, i64 %174)
  %269 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_890384660, i64 0, i64 26, i64 1)
  br label %270

270:                                              ; preds = %263, %260
  %271 = alloca i8, i64 16, align 1
  %272 = alloca i64, i64 1, align 8
  store i64 0, ptr %272, align 4
  br label %273

273:                                              ; preds = %276, %270
  %274 = load i64, ptr %272, align 4
  %275 = icmp slt i64 %274, 16
  br i1 %275, label %276, label %281

276:                                              ; preds = %273
  %277 = load i64, ptr %272, align 4
  %278 = getelementptr inbounds nuw i8, ptr %271, i64 %277
  store i8 0, ptr %278, align 1
  %279 = load i64, ptr %272, align 4
  %280 = add i64 %279, 1
  store i64 %280, ptr %272, align 4
  br label %273

281:                                              ; preds = %273
  %282 = ptrtoint ptr %271 to i64
  %283 = load i64, ptr %128, align 4
  %284 = icmp eq i64 %283, 0
  br i1 %284, label %285, label %329

285:                                              ; preds = %281
  %286 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2313858714, i64 0, i64 34, i64 1)
  %287 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %288 = call i64 @dlsym(i64 %287, i64 ptrtoint (ptr @str_3471125507 to i64))
  %289 = inttoptr i64 %288 to ptr
  %290 = call i64 %289(i64 ptrtoint (ptr @str_1671089470 to i64))
  %291 = call ptr @malloc(i64 9)
  %292 = icmp ne i64 %290, 0
  %293 = zext i1 %292 to i8
  store i8 %293, ptr %291, align 1
  %294 = getelementptr i8, ptr %291, i32 1
  store i64 %290, ptr %294, align 4
  %295 = getelementptr i8, ptr %291, i32 1
  %296 = load i64, ptr %295, align 4
  %297 = load i8, ptr %291, align 1
  %298 = icmp eq i8 %297, 0
  br i1 %298, label %299, label %301

299:                                              ; preds = %285
  %300 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2171443071, i64 0, i64 48, i64 1)
  store i64 1, ptr %128, align 4
  br label %328

301:                                              ; preds = %285
  %302 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %303 = call i64 @dlsym(i64 %302, i64 ptrtoint (ptr @str_985705436 to i64))
  %304 = inttoptr i64 %303 to ptr
  %305 = call i64 %304(i64 %296, i64 %282)
  %306 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %307 = call i64 @dlsym(i64 %306, i64 ptrtoint (ptr @str_2233140893 to i64))
  %308 = inttoptr i64 %307 to ptr
  %309 = call i64 %308(i64 %296)
  %310 = icmp ne i64 %305, 0
  br i1 %310, label %311, label %325

311:                                              ; preds = %301
  %312 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %305)
  %313 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %312, 3, 0
  %314 = add i64 %313, 35
  %315 = getelementptr i8, ptr null, i64 %314
  %316 = ptrtoint ptr %315 to i64
  %317 = call ptr @malloc(i64 %316)
  %318 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %312, 1
  %319 = ptrtoint ptr %318 to i64
  %320 = ptrtoint ptr %317 to i64
  %321 = call i64 @memcpy(i64 %320, i64 ptrtoint (ptr @str_1993281327 to i64), i64 35)
  %322 = add i64 %320, 35
  %323 = call i64 @memcpy(i64 %322, i64 %319, i64 %313)
  %324 = call i32 @Console.writeln(ptr %317, ptr %317, i64 0, i64 %314, i64 1)
  store i64 1, ptr %128, align 4
  br label %327

325:                                              ; preds = %301
  %326 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_4241225077, i64 0, i64 23, i64 1)
  br label %327

327:                                              ; preds = %311, %325
  br label %328

328:                                              ; preds = %299, %327
  br label %329

329:                                              ; preds = %328, %281
  %330 = load i64, ptr %128, align 4
  %331 = icmp eq i64 %330, 0
  br i1 %331, label %332, label %339

332:                                              ; preds = %329
  %333 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_5669133, i64 0, i64 53, i64 1)
  %334 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %335 = call i64 @dlsym(i64 %334, i64 ptrtoint (ptr @str_2036594552 to i64))
  %336 = inttoptr i64 %335 to ptr
  %337 = call i32 %336(i64 %175, i64 %173, i64 %282, i64 1)
  store i1 true, ptr %166, align 1
  %338 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2645884249, i64 0, i64 37, i64 1)
  br label %339

339:                                              ; preds = %332, %329
  %340 = load i64, ptr %128, align 4
  %341 = icmp eq i64 %340, 0
  br i1 %341, label %342, label %370

342:                                              ; preds = %339
  %343 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_4137818069, i64 0, i64 45, i64 1)
  %344 = alloca i8, i64 32, align 1
  %345 = ptrtoint ptr %344 to i64
  %346 = add i64 %345, 16
  %347 = inttoptr i64 %345 to ptr
  store i64 %346, ptr %347, align 4
  %348 = add i64 %345, 8
  %349 = inttoptr i64 %348 to ptr
  store i64 8, ptr %349, align 4
  %350 = alloca i64, i64 1, align 8
  store i64 0, ptr %350, align 4
  br label %351

351:                                              ; preds = %354, %342
  %352 = load i64, ptr %350, align 4
  %353 = icmp slt i64 %352, 8
  br i1 %353, label %354, label %363

354:                                              ; preds = %351
  %355 = load i64, ptr %350, align 4
  %356 = add i64 %355, 16
  %357 = load i64, ptr %350, align 4
  %358 = getelementptr inbounds nuw i8, ptr @str_174970041, i64 %357
  %359 = load i8, ptr %358, align 1
  %360 = getelementptr inbounds nuw i8, ptr %344, i64 %356
  store i8 %359, ptr %360, align 1
  %361 = load i64, ptr %350, align 4
  %362 = add i64 %361, 1
  store i64 %362, ptr %350, align 4
  br label %351

363:                                              ; preds = %351
  %364 = getelementptr inbounds nuw i8, ptr %344, i32 24
  store i8 0, ptr %364, align 1
  %365 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %366 = call i64 @dlsym(i64 %365, i64 ptrtoint (ptr @str_3579619303 to i64))
  %367 = inttoptr i64 %366 to ptr
  %368 = call i32 %367(i64 %176, i64 %175, i64 %345)
  store i1 true, ptr %167, align 1
  %369 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3014418687, i64 0, i64 27, i64 1)
  br label %370

370:                                              ; preds = %363, %339
  %371 = alloca i64, i64 1, align 8
  store i64 0, ptr %371, align 4
  %372 = load i64, ptr %128, align 4
  %373 = icmp eq i64 %372, 0
  br i1 %373, label %374, label %453

374:                                              ; preds = %370
  %375 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_521063137, i64 0, i64 56, i64 1)
  %376 = call ptr @malloc(i64 9)
  store i8 1, ptr %376, align 1
  %377 = getelementptr i8, ptr %376, i32 1
  store i64 ptrtoint (ptr @str_727666373 to i64), ptr %377, align 4
  %378 = load i8, ptr %376, align 1
  %379 = getelementptr i8, ptr %376, i32 1
  %380 = load i64, ptr %379, align 4
  %381 = icmp ne i8 %378, 0
  %382 = select i1 %381, i64 %380, i64 0
  %383 = call i64 @openat(i64 -100, i64 %382, i64 0)
  %384 = icmp slt i64 %383, 0
  br i1 %384, label %385, label %387

385:                                              ; preds = %374
  %386 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1032785844, i64 0, i64 41, i64 1)
  store i64 1, ptr %128, align 4
  br label %452

387:                                              ; preds = %374
  %388 = call i64 @lseek(i64 %383, i64 0, i64 2)
  %389 = call i64 @lseek(i64 %383, i64 0, i64 0)
  %390 = icmp sle i64 %388, 0
  br i1 %390, label %391, label %394

391:                                              ; preds = %387
  %392 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3562081859, i64 0, i64 51, i64 1)
  %393 = call i64 @close(i64 %383)
  store i64 1, ptr %128, align 4
  br label %451

394:                                              ; preds = %387
  %395 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2404049826, i64 0, i64 26, i64 1)
  %396 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %388)
  %397 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %396, 0
  %398 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %396, 1
  %399 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %396, 2
  %400 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %396, 3, 0
  %401 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %396, 4, 0
  %402 = call i32 @Console.write(ptr %397, ptr %398, i64 %399, i64 %400, i64 %401)
  %403 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3193265482, i64 0, i64 6, i64 1)
  %404 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %405 = call i64 @dlsym(i64 %404, i64 ptrtoint (ptr @str_901603428 to i64))
  %406 = inttoptr i64 %405 to ptr
  %407 = call i64 %406(i64 %176, i64 1)
  %408 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %409 = call i64 @dlsym(i64 %408, i64 ptrtoint (ptr @str_4268981797 to i64))
  %410 = inttoptr i64 %409 to ptr
  %411 = call i32 %410(i64 %178, i64 %173, i64 %388, i64 16777216, i64 %407)
  store i1 true, ptr %169, align 1
  %412 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %413 = call i64 @dlsym(i64 %412, i64 ptrtoint (ptr @str_561747758 to i64))
  %414 = inttoptr i64 %413 to ptr
  %415 = call i64 %414(i64 %178)
  %416 = icmp eq i64 %415, 0
  br i1 %416, label %417, label %420

417:                                              ; preds = %394
  %418 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2133101870, i64 0, i64 32, i64 1)
  %419 = call i64 @close(i64 %383)
  store i64 1, ptr %128, align 4
  br label %450

420:                                              ; preds = %394
  %421 = call ptr @malloc(i64 9)
  store i8 1, ptr %421, align 1
  %422 = getelementptr i8, ptr %421, i32 1
  store i64 %415, ptr %422, align 4
  %423 = load i8, ptr %421, align 1
  %424 = getelementptr i8, ptr %421, i32 1
  %425 = load i64, ptr %424, align 4
  %426 = icmp ne i8 %423, 0
  %427 = select i1 %426, i64 %425, i64 0
  %428 = call i64 @read(i64 %383, i64 %427, i64 %388)
  %429 = call i64 @close(i64 %383)
  %430 = icmp ne i64 %428, %388
  br i1 %430, label %431, label %433

431:                                              ; preds = %420
  %432 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2688837346, i64 0, i64 37, i64 1)
  store i64 1, ptr %128, align 4
  br label %449

433:                                              ; preds = %420
  %434 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %435 = call i64 @dlsym(i64 %434, i64 ptrtoint (ptr @str_2691639821 to i64))
  %436 = inttoptr i64 %435 to ptr
  %437 = call i32 %436(i64 %178, i64 0, i64 %388, i64 0)
  %438 = sdiv i64 %388, 4
  store i64 %438, ptr %371, align 4
  %439 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_943300581, i64 0, i64 15, i64 1)
  %440 = load i64, ptr %371, align 4
  %441 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %440)
  %442 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %441, 0
  %443 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %441, 1
  %444 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %441, 2
  %445 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %441, 3, 0
  %446 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %441, 4, 0
  %447 = call i32 @Console.write(ptr %442, ptr %443, i64 %444, i64 %445, i64 %446)
  %448 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2853519816, i64 0, i64 18, i64 1)
  br label %449

449:                                              ; preds = %431, %433
  br label %450

450:                                              ; preds = %417, %449
  br label %451

451:                                              ; preds = %391, %450
  br label %452

452:                                              ; preds = %385, %451
  br label %453

453:                                              ; preds = %452, %370
  %454 = load i64, ptr %128, align 4
  %455 = icmp eq i64 %454, 0
  br i1 %455, label %456, label %482

456:                                              ; preds = %453
  %457 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %458 = call i64 @dlsym(i64 %457, i64 ptrtoint (ptr @str_901603428 to i64))
  %459 = inttoptr i64 %458 to ptr
  %460 = call i64 %459(i64 %176, i64 3)
  %461 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %462 = call i64 @dlsym(i64 %461, i64 ptrtoint (ptr @str_901603428 to i64))
  %463 = inttoptr i64 %462 to ptr
  %464 = call i64 %463(i64 %176, i64 4)
  %465 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %466 = call i64 @dlsym(i64 %465, i64 ptrtoint (ptr @str_901603428 to i64))
  %467 = inttoptr i64 %466 to ptr
  %468 = call i64 %467(i64 %176, i64 5)
  %469 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %470 = call i64 @dlsym(i64 %469, i64 ptrtoint (ptr @str_4268981797 to i64))
  %471 = inttoptr i64 %470 to ptr
  %472 = call i32 %471(i64 %179, i64 %173, i64 256, i64 33554432, i64 %460)
  store i1 true, ptr %170, align 1
  %473 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %474 = call i64 @dlsym(i64 %473, i64 ptrtoint (ptr @str_4268981797 to i64))
  %475 = inttoptr i64 %474 to ptr
  %476 = call i32 %475(i64 %180, i64 %173, i64 256, i64 33554432, i64 %464)
  store i1 true, ptr %171, align 1
  %477 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %478 = call i64 @dlsym(i64 %477, i64 ptrtoint (ptr @str_4268981797 to i64))
  %479 = inttoptr i64 %478 to ptr
  %480 = call i32 %479(i64 %181, i64 %173, i64 256, i64 33554432, i64 %468)
  store i1 true, ptr %172, align 1
  %481 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3554770186, i64 0, i64 31, i64 1)
  br label %482

482:                                              ; preds = %456, %453
  %483 = load i64, ptr %128, align 4
  %484 = icmp eq i64 %483, 0
  br i1 %484, label %485, label %531

485:                                              ; preds = %482
  %486 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2485913001, i64 0, i64 29, i64 1)
  %487 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %488 = call i64 @dlsym(i64 %487, i64 ptrtoint (ptr @str_561747758 to i64))
  %489 = inttoptr i64 %488 to ptr
  %490 = call i64 %489(i64 %179)
  %491 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %492 = call i64 @dlsym(i64 %491, i64 ptrtoint (ptr @str_561747758 to i64))
  %493 = inttoptr i64 %492 to ptr
  %494 = call i64 %493(i64 %180)
  %495 = icmp eq i64 %490, 0
  %496 = icmp eq i64 %494, 0
  %497 = or i1 %495, %496
  br i1 %497, label %498, label %500

498:                                              ; preds = %485
  %499 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2866216931, i64 0, i64 26, i64 1)
  store i64 1, ptr %128, align 4
  br label %530

500:                                              ; preds = %485
  %501 = alloca i64, i64 1, align 8
  store i64 0, ptr %501, align 4
  br label %502

502:                                              ; preds = %505, %500
  %503 = load i64, ptr %501, align 4
  %504 = icmp slt i64 %503, 64
  br i1 %504, label %505, label %520

505:                                              ; preds = %502
  %506 = load i64, ptr %501, align 4
  %507 = load i64, ptr %501, align 4
  %508 = getelementptr inbounds nuw i64, ptr %16, i64 %507
  %509 = load i64, ptr %508, align 4
  %510 = inttoptr i64 %490 to ptr
  %511 = getelementptr inbounds nuw i64, ptr %510, i64 %506
  store i64 %509, ptr %511, align 4
  %512 = load i64, ptr %501, align 4
  %513 = load i64, ptr %501, align 4
  %514 = getelementptr inbounds nuw i64, ptr %17, i64 %513
  %515 = load i64, ptr %514, align 4
  %516 = inttoptr i64 %494 to ptr
  %517 = getelementptr inbounds nuw i64, ptr %516, i64 %512
  store i64 %515, ptr %517, align 4
  %518 = load i64, ptr %501, align 4
  %519 = add i64 %518, 1
  store i64 %519, ptr %501, align 4
  br label %502

520:                                              ; preds = %502
  %521 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %522 = call i64 @dlsym(i64 %521, i64 ptrtoint (ptr @str_2691639821 to i64))
  %523 = inttoptr i64 %522 to ptr
  %524 = call i32 %523(i64 %179, i64 0, i64 256, i64 0)
  %525 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %526 = call i64 @dlsym(i64 %525, i64 ptrtoint (ptr @str_2691639821 to i64))
  %527 = inttoptr i64 %526 to ptr
  %528 = call i32 %527(i64 %180, i64 0, i64 256, i64 0)
  %529 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_25473802, i64 0, i64 26, i64 1)
  br label %530

530:                                              ; preds = %498, %520
  br label %531

531:                                              ; preds = %530, %482
  %532 = load i64, ptr %128, align 4
  %533 = icmp eq i64 %532, 0
  br i1 %533, label %534, label %602

534:                                              ; preds = %531
  %535 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_4025848328, i64 0, i64 39, i64 1)
  %536 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %537 = call i64 @dlsym(i64 %536, i64 ptrtoint (ptr @str_3658896503 to i64))
  %538 = inttoptr i64 %537 to ptr
  %539 = call i32 %538(i64 %177, i64 %176)
  store i1 true, ptr %168, align 1
  %540 = alloca i64, i64 1, align 8
  store i64 0, ptr %540, align 4
  %541 = ptrtoint ptr %540 to i64
  %542 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %543 = call i64 @dlsym(i64 %542, i64 ptrtoint (ptr @str_3281630182 to i64))
  %544 = inttoptr i64 %543 to ptr
  %545 = call i32 %544(i64 %177, i64 0, i64 %541, i64 8)
  %546 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %547 = call i64 @dlsym(i64 %546, i64 ptrtoint (ptr @str_1149945587 to i64))
  %548 = inttoptr i64 %547 to ptr
  %549 = call i32 %548(i64 %177, i64 1, i64 %178)
  %550 = alloca i64, i64 1, align 8
  %551 = load i64, ptr %371, align 4
  store i64 %551, ptr %550, align 4
  %552 = ptrtoint ptr %550 to i64
  %553 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %554 = call i64 @dlsym(i64 %553, i64 ptrtoint (ptr @str_3281630182 to i64))
  %555 = inttoptr i64 %554 to ptr
  %556 = call i32 %555(i64 %177, i64 2, i64 %552, i64 4)
  %557 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %558 = call i64 @dlsym(i64 %557, i64 ptrtoint (ptr @str_1149945587 to i64))
  %559 = inttoptr i64 %558 to ptr
  %560 = call i32 %559(i64 %177, i64 3, i64 %179)
  %561 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %562 = call i64 @dlsym(i64 %561, i64 ptrtoint (ptr @str_1149945587 to i64))
  %563 = inttoptr i64 %562 to ptr
  %564 = call i32 %563(i64 %177, i64 4, i64 %180)
  %565 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %566 = call i64 @dlsym(i64 %565, i64 ptrtoint (ptr @str_1149945587 to i64))
  %567 = inttoptr i64 %566 to ptr
  %568 = call i32 %567(i64 %177, i64 5, i64 %181)
  %569 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2819387185, i64 0, i64 29, i64 1)
  %570 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %571 = call i64 @dlsym(i64 %570, i64 ptrtoint (ptr @str_1961933879 to i64))
  %572 = inttoptr i64 %571 to ptr
  %573 = call i32 %572(i64 %177)
  %574 = alloca i64, i64 1, align 8
  store i64 30000, ptr %574, align 4
  %575 = ptrtoint ptr %574 to i64
  %576 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %577 = call i64 @dlsym(i64 %576, i64 ptrtoint (ptr @str_174108613 to i64))
  %578 = inttoptr i64 %577 to ptr
  %579 = call i64 %578(i64 %177, i64 %575)
  %580 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %579)
  %581 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %580, 3, 0
  %582 = add i64 %581, 32
  %583 = getelementptr i8, ptr null, i64 %582
  %584 = ptrtoint ptr %583 to i64
  %585 = call ptr @malloc(i64 %584)
  %586 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %580, 1
  %587 = ptrtoint ptr %586 to i64
  %588 = ptrtoint ptr %585 to i64
  %589 = call i64 @memcpy(i64 %588, i64 ptrtoint (ptr @str_848811278 to i64), i64 32)
  %590 = add i64 %588, 32
  %591 = call i64 @memcpy(i64 %590, i64 %587, i64 %581)
  %592 = add i64 %582, 2
  %593 = getelementptr i8, ptr null, i64 %592
  %594 = ptrtoint ptr %593 to i64
  %595 = call ptr @malloc(i64 %594)
  %596 = ptrtoint ptr %585 to i64
  %597 = ptrtoint ptr %595 to i64
  %598 = call i64 @memcpy(i64 %597, i64 %596, i64 %582)
  %599 = add i64 %597, %582
  %600 = call i64 @memcpy(i64 %599, i64 ptrtoint (ptr @str_30898590 to i64), i64 2)
  %601 = call i32 @Console.writeln(ptr %595, ptr %595, i64 0, i64 %592, i64 1)
  br label %602

602:                                              ; preds = %534, %531
  %603 = load i64, ptr %128, align 4
  %604 = icmp eq i64 %603, 0
  br i1 %604, label %605, label %634

605:                                              ; preds = %602
  %606 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %607 = call i64 @dlsym(i64 %606, i64 ptrtoint (ptr @str_2691639821 to i64))
  %608 = inttoptr i64 %607 to ptr
  %609 = call i32 %608(i64 %181, i64 1, i64 256, i64 0)
  %610 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_720993828, i64 0, i64 30, i64 1)
  %611 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %612 = call i64 @dlsym(i64 %611, i64 ptrtoint (ptr @str_561747758 to i64))
  %613 = inttoptr i64 %612 to ptr
  %614 = call i64 %613(i64 %181)
  %615 = icmp eq i64 %614, 0
  br i1 %615, label %616, label %618

616:                                              ; preds = %605
  %617 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_3455825181, i64 0, i64 27, i64 1)
  store i64 1, ptr %128, align 4
  br label %633

618:                                              ; preds = %605
  %619 = alloca i64, i64 1, align 8
  store i64 0, ptr %619, align 4
  br label %620

620:                                              ; preds = %623, %618
  %621 = load i64, ptr %619, align 4
  %622 = icmp slt i64 %621, 64
  br i1 %622, label %623, label %632

623:                                              ; preds = %620
  %624 = load i64, ptr %619, align 4
  %625 = load i64, ptr %619, align 4
  %626 = inttoptr i64 %614 to ptr
  %627 = getelementptr inbounds nuw i64, ptr %626, i64 %625
  %628 = load i64, ptr %627, align 4
  %629 = getelementptr inbounds nuw i64, ptr %18, i64 %624
  store i64 %628, ptr %629, align 4
  %630 = load i64, ptr %619, align 4
  %631 = add i64 %630, 1
  store i64 %631, ptr %619, align 4
  br label %620

632:                                              ; preds = %620
  br label %633

633:                                              ; preds = %616, %632
  br label %634

634:                                              ; preds = %633, %602
  %635 = load i1, ptr %168, align 1
  br i1 %635, label %636, label %641

636:                                              ; preds = %634
  %637 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %638 = call i64 @dlsym(i64 %637, i64 ptrtoint (ptr @str_498240013 to i64))
  %639 = inttoptr i64 %638 to ptr
  %640 = call i32 %639(i64 %177)
  br label %641

641:                                              ; preds = %636, %634
  %642 = load i1, ptr %172, align 1
  br i1 %642, label %643, label %648

643:                                              ; preds = %641
  %644 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %645 = call i64 @dlsym(i64 %644, i64 ptrtoint (ptr @str_1256533708 to i64))
  %646 = inttoptr i64 %645 to ptr
  %647 = call i32 %646(i64 %181)
  br label %648

648:                                              ; preds = %643, %641
  %649 = load i1, ptr %171, align 1
  br i1 %649, label %650, label %655

650:                                              ; preds = %648
  %651 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %652 = call i64 @dlsym(i64 %651, i64 ptrtoint (ptr @str_1256533708 to i64))
  %653 = inttoptr i64 %652 to ptr
  %654 = call i32 %653(i64 %180)
  br label %655

655:                                              ; preds = %650, %648
  %656 = load i1, ptr %170, align 1
  br i1 %656, label %657, label %662

657:                                              ; preds = %655
  %658 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %659 = call i64 @dlsym(i64 %658, i64 ptrtoint (ptr @str_1256533708 to i64))
  %660 = inttoptr i64 %659 to ptr
  %661 = call i32 %660(i64 %179)
  br label %662

662:                                              ; preds = %657, %655
  %663 = load i1, ptr %169, align 1
  br i1 %663, label %664, label %669

664:                                              ; preds = %662
  %665 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %666 = call i64 @dlsym(i64 %665, i64 ptrtoint (ptr @str_1256533708 to i64))
  %667 = inttoptr i64 %666 to ptr
  %668 = call i32 %667(i64 %178)
  br label %669

669:                                              ; preds = %664, %662
  %670 = load i1, ptr %167, align 1
  br i1 %670, label %671, label %676

671:                                              ; preds = %669
  %672 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %673 = call i64 @dlsym(i64 %672, i64 ptrtoint (ptr @str_2483709138 to i64))
  %674 = inttoptr i64 %673 to ptr
  %675 = call i32 %674(i64 %176)
  br label %676

676:                                              ; preds = %671, %669
  %677 = load i1, ptr %166, align 1
  br i1 %677, label %678, label %683

678:                                              ; preds = %676
  %679 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %680 = call i64 @dlsym(i64 %679, i64 ptrtoint (ptr @str_3884416987 to i64))
  %681 = inttoptr i64 %680 to ptr
  %682 = call i32 %681(i64 %175)
  br label %683

683:                                              ; preds = %678, %676
  %684 = load i1, ptr %164, align 1
  br i1 %684, label %685, label %690

685:                                              ; preds = %683
  %686 = call i64 @dlopen(i64 ptrtoint (ptr @str_2625141364 to i64), i64 1)
  %687 = call i64 @dlsym(i64 %686, i64 ptrtoint (ptr @str_2487471693 to i64))
  %688 = inttoptr i64 %687 to ptr
  %689 = call i32 %688(i64 %173)
  br label %690

690:                                              ; preds = %685, %683
  %691 = load i64, ptr %188, align 4
  %692 = icmp ne i64 %691, 0
  br i1 %692, label %693, label %704

693:                                              ; preds = %690
  %694 = load i64, ptr %188, align 4
  %695 = call ptr @malloc(i64 9)
  store i8 1, ptr %695, align 1
  %696 = getelementptr i8, ptr %695, i32 1
  store i64 %694, ptr %696, align 4
  %697 = load i64, ptr %189, align 4
  %698 = load i8, ptr %695, align 1
  %699 = getelementptr i8, ptr %695, i32 1
  %700 = load i64, ptr %699, align 4
  %701 = icmp ne i8 %698, 0
  %702 = select i1 %701, i64 %700, i64 0
  %703 = call i64 @munmap(i64 %702, i64 %697)
  br label %704

704:                                              ; preds = %693, %690
  %705 = load i64, ptr %128, align 4
  %706 = icmp eq i64 %705, 0
  br i1 %706, label %707, label %709

707:                                              ; preds = %704
  %708 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_1329553900, i64 0, i64 21, i64 1)
  br label %709

709:                                              ; preds = %707, %704
  %710 = load i64, ptr %128, align 4
  %711 = icmp eq i64 %710, 0
  br i1 %711, label %712, label %746

712:                                              ; preds = %709
  %713 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %714 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_434183522, i64 0, i64 42, i64 1)
  %715 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2459907173, i64 0, i64 42, i64 1)
  %716 = alloca i64, i64 1, align 8
  store i64 0, ptr %716, align 4
  br label %717

717:                                              ; preds = %720, %712
  %718 = load i64, ptr %716, align 4
  %719 = icmp slt i64 %718, 64
  br i1 %719, label %720, label %743

720:                                              ; preds = %717
  %721 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2956494562, i64 0, i64 3, i64 1)
  %722 = load i64, ptr %716, align 4
  %723 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %722)
  %724 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %723, 0
  %725 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %723, 1
  %726 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %723, 2
  %727 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %723, 3, 0
  %728 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %723, 4, 0
  %729 = call i32 @Console.write(ptr %724, ptr %725, i64 %726, i64 %727, i64 %728)
  %730 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2653362157, i64 0, i64 4, i64 1)
  %731 = load i64, ptr %716, align 4
  %732 = getelementptr inbounds nuw i64, ptr %18, i64 %731
  %733 = load i64, ptr %732, align 4
  %734 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Format.int(i64 %733)
  %735 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %734, 0
  %736 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %734, 1
  %737 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %734, 2
  %738 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %734, 3, 0
  %739 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %734, 4, 0
  %740 = call i32 @Console.writeln(ptr %735, ptr %736, i64 %737, i64 %738, i64 %739)
  %741 = load i64, ptr %716, align 4
  %742 = add i64 %741, 1
  store i64 %742, ptr %716, align 4
  br label %717

743:                                              ; preds = %717
  %744 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_2166136261, i64 0, i64 0, i64 1)
  %745 = call i32 @Console.writeln(ptr inttoptr (i64 3735928559 to ptr), ptr @str_780913493, i64 0, i64 7, i64 1)
  br label %746

746:                                              ; preds = %743, %709
  %747 = load i64, ptr %128, align 4
  ret i64 %747
}

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
