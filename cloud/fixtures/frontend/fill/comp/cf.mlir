module {
  func.func @fill(%arg0: memref<32xi32>, %arg1: i32, %arg2: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %c5_i32 = arith.constant 5 : i32
    %c7_i32 = arith.constant 7 : i32
    %c31_i32 = arith.constant 31 : i32
    %c1_i32 = arith.constant 1 : i32
    %false = arith.constant false
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1(%c0_i32, %c3_i32, %arg2, %c0_i32 : i32, i32, i32, i32), ^bb2(%c0_i32, %c0_i32, %false : i32, i32, i1)
  ^bb1(%1: i32, %2: i32, %3: i32, %4: i32):  // 2 preds: ^bb0, ^bb1
    %5 = arith.shli %3, %c5_i32 : i32
    %6 = arith.xori %3, %5 : i32
    %7 = arith.addi %6, %1 : i32
    %8 = arith.extui %2 : i32 to i64
    %9 = arith.index_cast %8 : i64 to index
    memref.store %7, %arg0[%9] {handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "store0"} : memref<32xi32>
    %10 = arith.addi %2, %c7_i32 : i32
    %11 = arith.andi %10, %c31_i32 : i32
    %12 = arith.shrsi %7, %c3_i32 : i32
    %13 = arith.addi %4, %12 : i32
    %14 = arith.addi %1, %c1_i32 : i32
    %15 = arith.cmpi slt, %14, %arg1 : i32
    %16 = arith.shli %7, %c5_i32 : i32
    %17 = arith.xori %7, %16 : i32
    %18 = arith.addi %17, %14 : i32
    %19 = arith.select %15, %11, %2 : i32
    %20 = arith.extui %19 : i32 to i64
    %21 = arith.select %15, %18, %7 : i32
    %22 = arith.index_cast %20 : i64 to index
    memref.store %21, %arg0[%22] {handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "store1"} : memref<32xi32>
    %23 = arith.addi %11, %c7_i32 : i32
    %24 = arith.andi %23, %c31_i32 : i32
    %25 = arith.shrsi %18, %c3_i32 : i32
    %26 = arith.addi %13, %25 : i32
    %27 = arith.addi %14, %c1_i32 : i32
    %28 = arith.cmpi slt, %27, %arg1 : i32
    %29 = arith.select %15, %28, %false : i1
    cf.cond_br %29, ^bb1(%27, %24, %18, %26 : i32, i32, i32, i32), ^bb2(%13, %26, %15 : i32, i32, i1)
  ^bb2(%30: i32, %31: i32, %32: i1):  // 2 preds: ^bb0, ^bb1
    %33 = arith.select %32, %31, %30 : i32
    return %33 : i32
  }
}
