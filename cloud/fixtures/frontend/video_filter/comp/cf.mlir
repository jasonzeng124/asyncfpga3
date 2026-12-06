module {
  func.func @video_filter(%arg0: i32, %arg1: i32, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>) {
    %c0_i32 = arith.constant 0 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c30_i32 = arith.constant 30 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb3
    %1 = arith.extui %0 : i32 to i64
    %2 = arith.extui %0 : i32 to i64
    %3 = arith.extui %0 : i32 to i64
    %4 = arith.extui %0 : i32 to i64
    %5 = arith.extui %0 : i32 to i64
    %6 = arith.extui %0 : i32 to i64
    cf.br ^bb2(%c0_i32 : i32)
  ^bb2(%7: i32):  // 2 preds: ^bb1, ^bb2
    %8 = arith.extui %7 : i32 to i64
    %c30_i64 = arith.constant 30 : i64
    %9 = arith.muli %1, %c30_i64 : i64
    %10 = arith.addi %9, %8 : i64
    %11 = arith.index_cast %10 : i64 to index
    %12 = memref.load %arg2[%11] {handshake.name = "load0"} : memref<900xi32>
    %13 = arith.subi %12, %arg0 : i32
    %14 = arith.muli %13, %arg1 : i32
    %15 = arith.shrsi %14, %c4_i32 : i32
    %16 = arith.extui %7 : i32 to i64
    %c30_i64_0 = arith.constant 30 : i64
    %17 = arith.muli %2, %c30_i64_0 : i64
    %18 = arith.addi %17, %16 : i64
    %19 = arith.index_cast %18 : i64 to index
    memref.store %15, %arg2[%19] {handshake.name = "store1"} : memref<900xi32>
    %20 = arith.extui %7 : i32 to i64
    %c30_i64_1 = arith.constant 30 : i64
    %21 = arith.muli %3, %c30_i64_1 : i64
    %22 = arith.addi %21, %20 : i64
    %23 = arith.index_cast %22 : i64 to index
    %24 = memref.load %arg4[%23] {handshake.name = "load2"} : memref<900xi32>
    %25 = arith.subi %24, %arg0 : i32
    %26 = arith.muli %25, %arg1 : i32
    %27 = arith.shrsi %26, %c4_i32 : i32
    %28 = arith.extui %7 : i32 to i64
    %c30_i64_2 = arith.constant 30 : i64
    %29 = arith.muli %4, %c30_i64_2 : i64
    %30 = arith.addi %29, %28 : i64
    %31 = arith.index_cast %30 : i64 to index
    memref.store %27, %arg4[%31] {handshake.name = "store3"} : memref<900xi32>
    %32 = arith.extui %7 : i32 to i64
    %c30_i64_3 = arith.constant 30 : i64
    %33 = arith.muli %5, %c30_i64_3 : i64
    %34 = arith.addi %33, %32 : i64
    %35 = arith.index_cast %34 : i64 to index
    %36 = memref.load %arg3[%35] {handshake.name = "load4"} : memref<900xi32>
    %37 = arith.subi %36, %arg0 : i32
    %38 = arith.muli %37, %arg1 : i32
    %39 = arith.shrsi %38, %c4_i32 : i32
    %40 = arith.extui %7 : i32 to i64
    %c30_i64_4 = arith.constant 30 : i64
    %41 = arith.muli %6, %c30_i64_4 : i64
    %42 = arith.addi %41, %40 : i64
    %43 = arith.index_cast %42 : i64 to index
    memref.store %39, %arg3[%43] {handshake.name = "store5"} : memref<900xi32>
    %44 = arith.addi %7, %c1_i32 : i32
    %45 = arith.extui %44 : i32 to i64
    %c30_i64_5 = arith.constant 30 : i64
    %46 = arith.muli %1, %c30_i64_5 : i64
    %47 = arith.addi %46, %45 : i64
    %48 = arith.index_cast %47 : i64 to index
    %49 = memref.load %arg2[%48] {handshake.name = "load6"} : memref<900xi32>
    %50 = arith.subi %49, %arg0 : i32
    %51 = arith.muli %50, %arg1 : i32
    %52 = arith.shrsi %51, %c4_i32 : i32
    %53 = arith.extui %44 : i32 to i64
    %c30_i64_6 = arith.constant 30 : i64
    %54 = arith.muli %2, %c30_i64_6 : i64
    %55 = arith.addi %54, %53 : i64
    %56 = arith.index_cast %55 : i64 to index
    memref.store %52, %arg2[%56] {handshake.name = "store7"} : memref<900xi32>
    %57 = arith.extui %44 : i32 to i64
    %c30_i64_7 = arith.constant 30 : i64
    %58 = arith.muli %3, %c30_i64_7 : i64
    %59 = arith.addi %58, %57 : i64
    %60 = arith.index_cast %59 : i64 to index
    %61 = memref.load %arg4[%60] {handshake.name = "load8"} : memref<900xi32>
    %62 = arith.subi %61, %arg0 : i32
    %63 = arith.muli %62, %arg1 : i32
    %64 = arith.shrsi %63, %c4_i32 : i32
    %65 = arith.extui %44 : i32 to i64
    %c30_i64_8 = arith.constant 30 : i64
    %66 = arith.muli %4, %c30_i64_8 : i64
    %67 = arith.addi %66, %65 : i64
    %68 = arith.index_cast %67 : i64 to index
    memref.store %64, %arg4[%68] {handshake.name = "store9"} : memref<900xi32>
    %69 = arith.extui %44 : i32 to i64
    %c30_i64_9 = arith.constant 30 : i64
    %70 = arith.muli %5, %c30_i64_9 : i64
    %71 = arith.addi %70, %69 : i64
    %72 = arith.index_cast %71 : i64 to index
    %73 = memref.load %arg3[%72] {handshake.name = "load10"} : memref<900xi32>
    %74 = arith.subi %73, %arg0 : i32
    %75 = arith.muli %74, %arg1 : i32
    %76 = arith.shrsi %75, %c4_i32 : i32
    %77 = arith.extui %44 : i32 to i64
    %c30_i64_10 = arith.constant 30 : i64
    %78 = arith.muli %6, %c30_i64_10 : i64
    %79 = arith.addi %78, %77 : i64
    %80 = arith.index_cast %79 : i64 to index
    memref.store %76, %arg3[%80] {handshake.name = "store11"} : memref<900xi32>
    %81 = arith.addi %7, %c2_i32 : i32
    %82 = arith.cmpi ult, %81, %c30_i32 : i32
    cf.cond_br %82, ^bb2(%81 : i32), ^bb3
  ^bb3:  // pred: ^bb2
    %83 = arith.addi %0, %c1_i32 : i32
    %84 = arith.cmpi ne, %83, %c30_i32 : i32
    cf.cond_br %84, ^bb1(%83 : i32), ^bb4
  ^bb4:  // pred: ^bb3
    return
  }
}
