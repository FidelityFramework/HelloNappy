; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"
target triple = "aie2p"

@in1_0_cons_buff_1 = external global [16 x i32]
@in1_0_cons_buff_0 = external global [16 x i32]
@in2_0_cons_buff_1 = external global [16 x i32]
@in2_0_cons_buff_0 = external global [16 x i32]
@out_0_buff_1 = external global [16 x i32]
@out_0_buff_0 = external global [16 x i32]
@in1_1_cons_buff_1 = external global [16 x i32]
@in1_1_cons_buff_0 = external global [16 x i32]
@in2_1_cons_buff_1 = external global [16 x i32]
@in2_1_cons_buff_0 = external global [16 x i32]
@out_1_buff_1 = external global [16 x i32]
@out_1_buff_0 = external global [16 x i32]
@in1_2_cons_buff_1 = external global [16 x i32]
@in1_2_cons_buff_0 = external global [16 x i32]
@in2_2_cons_buff_1 = external global [16 x i32]
@in2_2_cons_buff_0 = external global [16 x i32]
@out_2_buff_1 = external global [16 x i32]
@out_2_buff_0 = external global [16 x i32]
@in1_3_cons_buff_1 = external global [16 x i32]
@in1_3_cons_buff_0 = external global [16 x i32]
@in2_3_cons_buff_1 = external global [16 x i32]
@in2_3_cons_buff_0 = external global [16 x i32]
@out_3_buff_1 = external global [16 x i32]
@out_3_buff_0 = external global [16 x i32]

declare void @debug_i32(i32)

; Unknown intrinsic
declare void @llvm.aie2p.event(i32)

; Unknown intrinsic
declare void @llvm.aie2p.put.ms(i32, i32)

; Unknown intrinsic
declare { i32, i32 } @llvm.aie2p.get.ss()

; Unknown intrinsic
declare void @llvm.aie2p.mcd.write.vec(<16 x i32>, i32)

; Unknown intrinsic
declare <16 x i32> @llvm.aie2p.scd.read.vec(i32)

; Unknown intrinsic
declare void @llvm.aie2p.acquire(i32, i32)

; Unknown intrinsic
declare void @llvm.aie2p.release(i32, i32)

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
