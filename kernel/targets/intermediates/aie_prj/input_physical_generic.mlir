"builtin.module"() ({
  "aie.device"() <{device = 8 : i32, sym_name = "main"}> ({
    %0 = "aie.tile"() <{col = 0 : i32, row = 0 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>} : () -> index
    %1 = "aie.tile"() <{col = 1 : i32, row = 0 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>} : () -> index
    %2 = "aie.tile"() <{col = 2 : i32, row = 0 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>} : () -> index
    %3 = "aie.tile"() <{col = 3 : i32, row = 0 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 15>} : () -> index
    %4 = "aie.tile"() <{col = 0 : i32, row = 2 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>} : () -> index
    %5 = "aie.tile"() <{col = 1 : i32, row = 2 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>} : () -> index
    %6 = "aie.tile"() <{col = 2 : i32, row = 2 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>} : () -> index
    %7 = "aie.tile"() <{col = 3 : i32, row = 2 : i32}> {controller_id = #aie.packet_info<pkt_type = 0, pkt_id = 27>} : () -> index
    %8 = "aie.lock"(%3) <{init = 0 : i32, lockID = 4 : i32, sym_name = "out_3_cons_prod_lock_0"}> : (index) -> index
    %9 = "aie.lock"(%3) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_3_cons_cons_lock_0"}> : (index) -> index
    %10 = "aie.buffer"(%7) <{address = 1024 : i32, sym_name = "out_3_buff_0"}> : (index) -> memref<16xi32>
    %11 = "aie.buffer"(%7) <{address = 1088 : i32, sym_name = "out_3_buff_1"}> : (index) -> memref<16xi32>
    %12 = "aie.lock"(%7) <{init = 2 : i32, lockID = 4 : i32, sym_name = "out_3_prod_lock_0"}> : (index) -> index
    %13 = "aie.lock"(%7) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_3_cons_lock_0"}> : (index) -> index
    %14 = "aie.buffer"(%7) <{address = 1152 : i32, sym_name = "in2_3_cons_buff_0"}> : (index) -> memref<16xi32>
    %15 = "aie.buffer"(%7) <{address = 1216 : i32, sym_name = "in2_3_cons_buff_1"}> : (index) -> memref<16xi32>
    %16 = "aie.lock"(%7) <{init = 2 : i32, lockID = 2 : i32, sym_name = "in2_3_cons_prod_lock_0"}> : (index) -> index
    %17 = "aie.lock"(%7) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_3_cons_cons_lock_0"}> : (index) -> index
    %18 = "aie.lock"(%3) <{init = 0 : i32, lockID = 2 : i32, sym_name = "in2_3_prod_lock_0"}> : (index) -> index
    %19 = "aie.lock"(%3) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_3_cons_lock_0"}> : (index) -> index
    %20 = "aie.buffer"(%7) <{address = 1280 : i32, sym_name = "in1_3_cons_buff_0"}> : (index) -> memref<16xi32>
    %21 = "aie.buffer"(%7) <{address = 1344 : i32, sym_name = "in1_3_cons_buff_1"}> : (index) -> memref<16xi32>
    %22 = "aie.lock"(%7) <{init = 2 : i32, lockID = 0 : i32, sym_name = "in1_3_cons_prod_lock_0"}> : (index) -> index
    %23 = "aie.lock"(%7) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_3_cons_cons_lock_0"}> : (index) -> index
    %24 = "aie.lock"(%3) <{init = 0 : i32, lockID = 0 : i32, sym_name = "in1_3_prod_lock_0"}> : (index) -> index
    %25 = "aie.lock"(%3) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_3_cons_lock_0"}> : (index) -> index
    %26 = "aie.lock"(%2) <{init = 0 : i32, lockID = 4 : i32, sym_name = "out_2_cons_prod_lock_0"}> : (index) -> index
    %27 = "aie.lock"(%2) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_2_cons_cons_lock_0"}> : (index) -> index
    %28 = "aie.buffer"(%6) <{address = 1024 : i32, sym_name = "out_2_buff_0"}> : (index) -> memref<16xi32>
    %29 = "aie.buffer"(%6) <{address = 1088 : i32, sym_name = "out_2_buff_1"}> : (index) -> memref<16xi32>
    %30 = "aie.lock"(%6) <{init = 2 : i32, lockID = 4 : i32, sym_name = "out_2_prod_lock_0"}> : (index) -> index
    %31 = "aie.lock"(%6) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_2_cons_lock_0"}> : (index) -> index
    %32 = "aie.buffer"(%6) <{address = 1152 : i32, sym_name = "in2_2_cons_buff_0"}> : (index) -> memref<16xi32>
    %33 = "aie.buffer"(%6) <{address = 1216 : i32, sym_name = "in2_2_cons_buff_1"}> : (index) -> memref<16xi32>
    %34 = "aie.lock"(%6) <{init = 2 : i32, lockID = 2 : i32, sym_name = "in2_2_cons_prod_lock_0"}> : (index) -> index
    %35 = "aie.lock"(%6) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_2_cons_cons_lock_0"}> : (index) -> index
    %36 = "aie.lock"(%2) <{init = 0 : i32, lockID = 2 : i32, sym_name = "in2_2_prod_lock_0"}> : (index) -> index
    %37 = "aie.lock"(%2) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_2_cons_lock_0"}> : (index) -> index
    %38 = "aie.buffer"(%6) <{address = 1280 : i32, sym_name = "in1_2_cons_buff_0"}> : (index) -> memref<16xi32>
    %39 = "aie.buffer"(%6) <{address = 1344 : i32, sym_name = "in1_2_cons_buff_1"}> : (index) -> memref<16xi32>
    %40 = "aie.lock"(%6) <{init = 2 : i32, lockID = 0 : i32, sym_name = "in1_2_cons_prod_lock_0"}> : (index) -> index
    %41 = "aie.lock"(%6) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_2_cons_cons_lock_0"}> : (index) -> index
    %42 = "aie.lock"(%2) <{init = 0 : i32, lockID = 0 : i32, sym_name = "in1_2_prod_lock_0"}> : (index) -> index
    %43 = "aie.lock"(%2) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_2_cons_lock_0"}> : (index) -> index
    %44 = "aie.lock"(%1) <{init = 0 : i32, lockID = 4 : i32, sym_name = "out_1_cons_prod_lock_0"}> : (index) -> index
    %45 = "aie.lock"(%1) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_1_cons_cons_lock_0"}> : (index) -> index
    %46 = "aie.buffer"(%5) <{address = 1024 : i32, sym_name = "out_1_buff_0"}> : (index) -> memref<16xi32>
    %47 = "aie.buffer"(%5) <{address = 1088 : i32, sym_name = "out_1_buff_1"}> : (index) -> memref<16xi32>
    %48 = "aie.lock"(%5) <{init = 2 : i32, lockID = 4 : i32, sym_name = "out_1_prod_lock_0"}> : (index) -> index
    %49 = "aie.lock"(%5) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_1_cons_lock_0"}> : (index) -> index
    %50 = "aie.buffer"(%5) <{address = 1152 : i32, sym_name = "in2_1_cons_buff_0"}> : (index) -> memref<16xi32>
    %51 = "aie.buffer"(%5) <{address = 1216 : i32, sym_name = "in2_1_cons_buff_1"}> : (index) -> memref<16xi32>
    %52 = "aie.lock"(%5) <{init = 2 : i32, lockID = 2 : i32, sym_name = "in2_1_cons_prod_lock_0"}> : (index) -> index
    %53 = "aie.lock"(%5) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_1_cons_cons_lock_0"}> : (index) -> index
    %54 = "aie.lock"(%1) <{init = 0 : i32, lockID = 2 : i32, sym_name = "in2_1_prod_lock_0"}> : (index) -> index
    %55 = "aie.lock"(%1) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_1_cons_lock_0"}> : (index) -> index
    %56 = "aie.buffer"(%5) <{address = 1280 : i32, sym_name = "in1_1_cons_buff_0"}> : (index) -> memref<16xi32>
    %57 = "aie.buffer"(%5) <{address = 1344 : i32, sym_name = "in1_1_cons_buff_1"}> : (index) -> memref<16xi32>
    %58 = "aie.lock"(%5) <{init = 2 : i32, lockID = 0 : i32, sym_name = "in1_1_cons_prod_lock_0"}> : (index) -> index
    %59 = "aie.lock"(%5) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_1_cons_cons_lock_0"}> : (index) -> index
    %60 = "aie.lock"(%1) <{init = 0 : i32, lockID = 0 : i32, sym_name = "in1_1_prod_lock_0"}> : (index) -> index
    %61 = "aie.lock"(%1) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_1_cons_lock_0"}> : (index) -> index
    %62 = "aie.lock"(%0) <{init = 0 : i32, lockID = 4 : i32, sym_name = "out_0_cons_prod_lock_0"}> : (index) -> index
    %63 = "aie.lock"(%0) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_0_cons_cons_lock_0"}> : (index) -> index
    %64 = "aie.buffer"(%4) <{address = 1024 : i32, sym_name = "out_0_buff_0"}> : (index) -> memref<16xi32>
    %65 = "aie.buffer"(%4) <{address = 1088 : i32, sym_name = "out_0_buff_1"}> : (index) -> memref<16xi32>
    %66 = "aie.lock"(%4) <{init = 2 : i32, lockID = 4 : i32, sym_name = "out_0_prod_lock_0"}> : (index) -> index
    %67 = "aie.lock"(%4) <{init = 0 : i32, lockID = 5 : i32, sym_name = "out_0_cons_lock_0"}> : (index) -> index
    %68 = "aie.buffer"(%4) <{address = 1152 : i32, sym_name = "in2_0_cons_buff_0"}> : (index) -> memref<16xi32>
    %69 = "aie.buffer"(%4) <{address = 1216 : i32, sym_name = "in2_0_cons_buff_1"}> : (index) -> memref<16xi32>
    %70 = "aie.lock"(%4) <{init = 2 : i32, lockID = 2 : i32, sym_name = "in2_0_cons_prod_lock_0"}> : (index) -> index
    %71 = "aie.lock"(%4) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_0_cons_cons_lock_0"}> : (index) -> index
    %72 = "aie.lock"(%0) <{init = 0 : i32, lockID = 2 : i32, sym_name = "in2_0_prod_lock_0"}> : (index) -> index
    %73 = "aie.lock"(%0) <{init = 0 : i32, lockID = 3 : i32, sym_name = "in2_0_cons_lock_0"}> : (index) -> index
    %74 = "aie.buffer"(%4) <{address = 1280 : i32, sym_name = "in1_0_cons_buff_0"}> : (index) -> memref<16xi32>
    %75 = "aie.buffer"(%4) <{address = 1344 : i32, sym_name = "in1_0_cons_buff_1"}> : (index) -> memref<16xi32>
    %76 = "aie.lock"(%4) <{init = 2 : i32, lockID = 0 : i32, sym_name = "in1_0_cons_prod_lock_0"}> : (index) -> index
    %77 = "aie.lock"(%4) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_0_cons_cons_lock_0"}> : (index) -> index
    %78 = "aie.lock"(%0) <{init = 0 : i32, lockID = 0 : i32, sym_name = "in1_0_prod_lock_0"}> : (index) -> index
    %79 = "aie.lock"(%0) <{init = 0 : i32, lockID = 1 : i32, sym_name = "in1_0_cons_lock_0"}> : (index) -> index
    %80 = "aie.core"(%4) <{stack_size = 1024 : i32}> ({
      %182 = "arith.constant"() <{value = 0 : index}> : () -> index
      %183 = "arith.constant"() <{value = 1 : index}> : () -> index
      %184 = "arith.constant"() <{value = 16 : index}> : () -> index
      %185 = "arith.constant"() <{value = 4294967294 : index}> : () -> index
      %186 = "arith.constant"() <{value = 2 : index}> : () -> index
      "scf.for"(%182, %185, %186) ({
      ^bb0(%arg16: index):
        "aie.use_lock"(%77) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%71) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%66) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%182, %184, %183) ({
        ^bb0(%arg18: index):
          %193 = "memref.load"(%74, %arg18) : (memref<16xi32>, index) -> i32
          %194 = "memref.load"(%68, %arg18) : (memref<16xi32>, index) -> i32
          %195 = "arith.muli"(%193, %194) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%195, %64, %arg18) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%76) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%70) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%67) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%77) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%71) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%66) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%182, %184, %183) ({
        ^bb0(%arg17: index):
          %190 = "memref.load"(%75, %arg17) : (memref<16xi32>, index) -> i32
          %191 = "memref.load"(%69, %arg17) : (memref<16xi32>, index) -> i32
          %192 = "arith.muli"(%190, %191) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%192, %65, %arg17) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%76) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%70) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%67) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%77) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%71) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%66) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "scf.for"(%182, %184, %183) ({
      ^bb0(%arg15: index):
        %187 = "memref.load"(%74, %arg15) : (memref<16xi32>, index) -> i32
        %188 = "memref.load"(%68, %arg15) : (memref<16xi32>, index) -> i32
        %189 = "arith.muli"(%187, %188) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
        "memref.store"(%189, %64, %arg15) : (i32, memref<16xi32>, index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%76) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%70) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%67) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %81 = "aie.core"(%5) <{stack_size = 1024 : i32}> ({
      %168 = "arith.constant"() <{value = 0 : index}> : () -> index
      %169 = "arith.constant"() <{value = 1 : index}> : () -> index
      %170 = "arith.constant"() <{value = 16 : index}> : () -> index
      %171 = "arith.constant"() <{value = 4294967294 : index}> : () -> index
      %172 = "arith.constant"() <{value = 2 : index}> : () -> index
      "scf.for"(%168, %171, %172) ({
      ^bb0(%arg12: index):
        "aie.use_lock"(%59) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%53) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%48) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%168, %170, %169) ({
        ^bb0(%arg14: index):
          %179 = "memref.load"(%56, %arg14) : (memref<16xi32>, index) -> i32
          %180 = "memref.load"(%50, %arg14) : (memref<16xi32>, index) -> i32
          %181 = "arith.muli"(%179, %180) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%181, %46, %arg14) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%58) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%52) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%49) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%59) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%53) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%48) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%168, %170, %169) ({
        ^bb0(%arg13: index):
          %176 = "memref.load"(%57, %arg13) : (memref<16xi32>, index) -> i32
          %177 = "memref.load"(%51, %arg13) : (memref<16xi32>, index) -> i32
          %178 = "arith.muli"(%176, %177) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%178, %47, %arg13) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%58) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%52) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%49) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%59) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%53) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%48) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "scf.for"(%168, %170, %169) ({
      ^bb0(%arg11: index):
        %173 = "memref.load"(%56, %arg11) : (memref<16xi32>, index) -> i32
        %174 = "memref.load"(%50, %arg11) : (memref<16xi32>, index) -> i32
        %175 = "arith.muli"(%173, %174) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
        "memref.store"(%175, %46, %arg11) : (i32, memref<16xi32>, index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%58) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%52) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%49) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %82 = "aie.core"(%6) <{stack_size = 1024 : i32}> ({
      %154 = "arith.constant"() <{value = 0 : index}> : () -> index
      %155 = "arith.constant"() <{value = 1 : index}> : () -> index
      %156 = "arith.constant"() <{value = 16 : index}> : () -> index
      %157 = "arith.constant"() <{value = 4294967294 : index}> : () -> index
      %158 = "arith.constant"() <{value = 2 : index}> : () -> index
      "scf.for"(%154, %157, %158) ({
      ^bb0(%arg8: index):
        "aie.use_lock"(%41) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%35) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%30) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%154, %156, %155) ({
        ^bb0(%arg10: index):
          %165 = "memref.load"(%38, %arg10) : (memref<16xi32>, index) -> i32
          %166 = "memref.load"(%32, %arg10) : (memref<16xi32>, index) -> i32
          %167 = "arith.muli"(%165, %166) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%167, %28, %arg10) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%40) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%34) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%31) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%41) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%35) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%30) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%154, %156, %155) ({
        ^bb0(%arg9: index):
          %162 = "memref.load"(%39, %arg9) : (memref<16xi32>, index) -> i32
          %163 = "memref.load"(%33, %arg9) : (memref<16xi32>, index) -> i32
          %164 = "arith.muli"(%162, %163) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%164, %29, %arg9) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%40) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%34) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%31) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%41) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%35) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%30) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "scf.for"(%154, %156, %155) ({
      ^bb0(%arg7: index):
        %159 = "memref.load"(%38, %arg7) : (memref<16xi32>, index) -> i32
        %160 = "memref.load"(%32, %arg7) : (memref<16xi32>, index) -> i32
        %161 = "arith.muli"(%159, %160) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
        "memref.store"(%161, %28, %arg7) : (i32, memref<16xi32>, index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%40) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%34) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%31) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %83 = "aie.core"(%7) <{stack_size = 1024 : i32}> ({
      %140 = "arith.constant"() <{value = 0 : index}> : () -> index
      %141 = "arith.constant"() <{value = 1 : index}> : () -> index
      %142 = "arith.constant"() <{value = 16 : index}> : () -> index
      %143 = "arith.constant"() <{value = 4294967294 : index}> : () -> index
      %144 = "arith.constant"() <{value = 2 : index}> : () -> index
      "scf.for"(%140, %143, %144) ({
      ^bb0(%arg4: index):
        "aie.use_lock"(%23) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%17) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%12) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%140, %142, %141) ({
        ^bb0(%arg6: index):
          %151 = "memref.load"(%20, %arg6) : (memref<16xi32>, index) -> i32
          %152 = "memref.load"(%14, %arg6) : (memref<16xi32>, index) -> i32
          %153 = "arith.muli"(%151, %152) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%153, %10, %arg6) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%22) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%16) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%13) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%23) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%17) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%12) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
        "scf.for"(%140, %142, %141) ({
        ^bb0(%arg5: index):
          %148 = "memref.load"(%21, %arg5) : (memref<16xi32>, index) -> i32
          %149 = "memref.load"(%15, %arg5) : (memref<16xi32>, index) -> i32
          %150 = "arith.muli"(%148, %149) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
          "memref.store"(%150, %11, %arg5) : (i32, memref<16xi32>, index) -> ()
          "scf.yield"() : () -> ()
        }) : (index, index, index) -> ()
        "aie.use_lock"(%22) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%16) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "aie.use_lock"(%13) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%23) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%17) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%12) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "scf.for"(%140, %142, %141) ({
      ^bb0(%arg3: index):
        %145 = "memref.load"(%20, %arg3) : (memref<16xi32>, index) -> i32
        %146 = "memref.load"(%14, %arg3) : (memref<16xi32>, index) -> i32
        %147 = "arith.muli"(%145, %146) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> i32
        "memref.store"(%147, %10, %arg3) : (i32, memref<16xi32>, index) -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.use_lock"(%22) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%16) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.use_lock"(%13) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.runtime_sequence"() <{sym_name = "sequence"}> ({
    ^bb0(%arg0: memref<64xi32>, %arg1: memref<64xi32>, %arg2: memref<64xi32>):
      %128 = "aiex.dma_configure_task_for"() <{alloc = @in1_0_shim_alloc}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 0 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%128) : (index) -> ()
      %129 = "aiex.dma_configure_task_for"() <{alloc = @in2_0_shim_alloc}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 0 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%129) : (index) -> ()
      %130 = "aiex.dma_configure_task_for"() <{alloc = @in1_1_shim_alloc}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 16 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%130) : (index) -> ()
      %131 = "aiex.dma_configure_task_for"() <{alloc = @in2_1_shim_alloc}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 16 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%131) : (index) -> ()
      %132 = "aiex.dma_configure_task_for"() <{alloc = @in1_2_shim_alloc}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 32 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%132) : (index) -> ()
      %133 = "aiex.dma_configure_task_for"() <{alloc = @in2_2_shim_alloc}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 32 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%133) : (index) -> ()
      %134 = "aiex.dma_configure_task_for"() <{alloc = @in1_3_shim_alloc}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 48 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%134) : (index) -> ()
      %135 = "aiex.dma_configure_task_for"() <{alloc = @in2_3_shim_alloc}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 48 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%135) : (index) -> ()
      %136 = "aiex.dma_configure_task_for"() <{alloc = @out_0_shim_alloc, issue_token = true}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 0 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%136) : (index) -> ()
      %137 = "aiex.dma_configure_task_for"() <{alloc = @out_1_shim_alloc, issue_token = true}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 16 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%137) : (index) -> ()
      %138 = "aiex.dma_configure_task_for"() <{alloc = @out_2_shim_alloc, issue_token = true}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 32 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%138) : (index) -> ()
      %139 = "aiex.dma_configure_task_for"() <{alloc = @out_3_shim_alloc, issue_token = true}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, dimensions = #aie<bd_dim_layout_array[<size = 1, stride = 0>, <size = 1, stride = 0>, <size = 1, stride = 0>, <size = 16, stride = 1>]>, len = 16 : i32, offset = 48 : i32}> : (memref<64xi32>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%139) : (index) -> ()
      "aiex.dma_await_task"(%136) : (index) -> ()
      "aiex.dma_await_task"(%137) : (index) -> ()
      "aiex.dma_await_task"(%138) : (index) -> ()
      "aiex.dma_await_task"(%139) : (index) -> ()
      "aiex.dma_free_task"(%128) : (index) -> ()
      "aiex.dma_free_task"(%129) : (index) -> ()
      "aiex.dma_free_task"(%130) : (index) -> ()
      "aiex.dma_free_task"(%131) : (index) -> ()
      "aiex.dma_free_task"(%132) : (index) -> ()
      "aiex.dma_free_task"(%133) : (index) -> ()
      "aiex.dma_free_task"(%134) : (index) -> ()
      "aiex.dma_free_task"(%135) : (index) -> ()
    }) : () -> ()
    "aie.shim_dma_allocation"(%0) <{channel_dir = 1 : i32, channel_index = 0 : i64, plio = false, sym_name = "in1_0_shim_alloc"}> : (index) -> ()
    %84 = "aie.mem"(%4) ({
      %125 = "aie.dma_start"()[^bb1, ^bb3] <{channel_dir = 0 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb1:  // 2 preds: ^bb0, ^bb2
      "aie.use_lock"(%76) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%74) <{bd_id = 0 : i32, len = 16 : i32, next_bd_id = 1 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%77) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb2] : () -> ()
    ^bb2:  // pred: ^bb1
      "aie.use_lock"(%76) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%75) <{bd_id = 1 : i32, len = 16 : i32, next_bd_id = 0 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%77) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb1] : () -> ()
    ^bb3:  // pred: ^bb0
      %126 = "aie.dma_start"()[^bb4, ^bb6] <{channel_dir = 0 : i32, channel_index = 1 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb4:  // 2 preds: ^bb3, ^bb5
      "aie.use_lock"(%70) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%68) <{bd_id = 2 : i32, len = 16 : i32, next_bd_id = 3 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%71) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb5] : () -> ()
    ^bb5:  // pred: ^bb4
      "aie.use_lock"(%70) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%69) <{bd_id = 3 : i32, len = 16 : i32, next_bd_id = 2 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%71) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb4] : () -> ()
    ^bb6:  // pred: ^bb3
      %127 = "aie.dma_start"()[^bb7, ^bb9] <{channel_dir = 1 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb7:  // 2 preds: ^bb6, ^bb8
      "aie.use_lock"(%67) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%64) <{bd_id = 4 : i32, len = 16 : i32, next_bd_id = 5 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%66) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb8] : () -> ()
    ^bb8:  // pred: ^bb7
      "aie.use_lock"(%67) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%65) <{bd_id = 5 : i32, len = 16 : i32, next_bd_id = 4 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%66) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb7] : () -> ()
    ^bb9:  // pred: ^bb6
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.shim_dma_allocation"(%0) <{channel_dir = 1 : i32, channel_index = 1 : i64, plio = false, sym_name = "in2_0_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%0) <{channel_dir = 0 : i32, channel_index = 0 : i64, plio = false, sym_name = "out_0_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%1) <{channel_dir = 1 : i32, channel_index = 0 : i64, plio = false, sym_name = "in1_1_shim_alloc"}> : (index) -> ()
    %85 = "aie.mem"(%5) ({
      %122 = "aie.dma_start"()[^bb1, ^bb3] <{channel_dir = 0 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb1:  // 2 preds: ^bb0, ^bb2
      "aie.use_lock"(%58) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%56) <{bd_id = 0 : i32, len = 16 : i32, next_bd_id = 1 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%59) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb2] : () -> ()
    ^bb2:  // pred: ^bb1
      "aie.use_lock"(%58) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%57) <{bd_id = 1 : i32, len = 16 : i32, next_bd_id = 0 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%59) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb1] : () -> ()
    ^bb3:  // pred: ^bb0
      %123 = "aie.dma_start"()[^bb4, ^bb6] <{channel_dir = 0 : i32, channel_index = 1 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb4:  // 2 preds: ^bb3, ^bb5
      "aie.use_lock"(%52) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%50) <{bd_id = 2 : i32, len = 16 : i32, next_bd_id = 3 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%53) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb5] : () -> ()
    ^bb5:  // pred: ^bb4
      "aie.use_lock"(%52) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%51) <{bd_id = 3 : i32, len = 16 : i32, next_bd_id = 2 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%53) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb4] : () -> ()
    ^bb6:  // pred: ^bb3
      %124 = "aie.dma_start"()[^bb7, ^bb9] <{channel_dir = 1 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb7:  // 2 preds: ^bb6, ^bb8
      "aie.use_lock"(%49) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%46) <{bd_id = 4 : i32, len = 16 : i32, next_bd_id = 5 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%48) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb8] : () -> ()
    ^bb8:  // pred: ^bb7
      "aie.use_lock"(%49) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%47) <{bd_id = 5 : i32, len = 16 : i32, next_bd_id = 4 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%48) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb7] : () -> ()
    ^bb9:  // pred: ^bb6
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.shim_dma_allocation"(%1) <{channel_dir = 1 : i32, channel_index = 1 : i64, plio = false, sym_name = "in2_1_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%1) <{channel_dir = 0 : i32, channel_index = 0 : i64, plio = false, sym_name = "out_1_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%2) <{channel_dir = 1 : i32, channel_index = 0 : i64, plio = false, sym_name = "in1_2_shim_alloc"}> : (index) -> ()
    %86 = "aie.mem"(%6) ({
      %119 = "aie.dma_start"()[^bb1, ^bb3] <{channel_dir = 0 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb1:  // 2 preds: ^bb0, ^bb2
      "aie.use_lock"(%40) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%38) <{bd_id = 0 : i32, len = 16 : i32, next_bd_id = 1 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%41) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb2] : () -> ()
    ^bb2:  // pred: ^bb1
      "aie.use_lock"(%40) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%39) <{bd_id = 1 : i32, len = 16 : i32, next_bd_id = 0 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%41) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb1] : () -> ()
    ^bb3:  // pred: ^bb0
      %120 = "aie.dma_start"()[^bb4, ^bb6] <{channel_dir = 0 : i32, channel_index = 1 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb4:  // 2 preds: ^bb3, ^bb5
      "aie.use_lock"(%34) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%32) <{bd_id = 2 : i32, len = 16 : i32, next_bd_id = 3 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%35) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb5] : () -> ()
    ^bb5:  // pred: ^bb4
      "aie.use_lock"(%34) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%33) <{bd_id = 3 : i32, len = 16 : i32, next_bd_id = 2 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%35) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb4] : () -> ()
    ^bb6:  // pred: ^bb3
      %121 = "aie.dma_start"()[^bb7, ^bb9] <{channel_dir = 1 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb7:  // 2 preds: ^bb6, ^bb8
      "aie.use_lock"(%31) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%28) <{bd_id = 4 : i32, len = 16 : i32, next_bd_id = 5 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%30) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb8] : () -> ()
    ^bb8:  // pred: ^bb7
      "aie.use_lock"(%31) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%29) <{bd_id = 5 : i32, len = 16 : i32, next_bd_id = 4 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%30) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb7] : () -> ()
    ^bb9:  // pred: ^bb6
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.shim_dma_allocation"(%2) <{channel_dir = 1 : i32, channel_index = 1 : i64, plio = false, sym_name = "in2_2_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%2) <{channel_dir = 0 : i32, channel_index = 0 : i64, plio = false, sym_name = "out_2_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%3) <{channel_dir = 1 : i32, channel_index = 0 : i64, plio = false, sym_name = "in1_3_shim_alloc"}> : (index) -> ()
    %87 = "aie.mem"(%7) ({
      %116 = "aie.dma_start"()[^bb1, ^bb3] <{channel_dir = 0 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb1:  // 2 preds: ^bb0, ^bb2
      "aie.use_lock"(%22) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%20) <{bd_id = 0 : i32, len = 16 : i32, next_bd_id = 1 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%23) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb2] : () -> ()
    ^bb2:  // pred: ^bb1
      "aie.use_lock"(%22) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%21) <{bd_id = 1 : i32, len = 16 : i32, next_bd_id = 0 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%23) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb1] : () -> ()
    ^bb3:  // pred: ^bb0
      %117 = "aie.dma_start"()[^bb4, ^bb6] <{channel_dir = 0 : i32, channel_index = 1 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb4:  // 2 preds: ^bb3, ^bb5
      "aie.use_lock"(%16) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%14) <{bd_id = 2 : i32, len = 16 : i32, next_bd_id = 3 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%17) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb5] : () -> ()
    ^bb5:  // pred: ^bb4
      "aie.use_lock"(%16) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%15) <{bd_id = 3 : i32, len = 16 : i32, next_bd_id = 2 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%17) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb4] : () -> ()
    ^bb6:  // pred: ^bb3
      %118 = "aie.dma_start"()[^bb7, ^bb9] <{channel_dir = 1 : i32, channel_index = 0 : i32, repeat_count = 0 : i32}> : () -> i1
    ^bb7:  // 2 preds: ^bb6, ^bb8
      "aie.use_lock"(%13) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%10) <{bd_id = 4 : i32, len = 16 : i32, next_bd_id = 5 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%12) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb8] : () -> ()
    ^bb8:  // pred: ^bb7
      "aie.use_lock"(%13) <{action = 2 : i32, value = 1 : i32}> : (index) -> ()
      "aie.dma_bd"(%11) <{bd_id = 5 : i32, len = 16 : i32, next_bd_id = 4 : i32, offset = 0 : i32}> : (memref<16xi32>) -> ()
      "aie.use_lock"(%12) <{action = 1 : i32, value = 1 : i32}> : (index) -> ()
      "aie.next_bd"()[^bb7] : () -> ()
    ^bb9:  // pred: ^bb6
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.shim_dma_allocation"(%3) <{channel_dir = 1 : i32, channel_index = 1 : i64, plio = false, sym_name = "in2_3_shim_alloc"}> : (index) -> ()
    "aie.shim_dma_allocation"(%3) <{channel_dir = 0 : i32, channel_index = 0 : i64, plio = false, sym_name = "out_3_shim_alloc"}> : (index) -> ()
    "aie.packet_flow"() <{ID = 15 : i8, keep_pkt_header = true, priority_route = true}> ({
      "aie.packet_source"(%0) <{bundle = 10 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.packet_dest"(%0) <{bundle = 3 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : () -> ()
    "aie.packet_flow"() <{ID = 15 : i8, keep_pkt_header = true, priority_route = true}> ({
      "aie.packet_source"(%1) <{bundle = 10 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.packet_dest"(%1) <{bundle = 3 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : () -> ()
    "aie.packet_flow"() <{ID = 15 : i8, keep_pkt_header = true, priority_route = true}> ({
      "aie.packet_source"(%2) <{bundle = 10 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.packet_dest"(%2) <{bundle = 3 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : () -> ()
    "aie.packet_flow"() <{ID = 15 : i8, keep_pkt_header = true, priority_route = true}> ({
      "aie.packet_source"(%3) <{bundle = 10 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.packet_dest"(%3) <{bundle = 3 : i32, channel = 0 : i32}> : (index) -> ()
      "aie.end"() : () -> ()
    }) : () -> ()
    %88 = "aie.switchbox"(%0) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 3 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 2 : i32, source_bundle = 3 : i32, source_channel = 7 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 2 : i32, source_bundle = 5 : i32, source_channel = 0 : i32}> : () -> ()
      %114 = "aie.amsel"() <{arbiterID = 5 : i8, msel = 3 : i8}> : () -> index
      %115 = "aie.masterset"(%114) <{dest_bundle = 3 : i32, dest_channel = 0 : i32, keep_pkt_header = true}> : (index) -> index
      "aie.packet_rules"() <{source_bundle = 10 : i32, source_channel = 0 : i32}> ({
        "aie.rule"(%114) <{mask = 31 : i8, value = 15 : i8}> : (index) -> ()
        "aie.end"() : () -> ()
      }) : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %89 = "aie.shim_mux"(%0) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 3 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 7 : i32, source_bundle = 1 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 5 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %90 = "aie.tile"() <{col = 0 : i32, row = 1 : i32}> : () -> index
    %91 = "aie.switchbox"(%90) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 2 : i32, source_bundle = 3 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 0 : i32, source_bundle = 5 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %92 = "aie.switchbox"(%4) ({
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 0 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %93 = "aie.switchbox"(%1) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 3 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 5 : i32, source_bundle = 3 : i32, source_channel = 7 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 2 : i32, source_bundle = 5 : i32, source_channel = 2 : i32}> : () -> ()
      %112 = "aie.amsel"() <{arbiterID = 5 : i8, msel = 3 : i8}> : () -> index
      %113 = "aie.masterset"(%112) <{dest_bundle = 3 : i32, dest_channel = 0 : i32, keep_pkt_header = true}> : (index) -> index
      "aie.packet_rules"() <{source_bundle = 10 : i32, source_channel = 0 : i32}> ({
        "aie.rule"(%112) <{mask = 31 : i8, value = 15 : i8}> : (index) -> ()
        "aie.end"() : () -> ()
      }) : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %94 = "aie.shim_mux"(%1) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 3 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 7 : i32, source_bundle = 1 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 5 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %95 = "aie.tile"() <{col = 1 : i32, row = 1 : i32}> : () -> index
    %96 = "aie.switchbox"(%95) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 5 : i32, source_bundle = 3 : i32, source_channel = 5 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 2 : i32, source_bundle = 5 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %97 = "aie.switchbox"(%5) ({
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 5 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 2 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %98 = "aie.switchbox"(%2) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 3 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 5 : i32, source_bundle = 3 : i32, source_channel = 7 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 2 : i32, source_bundle = 5 : i32, source_channel = 1 : i32}> : () -> ()
      %110 = "aie.amsel"() <{arbiterID = 5 : i8, msel = 3 : i8}> : () -> index
      %111 = "aie.masterset"(%110) <{dest_bundle = 3 : i32, dest_channel = 0 : i32, keep_pkt_header = true}> : (index) -> index
      "aie.packet_rules"() <{source_bundle = 10 : i32, source_channel = 0 : i32}> ({
        "aie.rule"(%110) <{mask = 31 : i8, value = 15 : i8}> : (index) -> ()
        "aie.end"() : () -> ()
      }) : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %99 = "aie.shim_mux"(%2) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 3 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 7 : i32, source_bundle = 1 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 5 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %100 = "aie.tile"() <{col = 2 : i32, row = 1 : i32}> : () -> index
    %101 = "aie.switchbox"(%100) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 5 : i32, source_bundle = 3 : i32, source_channel = 5 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 1 : i32, source_bundle = 5 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %102 = "aie.switchbox"(%6) ({
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 5 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 1 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %103 = "aie.switchbox"(%3) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 3 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 5 : i32, source_bundle = 3 : i32, source_channel = 7 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 2 : i32, source_bundle = 5 : i32, source_channel = 1 : i32}> : () -> ()
      %108 = "aie.amsel"() <{arbiterID = 5 : i8, msel = 3 : i8}> : () -> index
      %109 = "aie.masterset"(%108) <{dest_bundle = 3 : i32, dest_channel = 0 : i32, keep_pkt_header = true}> : (index) -> index
      "aie.packet_rules"() <{source_bundle = 10 : i32, source_channel = 0 : i32}> ({
        "aie.rule"(%108) <{mask = 31 : i8, value = 15 : i8}> : (index) -> ()
        "aie.end"() : () -> ()
      }) : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %104 = "aie.shim_mux"(%3) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 3 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 7 : i32, source_bundle = 1 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 5 : i32, source_channel = 2 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %105 = "aie.tile"() <{col = 3 : i32, row = 1 : i32}> : () -> index
    %106 = "aie.switchbox"(%105) ({
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 5 : i32, dest_channel = 5 : i32, source_bundle = 3 : i32, source_channel = 5 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 1 : i32, source_bundle = 5 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %107 = "aie.switchbox"(%7) ({
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 0 : i32, source_bundle = 3 : i32, source_channel = 1 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 1 : i32, dest_channel = 1 : i32, source_bundle = 3 : i32, source_channel = 5 : i32}> : () -> ()
      "aie.connect"() <{dest_bundle = 3 : i32, dest_channel = 1 : i32, source_bundle = 1 : i32, source_channel = 0 : i32}> : () -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.wire"(%89, %88) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%0, %89) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%90, %91) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%90, %91) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%88, %91) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%4, %92) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%4, %92) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%91, %92) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%88, %93) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%94, %93) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%1, %94) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%91, %96) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%95, %96) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%95, %96) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%93, %96) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%92, %97) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%5, %97) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%5, %97) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%96, %97) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%93, %98) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%99, %98) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%2, %99) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%96, %101) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%100, %101) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%100, %101) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%98, %101) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%97, %102) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%6, %102) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%6, %102) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%101, %102) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%98, %103) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%104, %103) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%3, %104) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%101, %106) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%105, %106) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%105, %106) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%103, %106) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.wire"(%102, %107) <{dest_bundle = 4 : i32, source_bundle = 6 : i32}> : (index, index) -> ()
    "aie.wire"(%7, %107) <{dest_bundle = 0 : i32, source_bundle = 0 : i32}> : (index, index) -> ()
    "aie.wire"(%7, %107) <{dest_bundle = 1 : i32, source_bundle = 1 : i32}> : (index, index) -> ()
    "aie.wire"(%106, %107) <{dest_bundle = 3 : i32, source_bundle = 5 : i32}> : (index, index) -> ()
    "aie.end"() : () -> ()
  }) : () -> ()
}) : () -> ()

