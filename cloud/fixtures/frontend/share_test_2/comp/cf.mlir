module {
  func.func @share_test_2(%arg0: memref<100xi32>) {
    %c0_i32 = arith.constant 0 : i32
    %c123456_i32 = arith.constant 123456 : i32
    %c456784_i32 = arith.constant 456784 : i32
    %c444444_i32 = arith.constant 444444 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c100_i32 = arith.constant 100 : i32
    cf.br ^bb1(%c0_i32, %c0_i32 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb1
    %2 = arith.extui %0 : i32 to i64
    %3 = arith.index_cast %2 : i64 to index
    %4 = memref.load %arg0[%3] {handshake.name = "load0"} : memref<100xi32>
    %5 = arith.addi %1, %0 : i32
    %6 = arith.addi %5, %c123456_i32 : i32
    %7 = arith.muli %6, %0 : i32
    %8 = arith.muli %7, %c456784_i32 : i32
    %9 = arith.muli %4, %c123456_i32 : i32
    %10 = arith.muli %9, %0 : i32
    %11 = arith.addi %8, %10 : i32
    %12 = arith.muli %4, %c444444_i32 : i32
    %13 = arith.muli %12, %6 : i32
    %14 = arith.addi %11, %13 : i32
    %15 = arith.extui %0 : i32 to i64
    %16 = arith.index_cast %15 : i64 to index
    memref.store %14, %arg0[%16] {handshake.name = "store1"} : memref<100xi32>
    %17 = arith.addi %0, %c1_i32 : i32
    %18 = arith.extui %17 : i32 to i64
    %19 = arith.index_cast %18 : i64 to index
    %20 = memref.load %arg0[%19] {handshake.name = "load2"} : memref<100xi32>
    %21 = arith.addi %6, %17 : i32
    %22 = arith.addi %21, %c123456_i32 : i32
    %23 = arith.muli %22, %17 : i32
    %24 = arith.muli %23, %c456784_i32 : i32
    %25 = arith.muli %20, %c123456_i32 : i32
    %26 = arith.muli %25, %17 : i32
    %27 = arith.addi %24, %26 : i32
    %28 = arith.muli %20, %c444444_i32 : i32
    %29 = arith.muli %28, %22 : i32
    %30 = arith.addi %27, %29 : i32
    %31 = arith.extui %17 : i32 to i64
    %32 = arith.index_cast %31 : i64 to index
    memref.store %30, %arg0[%32] {handshake.name = "store3"} : memref<100xi32>
    %33 = arith.addi %0, %c2_i32 : i32
    %34 = arith.cmpi ult, %33, %c100_i32 : i32
    cf.cond_br %34, ^bb1(%33, %22 : i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    return
  }
}
