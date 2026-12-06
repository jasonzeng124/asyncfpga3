module {
  func.func @fill(%arg0: memref<32xi32> {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "n"}, %arg2: i32 {handshake.arg_name = "x"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c3_i32 = arith.constant {handshake.name = "constant1"} 3 : i32
    %false = arith.constant {handshake.name = "constant6"} false
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1(%c0_i32, %c3_i32, %arg2, %c0_i32 : i32, i32, i32, i32), ^bb2(%c0_i32, %c0_i32, %false : i32, i32, i1) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32, %3: i32, %4: i32):  // 2 preds: ^bb0, ^bb1
    %c1_i32 = arith.constant {handshake.name = "constant8"} 1 : i32
    %c31_i32 = arith.constant {handshake.name = "constant9"} 31 : i32
    %c7_i32 = arith.constant {handshake.name = "constant10"} 7 : i32
    %c5_i32 = arith.constant {handshake.name = "constant11"} 5 : i32
    %c3_i32_0 = arith.constant {handshake.name = "constant12"} 3 : i32
    %c2_i32 = arith.constant {handshake.name = "constant13"} 2 : i32
    %5 = arith.shli %3, %c5_i32 {handshake.name = "shli0"} : i32
    %6 = arith.xori %3, %5 {handshake.name = "xori0"} : i32
    %7 = arith.addi %6, %1 {handshake.name = "addi0"} : i32
    %8 = arith.extui %2 {handshake.name = "extui0"} : i32 to i64
    %9 = arith.index_cast %8 {handshake.name = "index_cast0"} : i64 to index
    memref.store %7, %arg0[%9] {handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : memref<32xi32>
    %10 = arith.addi %2, %c7_i32 {handshake.name = "addi1"} : i32
    %11 = arith.andi %10, %c31_i32 {handshake.name = "andi0"} : i32
    %12 = arith.shrsi %7, %c3_i32_0 {handshake.name = "shrsi0"} : i32
    %13 = arith.addi %4, %12 {handshake.name = "addi2"} : i32
    %14 = arith.addi %1, %c1_i32 {handshake.name = "addi3"} : i32
    %15 = arith.cmpi slt, %14, %arg1 {handshake.name = "cmpi1"} : i32
    %16 = arith.shli %7, %c5_i32 {handshake.name = "shli1"} : i32
    %17 = arith.xori %7, %16 {handshake.name = "xori1"} : i32
    %18 = arith.addi %17, %14 {handshake.name = "addi4"} : i32
    %19 = arith.select %15, %11, %2 {handshake.name = "select0"} : i32
    %20 = arith.extui %19 {handshake.name = "extui1"} : i32 to i64
    %21 = arith.select %15, %18, %7 {handshake.name = "select1"} : i32
    %22 = arith.index_cast %20 {handshake.name = "index_cast1"} : i64 to index
    memref.store %21, %arg0[%22] {handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : memref<32xi32>
    %23 = arith.addi %11, %c7_i32 {handshake.name = "addi5"} : i32
    %24 = arith.andi %23, %c31_i32 {handshake.name = "andi1"} : i32
    %25 = arith.shrsi %18, %c3_i32_0 {handshake.name = "shrsi1"} : i32
    %26 = arith.addi %13, %25 {handshake.name = "addi6"} : i32
    %27 = arith.addi %1, %c2_i32 {handshake.name = "addi7"} : i32
    %28 = arith.cmpi slt, %27, %arg1 {handshake.name = "cmpi2"} : i32
    %29 = arith.andi %15, %28 {handshake.name = "andi2"} : i1
    cf.cond_br %29, ^bb1(%27, %24, %18, %26 : i32, i32, i32, i32), ^bb2(%13, %26, %15 : i32, i32, i1) {handshake.name = "cond_br1"}
  ^bb2(%30: i32, %31: i32, %32: i1):  // 2 preds: ^bb0, ^bb1
    %33 = arith.select %32, %31, %30 {handshake.name = "select3"} : i32
    return {handshake.name = "return0"} %33 : i32
  }
}

