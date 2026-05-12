module {
  aie.device(npu2) {
    %shim_noc_tile_0_0 = aie.tile(0, 0) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>}
    %shim_noc_tile_1_0 = aie.tile(1, 0) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>}
    %shim_noc_tile_2_0 = aie.tile(2, 0) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>}
    %shim_noc_tile_3_0 = aie.tile(3, 0) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>}
    %tile_0_2 = aie.tile(0, 2) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>}
    %tile_1_2 = aie.tile(1, 2) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>}
    %tile_2_2 = aie.tile(2, 2) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>}
    %tile_3_2 = aie.tile(3, 2) {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>}
    %out_3_cons_prod_lock_0 = aie.lock(%shim_noc_tile_3_0, 4) {init = 0 : i32, sym_name = "out_3_cons_prod_lock_0"}
    %out_3_cons_cons_lock_0 = aie.lock(%shim_noc_tile_3_0, 5) {init = 0 : i32, sym_name = "out_3_cons_cons_lock_0"}
    %out_3_buff_0 = aie.buffer(%tile_3_2) {address = 1024 : i32, sym_name = "out_3_buff_0"} : memref<16xi32> 
    %out_3_buff_1 = aie.buffer(%tile_3_2) {address = 1088 : i32, sym_name = "out_3_buff_1"} : memref<16xi32> 
    %out_3_prod_lock_0 = aie.lock(%tile_3_2, 4) {init = 2 : i32, sym_name = "out_3_prod_lock_0"}
    %out_3_cons_lock_0 = aie.lock(%tile_3_2, 5) {init = 0 : i32, sym_name = "out_3_cons_lock_0"}
    %in2_3_cons_buff_0 = aie.buffer(%tile_3_2) {address = 1152 : i32, sym_name = "in2_3_cons_buff_0"} : memref<16xi32> 
    %in2_3_cons_buff_1 = aie.buffer(%tile_3_2) {address = 1216 : i32, sym_name = "in2_3_cons_buff_1"} : memref<16xi32> 
    %in2_3_cons_prod_lock_0 = aie.lock(%tile_3_2, 2) {init = 2 : i32, sym_name = "in2_3_cons_prod_lock_0"}
    %in2_3_cons_cons_lock_0 = aie.lock(%tile_3_2, 3) {init = 0 : i32, sym_name = "in2_3_cons_cons_lock_0"}
    %in2_3_prod_lock_0 = aie.lock(%shim_noc_tile_3_0, 2) {init = 0 : i32, sym_name = "in2_3_prod_lock_0"}
    %in2_3_cons_lock_0 = aie.lock(%shim_noc_tile_3_0, 3) {init = 0 : i32, sym_name = "in2_3_cons_lock_0"}
    %in1_3_cons_buff_0 = aie.buffer(%tile_3_2) {address = 1280 : i32, sym_name = "in1_3_cons_buff_0"} : memref<16xi32> 
    %in1_3_cons_buff_1 = aie.buffer(%tile_3_2) {address = 1344 : i32, sym_name = "in1_3_cons_buff_1"} : memref<16xi32> 
    %in1_3_cons_prod_lock_0 = aie.lock(%tile_3_2, 0) {init = 2 : i32, sym_name = "in1_3_cons_prod_lock_0"}
    %in1_3_cons_cons_lock_0 = aie.lock(%tile_3_2, 1) {init = 0 : i32, sym_name = "in1_3_cons_cons_lock_0"}
    %in1_3_prod_lock_0 = aie.lock(%shim_noc_tile_3_0, 0) {init = 0 : i32, sym_name = "in1_3_prod_lock_0"}
    %in1_3_cons_lock_0 = aie.lock(%shim_noc_tile_3_0, 1) {init = 0 : i32, sym_name = "in1_3_cons_lock_0"}
    %out_2_cons_prod_lock_0 = aie.lock(%shim_noc_tile_2_0, 4) {init = 0 : i32, sym_name = "out_2_cons_prod_lock_0"}
    %out_2_cons_cons_lock_0 = aie.lock(%shim_noc_tile_2_0, 5) {init = 0 : i32, sym_name = "out_2_cons_cons_lock_0"}
    %out_2_buff_0 = aie.buffer(%tile_2_2) {address = 1024 : i32, sym_name = "out_2_buff_0"} : memref<16xi32> 
    %out_2_buff_1 = aie.buffer(%tile_2_2) {address = 1088 : i32, sym_name = "out_2_buff_1"} : memref<16xi32> 
    %out_2_prod_lock_0 = aie.lock(%tile_2_2, 4) {init = 2 : i32, sym_name = "out_2_prod_lock_0"}
    %out_2_cons_lock_0 = aie.lock(%tile_2_2, 5) {init = 0 : i32, sym_name = "out_2_cons_lock_0"}
    %in2_2_cons_buff_0 = aie.buffer(%tile_2_2) {address = 1152 : i32, sym_name = "in2_2_cons_buff_0"} : memref<16xi32> 
    %in2_2_cons_buff_1 = aie.buffer(%tile_2_2) {address = 1216 : i32, sym_name = "in2_2_cons_buff_1"} : memref<16xi32> 
    %in2_2_cons_prod_lock_0 = aie.lock(%tile_2_2, 2) {init = 2 : i32, sym_name = "in2_2_cons_prod_lock_0"}
    %in2_2_cons_cons_lock_0 = aie.lock(%tile_2_2, 3) {init = 0 : i32, sym_name = "in2_2_cons_cons_lock_0"}
    %in2_2_prod_lock_0 = aie.lock(%shim_noc_tile_2_0, 2) {init = 0 : i32, sym_name = "in2_2_prod_lock_0"}
    %in2_2_cons_lock_0 = aie.lock(%shim_noc_tile_2_0, 3) {init = 0 : i32, sym_name = "in2_2_cons_lock_0"}
    %in1_2_cons_buff_0 = aie.buffer(%tile_2_2) {address = 1280 : i32, sym_name = "in1_2_cons_buff_0"} : memref<16xi32> 
    %in1_2_cons_buff_1 = aie.buffer(%tile_2_2) {address = 1344 : i32, sym_name = "in1_2_cons_buff_1"} : memref<16xi32> 
    %in1_2_cons_prod_lock_0 = aie.lock(%tile_2_2, 0) {init = 2 : i32, sym_name = "in1_2_cons_prod_lock_0"}
    %in1_2_cons_cons_lock_0 = aie.lock(%tile_2_2, 1) {init = 0 : i32, sym_name = "in1_2_cons_cons_lock_0"}
    %in1_2_prod_lock_0 = aie.lock(%shim_noc_tile_2_0, 0) {init = 0 : i32, sym_name = "in1_2_prod_lock_0"}
    %in1_2_cons_lock_0 = aie.lock(%shim_noc_tile_2_0, 1) {init = 0 : i32, sym_name = "in1_2_cons_lock_0"}
    %out_1_cons_prod_lock_0 = aie.lock(%shim_noc_tile_1_0, 4) {init = 0 : i32, sym_name = "out_1_cons_prod_lock_0"}
    %out_1_cons_cons_lock_0 = aie.lock(%shim_noc_tile_1_0, 5) {init = 0 : i32, sym_name = "out_1_cons_cons_lock_0"}
    %out_1_buff_0 = aie.buffer(%tile_1_2) {address = 1024 : i32, sym_name = "out_1_buff_0"} : memref<16xi32> 
    %out_1_buff_1 = aie.buffer(%tile_1_2) {address = 1088 : i32, sym_name = "out_1_buff_1"} : memref<16xi32> 
    %out_1_prod_lock_0 = aie.lock(%tile_1_2, 4) {init = 2 : i32, sym_name = "out_1_prod_lock_0"}
    %out_1_cons_lock_0 = aie.lock(%tile_1_2, 5) {init = 0 : i32, sym_name = "out_1_cons_lock_0"}
    %in2_1_cons_buff_0 = aie.buffer(%tile_1_2) {address = 1152 : i32, sym_name = "in2_1_cons_buff_0"} : memref<16xi32> 
    %in2_1_cons_buff_1 = aie.buffer(%tile_1_2) {address = 1216 : i32, sym_name = "in2_1_cons_buff_1"} : memref<16xi32> 
    %in2_1_cons_prod_lock_0 = aie.lock(%tile_1_2, 2) {init = 2 : i32, sym_name = "in2_1_cons_prod_lock_0"}
    %in2_1_cons_cons_lock_0 = aie.lock(%tile_1_2, 3) {init = 0 : i32, sym_name = "in2_1_cons_cons_lock_0"}
    %in2_1_prod_lock_0 = aie.lock(%shim_noc_tile_1_0, 2) {init = 0 : i32, sym_name = "in2_1_prod_lock_0"}
    %in2_1_cons_lock_0 = aie.lock(%shim_noc_tile_1_0, 3) {init = 0 : i32, sym_name = "in2_1_cons_lock_0"}
    %in1_1_cons_buff_0 = aie.buffer(%tile_1_2) {address = 1280 : i32, sym_name = "in1_1_cons_buff_0"} : memref<16xi32> 
    %in1_1_cons_buff_1 = aie.buffer(%tile_1_2) {address = 1344 : i32, sym_name = "in1_1_cons_buff_1"} : memref<16xi32> 
    %in1_1_cons_prod_lock_0 = aie.lock(%tile_1_2, 0) {init = 2 : i32, sym_name = "in1_1_cons_prod_lock_0"}
    %in1_1_cons_cons_lock_0 = aie.lock(%tile_1_2, 1) {init = 0 : i32, sym_name = "in1_1_cons_cons_lock_0"}
    %in1_1_prod_lock_0 = aie.lock(%shim_noc_tile_1_0, 0) {init = 0 : i32, sym_name = "in1_1_prod_lock_0"}
    %in1_1_cons_lock_0 = aie.lock(%shim_noc_tile_1_0, 1) {init = 0 : i32, sym_name = "in1_1_cons_lock_0"}
    %out_0_cons_prod_lock_0 = aie.lock(%shim_noc_tile_0_0, 4) {init = 0 : i32, sym_name = "out_0_cons_prod_lock_0"}
    %out_0_cons_cons_lock_0 = aie.lock(%shim_noc_tile_0_0, 5) {init = 0 : i32, sym_name = "out_0_cons_cons_lock_0"}
    %out_0_buff_0 = aie.buffer(%tile_0_2) {address = 1024 : i32, sym_name = "out_0_buff_0"} : memref<16xi32> 
    %out_0_buff_1 = aie.buffer(%tile_0_2) {address = 1088 : i32, sym_name = "out_0_buff_1"} : memref<16xi32> 
    %out_0_prod_lock_0 = aie.lock(%tile_0_2, 4) {init = 2 : i32, sym_name = "out_0_prod_lock_0"}
    %out_0_cons_lock_0 = aie.lock(%tile_0_2, 5) {init = 0 : i32, sym_name = "out_0_cons_lock_0"}
    %in2_0_cons_buff_0 = aie.buffer(%tile_0_2) {address = 1152 : i32, sym_name = "in2_0_cons_buff_0"} : memref<16xi32> 
    %in2_0_cons_buff_1 = aie.buffer(%tile_0_2) {address = 1216 : i32, sym_name = "in2_0_cons_buff_1"} : memref<16xi32> 
    %in2_0_cons_prod_lock_0 = aie.lock(%tile_0_2, 2) {init = 2 : i32, sym_name = "in2_0_cons_prod_lock_0"}
    %in2_0_cons_cons_lock_0 = aie.lock(%tile_0_2, 3) {init = 0 : i32, sym_name = "in2_0_cons_cons_lock_0"}
    %in2_0_prod_lock_0 = aie.lock(%shim_noc_tile_0_0, 2) {init = 0 : i32, sym_name = "in2_0_prod_lock_0"}
    %in2_0_cons_lock_0 = aie.lock(%shim_noc_tile_0_0, 3) {init = 0 : i32, sym_name = "in2_0_cons_lock_0"}
    %in1_0_cons_buff_0 = aie.buffer(%tile_0_2) {address = 1280 : i32, sym_name = "in1_0_cons_buff_0"} : memref<16xi32> 
    %in1_0_cons_buff_1 = aie.buffer(%tile_0_2) {address = 1344 : i32, sym_name = "in1_0_cons_buff_1"} : memref<16xi32> 
    %in1_0_cons_prod_lock_0 = aie.lock(%tile_0_2, 0) {init = 2 : i32, sym_name = "in1_0_cons_prod_lock_0"}
    %in1_0_cons_cons_lock_0 = aie.lock(%tile_0_2, 1) {init = 0 : i32, sym_name = "in1_0_cons_cons_lock_0"}
    %in1_0_prod_lock_0 = aie.lock(%shim_noc_tile_0_0, 0) {init = 0 : i32, sym_name = "in1_0_prod_lock_0"}
    %in1_0_cons_lock_0 = aie.lock(%shim_noc_tile_0_0, 1) {init = 0 : i32, sym_name = "in1_0_cons_lock_0"}
    %core_0_2 = aie.core(%tile_0_2) {
      %c0 = arith.constant 0 : index
      %c1 = arith.constant 1 : index
      %c16 = arith.constant 16 : index
      %c4294967294 = arith.constant 4294967294 : index
      %c2 = arith.constant 2 : index
      scf.for %arg0 = %c0 to %c4294967294 step %c2 {
        aie.use_lock(%in1_0_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_0_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_0_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_0_cons_buff_0[%arg1] : memref<16xi32>
          %1 = memref.load %in2_0_cons_buff_0[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_0_buff_0[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_0_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_0_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_0_cons_lock_0, Release, 1)
        aie.use_lock(%in1_0_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_0_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_0_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_0_cons_buff_1[%arg1] : memref<16xi32>
          %1 = memref.load %in2_0_cons_buff_1[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_0_buff_1[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_0_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_0_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_0_cons_lock_0, Release, 1)
      }
      aie.use_lock(%in1_0_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%in2_0_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%out_0_prod_lock_0, AcquireGreaterEqual, 1)
      scf.for %arg0 = %c0 to %c16 step %c1 {
        %0 = memref.load %in1_0_cons_buff_0[%arg0] : memref<16xi32>
        %1 = memref.load %in2_0_cons_buff_0[%arg0] : memref<16xi32>
        %2 = arith.muli %0, %1 : i32
        memref.store %2, %out_0_buff_0[%arg0] : memref<16xi32>
      }
      aie.use_lock(%in1_0_cons_prod_lock_0, Release, 1)
      aie.use_lock(%in2_0_cons_prod_lock_0, Release, 1)
      aie.use_lock(%out_0_cons_lock_0, Release, 1)
      aie.end
    }
    %core_1_2 = aie.core(%tile_1_2) {
      %c0 = arith.constant 0 : index
      %c1 = arith.constant 1 : index
      %c16 = arith.constant 16 : index
      %c4294967294 = arith.constant 4294967294 : index
      %c2 = arith.constant 2 : index
      scf.for %arg0 = %c0 to %c4294967294 step %c2 {
        aie.use_lock(%in1_1_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_1_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_1_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_1_cons_buff_0[%arg1] : memref<16xi32>
          %1 = memref.load %in2_1_cons_buff_0[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_1_buff_0[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_1_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_1_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_1_cons_lock_0, Release, 1)
        aie.use_lock(%in1_1_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_1_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_1_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_1_cons_buff_1[%arg1] : memref<16xi32>
          %1 = memref.load %in2_1_cons_buff_1[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_1_buff_1[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_1_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_1_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_1_cons_lock_0, Release, 1)
      }
      aie.use_lock(%in1_1_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%in2_1_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%out_1_prod_lock_0, AcquireGreaterEqual, 1)
      scf.for %arg0 = %c0 to %c16 step %c1 {
        %0 = memref.load %in1_1_cons_buff_0[%arg0] : memref<16xi32>
        %1 = memref.load %in2_1_cons_buff_0[%arg0] : memref<16xi32>
        %2 = arith.muli %0, %1 : i32
        memref.store %2, %out_1_buff_0[%arg0] : memref<16xi32>
      }
      aie.use_lock(%in1_1_cons_prod_lock_0, Release, 1)
      aie.use_lock(%in2_1_cons_prod_lock_0, Release, 1)
      aie.use_lock(%out_1_cons_lock_0, Release, 1)
      aie.end
    }
    %core_2_2 = aie.core(%tile_2_2) {
      %c0 = arith.constant 0 : index
      %c1 = arith.constant 1 : index
      %c16 = arith.constant 16 : index
      %c4294967294 = arith.constant 4294967294 : index
      %c2 = arith.constant 2 : index
      scf.for %arg0 = %c0 to %c4294967294 step %c2 {
        aie.use_lock(%in1_2_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_2_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_2_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_2_cons_buff_0[%arg1] : memref<16xi32>
          %1 = memref.load %in2_2_cons_buff_0[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_2_buff_0[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_2_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_2_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_2_cons_lock_0, Release, 1)
        aie.use_lock(%in1_2_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_2_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_2_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_2_cons_buff_1[%arg1] : memref<16xi32>
          %1 = memref.load %in2_2_cons_buff_1[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_2_buff_1[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_2_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_2_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_2_cons_lock_0, Release, 1)
      }
      aie.use_lock(%in1_2_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%in2_2_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%out_2_prod_lock_0, AcquireGreaterEqual, 1)
      scf.for %arg0 = %c0 to %c16 step %c1 {
        %0 = memref.load %in1_2_cons_buff_0[%arg0] : memref<16xi32>
        %1 = memref.load %in2_2_cons_buff_0[%arg0] : memref<16xi32>
        %2 = arith.muli %0, %1 : i32
        memref.store %2, %out_2_buff_0[%arg0] : memref<16xi32>
      }
      aie.use_lock(%in1_2_cons_prod_lock_0, Release, 1)
      aie.use_lock(%in2_2_cons_prod_lock_0, Release, 1)
      aie.use_lock(%out_2_cons_lock_0, Release, 1)
      aie.end
    }
    %core_3_2 = aie.core(%tile_3_2) {
      %c0 = arith.constant 0 : index
      %c1 = arith.constant 1 : index
      %c16 = arith.constant 16 : index
      %c4294967294 = arith.constant 4294967294 : index
      %c2 = arith.constant 2 : index
      scf.for %arg0 = %c0 to %c4294967294 step %c2 {
        aie.use_lock(%in1_3_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_3_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_3_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_3_cons_buff_0[%arg1] : memref<16xi32>
          %1 = memref.load %in2_3_cons_buff_0[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_3_buff_0[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_3_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_3_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_3_cons_lock_0, Release, 1)
        aie.use_lock(%in1_3_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%in2_3_cons_cons_lock_0, AcquireGreaterEqual, 1)
        aie.use_lock(%out_3_prod_lock_0, AcquireGreaterEqual, 1)
        scf.for %arg1 = %c0 to %c16 step %c1 {
          %0 = memref.load %in1_3_cons_buff_1[%arg1] : memref<16xi32>
          %1 = memref.load %in2_3_cons_buff_1[%arg1] : memref<16xi32>
          %2 = arith.muli %0, %1 : i32
          memref.store %2, %out_3_buff_1[%arg1] : memref<16xi32>
        }
        aie.use_lock(%in1_3_cons_prod_lock_0, Release, 1)
        aie.use_lock(%in2_3_cons_prod_lock_0, Release, 1)
        aie.use_lock(%out_3_cons_lock_0, Release, 1)
      }
      aie.use_lock(%in1_3_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%in2_3_cons_cons_lock_0, AcquireGreaterEqual, 1)
      aie.use_lock(%out_3_prod_lock_0, AcquireGreaterEqual, 1)
      scf.for %arg0 = %c0 to %c16 step %c1 {
        %0 = memref.load %in1_3_cons_buff_0[%arg0] : memref<16xi32>
        %1 = memref.load %in2_3_cons_buff_0[%arg0] : memref<16xi32>
        %2 = arith.muli %0, %1 : i32
        memref.store %2, %out_3_buff_0[%arg0] : memref<16xi32>
      }
      aie.use_lock(%in1_3_cons_prod_lock_0, Release, 1)
      aie.use_lock(%in2_3_cons_prod_lock_0, Release, 1)
      aie.use_lock(%out_3_cons_lock_0, Release, 1)
      aie.end
    }
    memref.global "private" constant @blockwrite_data_0 : memref<8xi32> = dense<[16, 0, 0, 0, -1073741824, 33554432, 0, 33554432]>
    memref.global "private" constant @blockwrite_data_1 : memref<8xi32> = dense<[16, 64, 0, 0, -1073741824, 33554432, 0, 33554432]>
    memref.global "private" constant @blockwrite_data_2 : memref<8xi32> = dense<[16, 128, 0, 0, -1073741824, 33554432, 0, 33554432]>
    memref.global "private" constant @blockwrite_data_3 : memref<8xi32> = dense<[16, 192, 0, 0, -1073741824, 33554432, 0, 33554432]>
    aie.runtime_sequence(%arg0: memref<64xi32>, %arg1: memref<64xi32>, %arg2: memref<64xi32>) {
      %0 = memref.get_global @blockwrite_data_0 : memref<8xi32>
      aiex.npu.blockwrite(%0) {address = 118784 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 118788 : ui32, arg_idx = 0 : i32, arg_plus = 0 : i32}
      aiex.npu.write32 {address = 119316 : ui32, value = 0 : ui32}
      %1 = memref.get_global @blockwrite_data_0 : memref<8xi32>
      aiex.npu.blockwrite(%1) {address = 118816 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 118820 : ui32, arg_idx = 1 : i32, arg_plus = 0 : i32}
      aiex.npu.write32 {address = 119324 : ui32, value = 1 : ui32}
      %2 = memref.get_global @blockwrite_data_1 : memref<8xi32>
      aiex.npu.blockwrite(%2) {address = 33673216 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 33673220 : ui32, arg_idx = 0 : i32, arg_plus = 64 : i32}
      aiex.npu.write32 {address = 33673748 : ui32, value = 0 : ui32}
      %3 = memref.get_global @blockwrite_data_1 : memref<8xi32>
      aiex.npu.blockwrite(%3) {address = 33673248 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 33673252 : ui32, arg_idx = 1 : i32, arg_plus = 64 : i32}
      aiex.npu.write32 {address = 33673756 : ui32, value = 1 : ui32}
      %4 = memref.get_global @blockwrite_data_2 : memref<8xi32>
      aiex.npu.blockwrite(%4) {address = 67227648 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 67227652 : ui32, arg_idx = 0 : i32, arg_plus = 128 : i32}
      aiex.npu.write32 {address = 67228180 : ui32, value = 0 : ui32}
      %5 = memref.get_global @blockwrite_data_2 : memref<8xi32>
      aiex.npu.blockwrite(%5) {address = 67227680 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 67227684 : ui32, arg_idx = 1 : i32, arg_plus = 128 : i32}
      aiex.npu.write32 {address = 67228188 : ui32, value = 1 : ui32}
      %6 = memref.get_global @blockwrite_data_3 : memref<8xi32>
      aiex.npu.blockwrite(%6) {address = 100782080 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 100782084 : ui32, arg_idx = 0 : i32, arg_plus = 192 : i32}
      aiex.npu.write32 {address = 100782612 : ui32, value = 0 : ui32}
      %7 = memref.get_global @blockwrite_data_3 : memref<8xi32>
      aiex.npu.blockwrite(%7) {address = 100782112 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 100782116 : ui32, arg_idx = 1 : i32, arg_plus = 192 : i32}
      aiex.npu.write32 {address = 100782620 : ui32, value = 1 : ui32}
      %8 = memref.get_global @blockwrite_data_0 : memref<8xi32>
      aiex.npu.blockwrite(%8) {address = 118848 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 118852 : ui32, arg_idx = 2 : i32, arg_plus = 0 : i32}
      aiex.npu.maskwrite32 {address = 119296 : ui32, mask = 7936 : ui32, value = 3840 : ui32}
      aiex.npu.write32 {address = 119300 : ui32, value = 2147483650 : ui32}
      %9 = memref.get_global @blockwrite_data_1 : memref<8xi32>
      aiex.npu.blockwrite(%9) {address = 33673280 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 33673284 : ui32, arg_idx = 2 : i32, arg_plus = 64 : i32}
      aiex.npu.maskwrite32 {address = 33673728 : ui32, mask = 7936 : ui32, value = 3840 : ui32}
      aiex.npu.write32 {address = 33673732 : ui32, value = 2147483650 : ui32}
      %10 = memref.get_global @blockwrite_data_2 : memref<8xi32>
      aiex.npu.blockwrite(%10) {address = 67227712 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 67227716 : ui32, arg_idx = 2 : i32, arg_plus = 128 : i32}
      aiex.npu.maskwrite32 {address = 67228160 : ui32, mask = 7936 : ui32, value = 3840 : ui32}
      aiex.npu.write32 {address = 67228164 : ui32, value = 2147483650 : ui32}
      %11 = memref.get_global @blockwrite_data_3 : memref<8xi32>
      aiex.npu.blockwrite(%11) {address = 100782144 : ui32} : memref<8xi32>
      aiex.npu.address_patch {addr = 100782148 : ui32, arg_idx = 2 : i32, arg_plus = 192 : i32}
      aiex.npu.maskwrite32 {address = 100782592 : ui32, mask = 7936 : ui32, value = 3840 : ui32}
      aiex.npu.write32 {address = 100782596 : ui32, value = 2147483650 : ui32}
      aiex.npu.sync {channel = 0 : i32, column = 0 : i32, column_num = 1 : i32, direction = 0 : i32, row = 0 : i32, row_num = 1 : i32}
      aiex.npu.sync {channel = 0 : i32, column = 1 : i32, column_num = 1 : i32, direction = 0 : i32, row = 0 : i32, row_num = 1 : i32}
      aiex.npu.sync {channel = 0 : i32, column = 2 : i32, column_num = 1 : i32, direction = 0 : i32, row = 0 : i32, row_num = 1 : i32}
      aiex.npu.sync {channel = 0 : i32, column = 3 : i32, column_num = 1 : i32, direction = 0 : i32, row = 0 : i32, row_num = 1 : i32}
    }
    aie.shim_dma_allocation @in1_0_shim_alloc(%shim_noc_tile_0_0, MM2S, 0)
    %mem_0_2 = aie.mem(%tile_0_2) {
      %0 = aie.dma_start(S2MM, 0, ^bb1, ^bb3)
    ^bb1:  // 2 preds: ^bb0, ^bb2
      aie.use_lock(%in1_0_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_0_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 0 : i32, next_bd_id = 1 : i32}
      aie.use_lock(%in1_0_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb2
    ^bb2:  // pred: ^bb1
      aie.use_lock(%in1_0_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_0_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 1 : i32, next_bd_id = 0 : i32}
      aie.use_lock(%in1_0_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb1
    ^bb3:  // pred: ^bb0
      %1 = aie.dma_start(S2MM, 1, ^bb4, ^bb6)
    ^bb4:  // 2 preds: ^bb3, ^bb5
      aie.use_lock(%in2_0_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_0_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 2 : i32, next_bd_id = 3 : i32}
      aie.use_lock(%in2_0_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb5
    ^bb5:  // pred: ^bb4
      aie.use_lock(%in2_0_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_0_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 3 : i32, next_bd_id = 2 : i32}
      aie.use_lock(%in2_0_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb4
    ^bb6:  // pred: ^bb3
      %2 = aie.dma_start(MM2S, 0, ^bb7, ^bb9)
    ^bb7:  // 2 preds: ^bb6, ^bb8
      aie.use_lock(%out_0_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_0_buff_0 : memref<16xi32>, 0, 16) {bd_id = 4 : i32, next_bd_id = 5 : i32}
      aie.use_lock(%out_0_prod_lock_0, Release, 1)
      aie.next_bd ^bb8
    ^bb8:  // pred: ^bb7
      aie.use_lock(%out_0_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_0_buff_1 : memref<16xi32>, 0, 16) {bd_id = 5 : i32, next_bd_id = 4 : i32}
      aie.use_lock(%out_0_prod_lock_0, Release, 1)
      aie.next_bd ^bb7
    ^bb9:  // pred: ^bb6
      aie.end
    }
    aie.shim_dma_allocation @in2_0_shim_alloc(%shim_noc_tile_0_0, MM2S, 1)
    aie.shim_dma_allocation @out_0_shim_alloc(%shim_noc_tile_0_0, S2MM, 0)
    aie.shim_dma_allocation @in1_1_shim_alloc(%shim_noc_tile_1_0, MM2S, 0)
    %mem_1_2 = aie.mem(%tile_1_2) {
      %0 = aie.dma_start(S2MM, 0, ^bb1, ^bb3)
    ^bb1:  // 2 preds: ^bb0, ^bb2
      aie.use_lock(%in1_1_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_1_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 0 : i32, next_bd_id = 1 : i32}
      aie.use_lock(%in1_1_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb2
    ^bb2:  // pred: ^bb1
      aie.use_lock(%in1_1_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_1_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 1 : i32, next_bd_id = 0 : i32}
      aie.use_lock(%in1_1_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb1
    ^bb3:  // pred: ^bb0
      %1 = aie.dma_start(S2MM, 1, ^bb4, ^bb6)
    ^bb4:  // 2 preds: ^bb3, ^bb5
      aie.use_lock(%in2_1_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_1_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 2 : i32, next_bd_id = 3 : i32}
      aie.use_lock(%in2_1_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb5
    ^bb5:  // pred: ^bb4
      aie.use_lock(%in2_1_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_1_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 3 : i32, next_bd_id = 2 : i32}
      aie.use_lock(%in2_1_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb4
    ^bb6:  // pred: ^bb3
      %2 = aie.dma_start(MM2S, 0, ^bb7, ^bb9)
    ^bb7:  // 2 preds: ^bb6, ^bb8
      aie.use_lock(%out_1_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_1_buff_0 : memref<16xi32>, 0, 16) {bd_id = 4 : i32, next_bd_id = 5 : i32}
      aie.use_lock(%out_1_prod_lock_0, Release, 1)
      aie.next_bd ^bb8
    ^bb8:  // pred: ^bb7
      aie.use_lock(%out_1_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_1_buff_1 : memref<16xi32>, 0, 16) {bd_id = 5 : i32, next_bd_id = 4 : i32}
      aie.use_lock(%out_1_prod_lock_0, Release, 1)
      aie.next_bd ^bb7
    ^bb9:  // pred: ^bb6
      aie.end
    }
    aie.shim_dma_allocation @in2_1_shim_alloc(%shim_noc_tile_1_0, MM2S, 1)
    aie.shim_dma_allocation @out_1_shim_alloc(%shim_noc_tile_1_0, S2MM, 0)
    aie.shim_dma_allocation @in1_2_shim_alloc(%shim_noc_tile_2_0, MM2S, 0)
    %mem_2_2 = aie.mem(%tile_2_2) {
      %0 = aie.dma_start(S2MM, 0, ^bb1, ^bb3)
    ^bb1:  // 2 preds: ^bb0, ^bb2
      aie.use_lock(%in1_2_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_2_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 0 : i32, next_bd_id = 1 : i32}
      aie.use_lock(%in1_2_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb2
    ^bb2:  // pred: ^bb1
      aie.use_lock(%in1_2_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_2_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 1 : i32, next_bd_id = 0 : i32}
      aie.use_lock(%in1_2_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb1
    ^bb3:  // pred: ^bb0
      %1 = aie.dma_start(S2MM, 1, ^bb4, ^bb6)
    ^bb4:  // 2 preds: ^bb3, ^bb5
      aie.use_lock(%in2_2_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_2_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 2 : i32, next_bd_id = 3 : i32}
      aie.use_lock(%in2_2_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb5
    ^bb5:  // pred: ^bb4
      aie.use_lock(%in2_2_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_2_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 3 : i32, next_bd_id = 2 : i32}
      aie.use_lock(%in2_2_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb4
    ^bb6:  // pred: ^bb3
      %2 = aie.dma_start(MM2S, 0, ^bb7, ^bb9)
    ^bb7:  // 2 preds: ^bb6, ^bb8
      aie.use_lock(%out_2_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_2_buff_0 : memref<16xi32>, 0, 16) {bd_id = 4 : i32, next_bd_id = 5 : i32}
      aie.use_lock(%out_2_prod_lock_0, Release, 1)
      aie.next_bd ^bb8
    ^bb8:  // pred: ^bb7
      aie.use_lock(%out_2_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_2_buff_1 : memref<16xi32>, 0, 16) {bd_id = 5 : i32, next_bd_id = 4 : i32}
      aie.use_lock(%out_2_prod_lock_0, Release, 1)
      aie.next_bd ^bb7
    ^bb9:  // pred: ^bb6
      aie.end
    }
    aie.shim_dma_allocation @in2_2_shim_alloc(%shim_noc_tile_2_0, MM2S, 1)
    aie.shim_dma_allocation @out_2_shim_alloc(%shim_noc_tile_2_0, S2MM, 0)
    aie.shim_dma_allocation @in1_3_shim_alloc(%shim_noc_tile_3_0, MM2S, 0)
    %mem_3_2 = aie.mem(%tile_3_2) {
      %0 = aie.dma_start(S2MM, 0, ^bb1, ^bb3)
    ^bb1:  // 2 preds: ^bb0, ^bb2
      aie.use_lock(%in1_3_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_3_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 0 : i32, next_bd_id = 1 : i32}
      aie.use_lock(%in1_3_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb2
    ^bb2:  // pred: ^bb1
      aie.use_lock(%in1_3_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in1_3_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 1 : i32, next_bd_id = 0 : i32}
      aie.use_lock(%in1_3_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb1
    ^bb3:  // pred: ^bb0
      %1 = aie.dma_start(S2MM, 1, ^bb4, ^bb6)
    ^bb4:  // 2 preds: ^bb3, ^bb5
      aie.use_lock(%in2_3_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_3_cons_buff_0 : memref<16xi32>, 0, 16) {bd_id = 2 : i32, next_bd_id = 3 : i32}
      aie.use_lock(%in2_3_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb5
    ^bb5:  // pred: ^bb4
      aie.use_lock(%in2_3_cons_prod_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%in2_3_cons_buff_1 : memref<16xi32>, 0, 16) {bd_id = 3 : i32, next_bd_id = 2 : i32}
      aie.use_lock(%in2_3_cons_cons_lock_0, Release, 1)
      aie.next_bd ^bb4
    ^bb6:  // pred: ^bb3
      %2 = aie.dma_start(MM2S, 0, ^bb7, ^bb9)
    ^bb7:  // 2 preds: ^bb6, ^bb8
      aie.use_lock(%out_3_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_3_buff_0 : memref<16xi32>, 0, 16) {bd_id = 4 : i32, next_bd_id = 5 : i32}
      aie.use_lock(%out_3_prod_lock_0, Release, 1)
      aie.next_bd ^bb8
    ^bb8:  // pred: ^bb7
      aie.use_lock(%out_3_cons_lock_0, AcquireGreaterEqual, 1)
      aie.dma_bd(%out_3_buff_1 : memref<16xi32>, 0, 16) {bd_id = 5 : i32, next_bd_id = 4 : i32}
      aie.use_lock(%out_3_prod_lock_0, Release, 1)
      aie.next_bd ^bb7
    ^bb9:  // pred: ^bb6
      aie.end
    }
    aie.shim_dma_allocation @in2_3_shim_alloc(%shim_noc_tile_3_0, MM2S, 1)
    aie.shim_dma_allocation @out_3_shim_alloc(%shim_noc_tile_3_0, S2MM, 0)
    aie.packet_flow(15) {
      aie.packet_source<%shim_noc_tile_0_0, TileControl : 0>
      aie.packet_dest<%shim_noc_tile_0_0, South : 0>
    } {keep_pkt_header = true, priority_route = true}
    aie.packet_flow(15) {
      aie.packet_source<%shim_noc_tile_1_0, TileControl : 0>
      aie.packet_dest<%shim_noc_tile_1_0, South : 0>
    } {keep_pkt_header = true, priority_route = true}
    aie.packet_flow(15) {
      aie.packet_source<%shim_noc_tile_2_0, TileControl : 0>
      aie.packet_dest<%shim_noc_tile_2_0, South : 0>
    } {keep_pkt_header = true, priority_route = true}
    aie.packet_flow(15) {
      aie.packet_source<%shim_noc_tile_3_0, TileControl : 0>
      aie.packet_dest<%shim_noc_tile_3_0, South : 0>
    } {keep_pkt_header = true, priority_route = true}
    %switchbox_0_0 = aie.switchbox(%shim_noc_tile_0_0) {
      aie.connect<South : 3, North : 1>
      aie.connect<South : 7, North : 2>
      aie.connect<North : 0, South : 2>
      %0 = aie.amsel<5> (3)
      %1 = aie.masterset(South : 0, %0) {keep_pkt_header = true}
      aie.packet_rules(TileControl : 0) {
        aie.rule(31, 15, %0)
      }
    }
    %shim_mux_0_0 = aie.shim_mux(%shim_noc_tile_0_0) {
      aie.connect<DMA : 0, North : 3>
      aie.connect<DMA : 1, North : 7>
      aie.connect<North : 2, DMA : 0>
    }
    %mem_tile_0_1 = aie.tile(0, 1)
    %switchbox_0_1 = aie.switchbox(%mem_tile_0_1) {
      aie.connect<South : 1, North : 1>
      aie.connect<South : 2, North : 2>
      aie.connect<North : 0, South : 0>
    }
    %switchbox_0_2 = aie.switchbox(%tile_0_2) {
      aie.connect<South : 1, DMA : 0>
      aie.connect<South : 2, DMA : 1>
      aie.connect<DMA : 0, South : 0>
    }
    %switchbox_1_0 = aie.switchbox(%shim_noc_tile_1_0) {
      aie.connect<South : 3, North : 1>
      aie.connect<South : 7, North : 5>
      aie.connect<North : 2, South : 2>
      %0 = aie.amsel<5> (3)
      %1 = aie.masterset(South : 0, %0) {keep_pkt_header = true}
      aie.packet_rules(TileControl : 0) {
        aie.rule(31, 15, %0)
      }
    }
    %shim_mux_1_0 = aie.shim_mux(%shim_noc_tile_1_0) {
      aie.connect<DMA : 0, North : 3>
      aie.connect<DMA : 1, North : 7>
      aie.connect<North : 2, DMA : 0>
    }
    %mem_tile_1_1 = aie.tile(1, 1)
    %switchbox_1_1 = aie.switchbox(%mem_tile_1_1) {
      aie.connect<South : 1, North : 1>
      aie.connect<South : 5, North : 5>
      aie.connect<North : 2, South : 2>
    }
    %switchbox_1_2 = aie.switchbox(%tile_1_2) {
      aie.connect<South : 1, DMA : 0>
      aie.connect<South : 5, DMA : 1>
      aie.connect<DMA : 0, South : 2>
    }
    %switchbox_2_0 = aie.switchbox(%shim_noc_tile_2_0) {
      aie.connect<South : 3, North : 1>
      aie.connect<South : 7, North : 5>
      aie.connect<North : 1, South : 2>
      %0 = aie.amsel<5> (3)
      %1 = aie.masterset(South : 0, %0) {keep_pkt_header = true}
      aie.packet_rules(TileControl : 0) {
        aie.rule(31, 15, %0)
      }
    }
    %shim_mux_2_0 = aie.shim_mux(%shim_noc_tile_2_0) {
      aie.connect<DMA : 0, North : 3>
      aie.connect<DMA : 1, North : 7>
      aie.connect<North : 2, DMA : 0>
    }
    %mem_tile_2_1 = aie.tile(2, 1)
    %switchbox_2_1 = aie.switchbox(%mem_tile_2_1) {
      aie.connect<South : 1, North : 1>
      aie.connect<South : 5, North : 5>
      aie.connect<North : 1, South : 1>
    }
    %switchbox_2_2 = aie.switchbox(%tile_2_2) {
      aie.connect<South : 1, DMA : 0>
      aie.connect<South : 5, DMA : 1>
      aie.connect<DMA : 0, South : 1>
    }
    %switchbox_3_0 = aie.switchbox(%shim_noc_tile_3_0) {
      aie.connect<South : 3, North : 1>
      aie.connect<South : 7, North : 5>
      aie.connect<North : 1, South : 2>
      %0 = aie.amsel<5> (3)
      %1 = aie.masterset(South : 0, %0) {keep_pkt_header = true}
      aie.packet_rules(TileControl : 0) {
        aie.rule(31, 15, %0)
      }
    }
    %shim_mux_3_0 = aie.shim_mux(%shim_noc_tile_3_0) {
      aie.connect<DMA : 0, North : 3>
      aie.connect<DMA : 1, North : 7>
      aie.connect<North : 2, DMA : 0>
    }
    %mem_tile_3_1 = aie.tile(3, 1)
    %switchbox_3_1 = aie.switchbox(%mem_tile_3_1) {
      aie.connect<South : 1, North : 1>
      aie.connect<South : 5, North : 5>
      aie.connect<North : 1, South : 1>
    }
    %switchbox_3_2 = aie.switchbox(%tile_3_2) {
      aie.connect<South : 1, DMA : 0>
      aie.connect<South : 5, DMA : 1>
      aie.connect<DMA : 0, South : 1>
    }
    aie.wire(%shim_mux_0_0 : North, %switchbox_0_0 : South)
    aie.wire(%shim_noc_tile_0_0 : DMA, %shim_mux_0_0 : DMA)
    aie.wire(%mem_tile_0_1 : Core, %switchbox_0_1 : Core)
    aie.wire(%mem_tile_0_1 : DMA, %switchbox_0_1 : DMA)
    aie.wire(%switchbox_0_0 : North, %switchbox_0_1 : South)
    aie.wire(%tile_0_2 : Core, %switchbox_0_2 : Core)
    aie.wire(%tile_0_2 : DMA, %switchbox_0_2 : DMA)
    aie.wire(%switchbox_0_1 : North, %switchbox_0_2 : South)
    aie.wire(%switchbox_0_0 : East, %switchbox_1_0 : West)
    aie.wire(%shim_mux_1_0 : North, %switchbox_1_0 : South)
    aie.wire(%shim_noc_tile_1_0 : DMA, %shim_mux_1_0 : DMA)
    aie.wire(%switchbox_0_1 : East, %switchbox_1_1 : West)
    aie.wire(%mem_tile_1_1 : Core, %switchbox_1_1 : Core)
    aie.wire(%mem_tile_1_1 : DMA, %switchbox_1_1 : DMA)
    aie.wire(%switchbox_1_0 : North, %switchbox_1_1 : South)
    aie.wire(%switchbox_0_2 : East, %switchbox_1_2 : West)
    aie.wire(%tile_1_2 : Core, %switchbox_1_2 : Core)
    aie.wire(%tile_1_2 : DMA, %switchbox_1_2 : DMA)
    aie.wire(%switchbox_1_1 : North, %switchbox_1_2 : South)
    aie.wire(%switchbox_1_0 : East, %switchbox_2_0 : West)
    aie.wire(%shim_mux_2_0 : North, %switchbox_2_0 : South)
    aie.wire(%shim_noc_tile_2_0 : DMA, %shim_mux_2_0 : DMA)
    aie.wire(%switchbox_1_1 : East, %switchbox_2_1 : West)
    aie.wire(%mem_tile_2_1 : Core, %switchbox_2_1 : Core)
    aie.wire(%mem_tile_2_1 : DMA, %switchbox_2_1 : DMA)
    aie.wire(%switchbox_2_0 : North, %switchbox_2_1 : South)
    aie.wire(%switchbox_1_2 : East, %switchbox_2_2 : West)
    aie.wire(%tile_2_2 : Core, %switchbox_2_2 : Core)
    aie.wire(%tile_2_2 : DMA, %switchbox_2_2 : DMA)
    aie.wire(%switchbox_2_1 : North, %switchbox_2_2 : South)
    aie.wire(%switchbox_2_0 : East, %switchbox_3_0 : West)
    aie.wire(%shim_mux_3_0 : North, %switchbox_3_0 : South)
    aie.wire(%shim_noc_tile_3_0 : DMA, %shim_mux_3_0 : DMA)
    aie.wire(%switchbox_2_1 : East, %switchbox_3_1 : West)
    aie.wire(%mem_tile_3_1 : Core, %switchbox_3_1 : Core)
    aie.wire(%mem_tile_3_1 : DMA, %switchbox_3_1 : DMA)
    aie.wire(%switchbox_3_0 : North, %switchbox_3_1 : South)
    aie.wire(%switchbox_2_2 : East, %switchbox_3_2 : West)
    aie.wire(%tile_3_2 : Core, %switchbox_3_2 : Core)
    aie.wire(%tile_3_2 : DMA, %switchbox_3_2 : DMA)
    aie.wire(%switchbox_3_1 : North, %switchbox_3_2 : South)
  }
}

