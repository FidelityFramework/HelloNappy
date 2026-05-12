module @main {
  aie.device(npu2) {
  %shim_0 = aie.tile(0, 0)
  %shim_1 = aie.tile(1, 0)
  %shim_2 = aie.tile(2, 0)
  %shim_3 = aie.tile(3, 0)

  %tile_0 = aie.tile(0, 2)
  %tile_1 = aie.tile(1, 2)
  %tile_2 = aie.tile(2, 2)
  %tile_3 = aie.tile(3, 2)

  aie.objectfifo @in1_0(%shim_0, {%tile_0}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @in2_0(%shim_0, {%tile_0}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @out_0(%tile_0, {%shim_0}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>

  aie.objectfifo @in1_1(%shim_1, {%tile_1}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @in2_1(%shim_1, {%tile_1}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @out_1(%tile_1, {%shim_1}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>

  aie.objectfifo @in1_2(%shim_2, {%tile_2}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @in2_2(%shim_2, {%tile_2}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @out_2(%tile_2, {%shim_2}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>

  aie.objectfifo @in1_3(%shim_3, {%tile_3}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @in2_3(%shim_3, {%tile_3}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>
  aie.objectfifo @out_3(%tile_3, {%shim_3}, 2 : i32) : !aie.objectfifo<memref<16 x i32>>

  %core_0 = aie.core(%tile_0) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c_grain = arith.constant 16 : index
    %c_inf = arith.constant 4294967295 : index

    scf.for %iter = %c0 to %c_inf step %c1 {
      %sub_a = aie.objectfifo.acquire @in1_0(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_a = aie.objectfifo.subview.access %sub_a[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_b = aie.objectfifo.acquire @in2_0(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_b = aie.objectfifo.subview.access %sub_b[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_c = aie.objectfifo.acquire @out_0(Produce, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_c = aie.objectfifo.subview.access %sub_c[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      scf.for %i = %c0 to %c_grain step %c1 {
        %a = memref.load %buf_a[%i] : memref<16xi32>
        %b = memref.load %buf_b[%i] : memref<16xi32>
        %r = arith.muli %a, %b : i32
        memref.store %r, %buf_c[%i] : memref<16xi32>
      }

      aie.objectfifo.release @in1_0(Consume, 1)
      aie.objectfifo.release @in2_0(Consume, 1)
      aie.objectfifo.release @out_0(Produce, 1)
    }
    aie.end
  }

  %core_1 = aie.core(%tile_1) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c_grain = arith.constant 16 : index
    %c_inf = arith.constant 4294967295 : index

    scf.for %iter = %c0 to %c_inf step %c1 {
      %sub_a = aie.objectfifo.acquire @in1_1(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_a = aie.objectfifo.subview.access %sub_a[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_b = aie.objectfifo.acquire @in2_1(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_b = aie.objectfifo.subview.access %sub_b[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_c = aie.objectfifo.acquire @out_1(Produce, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_c = aie.objectfifo.subview.access %sub_c[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      scf.for %i = %c0 to %c_grain step %c1 {
        %a = memref.load %buf_a[%i] : memref<16xi32>
        %b = memref.load %buf_b[%i] : memref<16xi32>
        %r = arith.muli %a, %b : i32
        memref.store %r, %buf_c[%i] : memref<16xi32>
      }

      aie.objectfifo.release @in1_1(Consume, 1)
      aie.objectfifo.release @in2_1(Consume, 1)
      aie.objectfifo.release @out_1(Produce, 1)
    }
    aie.end
  }

  %core_2 = aie.core(%tile_2) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c_grain = arith.constant 16 : index
    %c_inf = arith.constant 4294967295 : index

    scf.for %iter = %c0 to %c_inf step %c1 {
      %sub_a = aie.objectfifo.acquire @in1_2(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_a = aie.objectfifo.subview.access %sub_a[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_b = aie.objectfifo.acquire @in2_2(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_b = aie.objectfifo.subview.access %sub_b[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_c = aie.objectfifo.acquire @out_2(Produce, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_c = aie.objectfifo.subview.access %sub_c[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      scf.for %i = %c0 to %c_grain step %c1 {
        %a = memref.load %buf_a[%i] : memref<16xi32>
        %b = memref.load %buf_b[%i] : memref<16xi32>
        %r = arith.muli %a, %b : i32
        memref.store %r, %buf_c[%i] : memref<16xi32>
      }

      aie.objectfifo.release @in1_2(Consume, 1)
      aie.objectfifo.release @in2_2(Consume, 1)
      aie.objectfifo.release @out_2(Produce, 1)
    }
    aie.end
  }

  %core_3 = aie.core(%tile_3) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c_grain = arith.constant 16 : index
    %c_inf = arith.constant 4294967295 : index

    scf.for %iter = %c0 to %c_inf step %c1 {
      %sub_a = aie.objectfifo.acquire @in1_3(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_a = aie.objectfifo.subview.access %sub_a[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_b = aie.objectfifo.acquire @in2_3(Consume, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_b = aie.objectfifo.subview.access %sub_b[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      %sub_c = aie.objectfifo.acquire @out_3(Produce, 1) : !aie.objectfifosubview<memref<16xi32>>
      %buf_c = aie.objectfifo.subview.access %sub_c[0] : !aie.objectfifosubview<memref<16xi32>> -> memref<16xi32>

      scf.for %i = %c0 to %c_grain step %c1 {
        %a = memref.load %buf_a[%i] : memref<16xi32>
        %b = memref.load %buf_b[%i] : memref<16xi32>
        %r = arith.muli %a, %b : i32
        memref.store %r, %buf_c[%i] : memref<16xi32>
      }

      aie.objectfifo.release @in1_3(Consume, 1)
      aie.objectfifo.release @in2_3(Consume, 1)
      aie.objectfifo.release @out_3(Produce, 1)
    }
    aie.end
  }

  aie.runtime_sequence(%A: memref<64xi32>, %B: memref<64xi32>, %C: memref<64xi32>) {
    %t0_a = aiex.dma_configure_task_for @in1_0 {
      aie.dma_bd(%A : memref<64xi32>, 0, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t0_a)

    %t0_b = aiex.dma_configure_task_for @in2_0 {
      aie.dma_bd(%B : memref<64xi32>, 0, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t0_b)

    %t1_a = aiex.dma_configure_task_for @in1_1 {
      aie.dma_bd(%A : memref<64xi32>, 16, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t1_a)

    %t1_b = aiex.dma_configure_task_for @in2_1 {
      aie.dma_bd(%B : memref<64xi32>, 16, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t1_b)

    %t2_a = aiex.dma_configure_task_for @in1_2 {
      aie.dma_bd(%A : memref<64xi32>, 32, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t2_a)

    %t2_b = aiex.dma_configure_task_for @in2_2 {
      aie.dma_bd(%B : memref<64xi32>, 32, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t2_b)

    %t3_a = aiex.dma_configure_task_for @in1_3 {
      aie.dma_bd(%A : memref<64xi32>, 48, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t3_a)

    %t3_b = aiex.dma_configure_task_for @in2_3 {
      aie.dma_bd(%B : memref<64xi32>, 48, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    }
    aiex.dma_start_task(%t3_b)

    %t0_c = aiex.dma_configure_task_for @out_0 {
      aie.dma_bd(%C : memref<64xi32>, 0, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    } {issue_token = true}
    aiex.dma_start_task(%t0_c)

    %t1_c = aiex.dma_configure_task_for @out_1 {
      aie.dma_bd(%C : memref<64xi32>, 16, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    } {issue_token = true}
    aiex.dma_start_task(%t1_c)

    %t2_c = aiex.dma_configure_task_for @out_2 {
      aie.dma_bd(%C : memref<64xi32>, 32, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    } {issue_token = true}
    aiex.dma_start_task(%t2_c)

    %t3_c = aiex.dma_configure_task_for @out_3 {
      aie.dma_bd(%C : memref<64xi32>, 48, 16,
        [<size = 1, stride = 0>, <size = 1, stride = 0>,
         <size = 1, stride = 0>, <size = 16, stride = 1>])
        {burst_length = 0 : i32}
      aie.end
    } {issue_token = true}
    aiex.dma_start_task(%t3_c)

    aiex.dma_await_task(%t0_c)
    aiex.dma_await_task(%t1_c)
    aiex.dma_await_task(%t2_c)
    aiex.dma_await_task(%t3_c)
    aiex.dma_free_task(%t0_a)
    aiex.dma_free_task(%t0_b)
    aiex.dma_free_task(%t1_a)
    aiex.dma_free_task(%t1_b)
    aiex.dma_free_task(%t2_a)
    aiex.dma_free_task(%t2_b)
    aiex.dma_free_task(%t3_a)
    aiex.dma_free_task(%t3_b)
  }
}

}