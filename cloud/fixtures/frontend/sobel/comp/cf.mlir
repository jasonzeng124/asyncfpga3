module {
  func.func @sobel(%arg0: memref<256xi32>, %arg1: memref<9xi32>, %arg2: memref<9xi32>, %arg3: memref<256xi32>) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c5_i32 = arith.constant 5 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c3_i32 = arith.constant 3 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c255_i32 = arith.constant 255 : i32
    %c15_i32 = arith.constant 15 : i32
    cf.br ^bb1(%c0_i32, %c0_i32 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb12
    cf.br ^bb2(%0, %c0_i32 : i32, i32)
  ^bb2(%2: i32, %3: i32):  // 2 preds: ^bb1, ^bb11
    %4 = arith.cmpi ult, %3, %c5_i32 : i32
    cf.cond_br %4, ^bb4, ^bb3
  ^bb3:  // pred: ^bb2
    %5 = arith.cmpi eq, %3, %c5_i32 : i32
    cf.cond_br %5, ^bb11(%2 : i32), ^bb5
  ^bb4:  // pred: ^bb2
    %6 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %6, ^bb11(%2 : i32), ^bb5
  ^bb5:  // 2 preds: ^bb3, ^bb4
    %7 = arith.extui %3 : i32 to i64
    %8 = arith.index_cast %7 : i64 to index
    %9 = memref.load %arg0[%8] {handshake.name = "load0"} : memref<256xi32>
    %10 = arith.extui %3 : i32 to i64
    %11 = arith.index_cast %10 : i64 to index
    %12 = memref.load %arg0[%11] {handshake.name = "load1"} : memref<256xi32>
    cf.br ^bb6(%c-1_i32, %c0_i32, %c0_i32 : i32, i32, i32)
  ^bb6(%13: i32, %14: i32, %15: i32):  // 2 preds: ^bb5, ^bb9
    %16 = arith.muli %13, %c3_i32 : i32
    %17 = arith.muli %13, %c3_i32 : i32
    cf.br ^bb7(%c-1_i32, %14, %15 : i32, i32, i32)
  ^bb7(%18: i32, %19: i32, %20: i32):  // 2 preds: ^bb6, ^bb8
    %21 = arith.addi %16, %18 : i32
    %22 = arith.addi %21, %c4_i32 : i32
    %23 = arith.extsi %22 : i32 to i64
    %24 = arith.index_cast %23 : i64 to index
    %25 = memref.load %arg2[%24] {handshake.name = "load2"} : memref<9xi32>
    %26 = arith.muli %9, %25 : i32
    %27 = arith.addi %19, %26 : i32
    %28 = arith.addi %17, %18 : i32
    %29 = arith.addi %28, %c4_i32 : i32
    %30 = arith.extsi %29 : i32 to i64
    %31 = arith.index_cast %30 : i64 to index
    %32 = memref.load %arg1[%31] {handshake.name = "load3"} : memref<9xi32>
    %33 = arith.muli %12, %32 : i32
    %34 = arith.addi %20, %33 : i32
    %35 = arith.addi %18, %c1_i32 : i32
    %36 = arith.cmpi ult, %35, %c2_i32 : i32
    cf.cond_br %36, ^bb8, ^bb9(%34, %27 : i32, i32)
  ^bb8:  // pred: ^bb7
    %37 = arith.addi %16, %35 : i32
    %38 = arith.addi %37, %c4_i32 : i32
    %39 = arith.extsi %38 : i32 to i64
    %40 = arith.index_cast %39 : i64 to index
    %41 = memref.load %arg2[%40] {handshake.name = "load4"} : memref<9xi32>
    %42 = arith.muli %9, %41 : i32
    %43 = arith.addi %27, %42 : i32
    %44 = arith.addi %17, %35 : i32
    %45 = arith.addi %44, %c4_i32 : i32
    %46 = arith.extsi %45 : i32 to i64
    %47 = arith.index_cast %46 : i64 to index
    %48 = memref.load %arg1[%47] {handshake.name = "load5"} : memref<9xi32>
    %49 = arith.muli %12, %48 : i32
    %50 = arith.addi %34, %49 : i32
    %51 = arith.addi %18, %c2_i32 : i32
    cf.br ^bb7(%51, %43, %50 : i32, i32, i32)
  ^bb9(%52: i32, %53: i32):  // pred: ^bb7
    %54 = arith.addi %13, %c1_i32 : i32
    %55 = arith.cmpi ne, %54, %c2_i32 : i32
    cf.cond_br %55, ^bb6(%54, %53, %52 : i32, i32, i32), ^bb10(%52, %53 : i32, i32)
  ^bb10(%56: i32, %57: i32):  // pred: ^bb9
    %58 = arith.cmpi sgt, %56, %c255_i32 : i32
    %59 = arith.select %58, %c255_i32, %56 : i32
    %60 = arith.cmpi slt, %59, %c0_i32 : i32
    %61 = arith.select %60, %c0_i32, %59 : i32
    %62 = arith.cmpi sgt, %57, %c255_i32 : i32
    %63 = arith.select %62, %c255_i32, %57 : i32
    %64 = arith.cmpi slt, %63, %c0_i32 : i32
    %65 = arith.select %64, %c0_i32, %63 : i32
    %66 = arith.addi %61, %65 : i32
    %67 = arith.addi %2, %66 : i32
    cf.br ^bb11(%67 : i32)
  ^bb11(%68: i32):  // 3 preds: ^bb3, ^bb4, ^bb10
    %69 = arith.andi %68, %c255_i32 : i32
    %70 = arith.xori %69, %c255_i32 : i32
    %71 = arith.addi %3, %1 : i32
    %72 = arith.extui %71 : i32 to i64
    %73 = arith.index_cast %72 : i64 to index
    memref.store %70, %arg3[%73] {handshake.name = "store6"} : memref<256xi32>
    %74 = arith.addi %3, %c1_i32 : i32
    %75 = arith.cmpi ne, %74, %c15_i32 : i32
    cf.cond_br %75, ^bb2(%68, %74 : i32, i32), ^bb12(%68 : i32)
  ^bb12(%76: i32):  // pred: ^bb11
    %77 = arith.addi %1, %c1_i32 : i32
    %78 = arith.cmpi ne, %77, %c15_i32 : i32
    cf.cond_br %78, ^bb1(%76, %77 : i32, i32), ^bb13(%76 : i32)
  ^bb13(%79: i32):  // pred: ^bb12
    return %79 : i32
  }
}
