module {
  func.func @countnegative(%arg0: memref<400xi32> {handshake.arg_name = "Array"}, %arg1: memref<4xi32> {handshake.arg_name = "result"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32, %c0_i32, %c0_i32, %c0_i32, %c0_i32 : i32, i32, i32, i32, i32) {handshake.name = "br0"}
  ^bb1(%0: i32, %1: i32, %2: i32, %3: i32, %4: i32):  // 2 preds: ^bb0, ^bb6
    %c0_i32_0 = arith.constant {handshake.name = "constant11"} 0 : i32
    %5 = arith.extui %2 {handshake.name = "extui0"} : i32 to i64
    cf.br ^bb2(%0, %1, %c0_i32_0, %3, %4 : i32, i32, i32, i32, i32) {handshake.name = "br1"}
  ^bb2(%6: i32, %7: i32, %8: i32, %9: i32, %10: i32):  // 2 preds: ^bb1, ^bb5
    %c-1_i32 = arith.constant {handshake.name = "constant12"} -1 : i32
    %c4_i64 = arith.constant {handshake.name = "constant13"} 4 : i64
    %c2_i64 = arith.constant {handshake.name = "constant14"} 2 : i64
    %11 = arith.extui %8 {handshake.name = "extui1"} : i32 to i64
    %12 = arith.shli %5, %c2_i64 {handshake.name = "shli0"} : i64
    %13 = arith.shli %5, %c4_i64 {handshake.name = "shli1"} : i64
    %14 = arith.addi %12, %13 {handshake.name = "addi9"} : i64
    %15 = arith.addi %14, %11 {handshake.name = "addi0"} : i64
    %16 = arith.index_cast %15 {handshake.name = "index_cast0"} : i64 to index
    %17 = memref.load %arg0[%16] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<400xi32>
    %18 = arith.cmpi sgt, %17, %c-1_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %18, ^bb3, ^bb4 {handshake.name = "cond_br0"}
  ^bb3:  // pred: ^bb2
    %c1_i32 = arith.constant {handshake.name = "constant15"} 1 : i32
    %c4_i64_1 = arith.constant {handshake.name = "constant16"} 4 : i64
    %c2_i64_2 = arith.constant {handshake.name = "constant17"} 2 : i64
    %19 = arith.extui %2 {handshake.name = "extui2"} : i32 to i64
    %20 = arith.extui %8 {handshake.name = "extui3"} : i32 to i64
    %21 = arith.shli %19, %c2_i64_2 {handshake.name = "shli2"} : i64
    %22 = arith.shli %19, %c4_i64_1 {handshake.name = "shli3"} : i64
    %23 = arith.addi %21, %22 {handshake.name = "addi10"} : i64
    %24 = arith.addi %23, %20 {handshake.name = "addi1"} : i64
    %25 = arith.index_cast %24 {handshake.name = "index_cast1"} : i64 to index
    %26 = memref.load %arg0[%25] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<400xi32>
    %27 = arith.addi %9, %26 {handshake.name = "addi2"} : i32
    %28 = arith.addi %7, %c1_i32 {handshake.name = "addi3"} : i32
    cf.br ^bb5(%10, %27, %28, %6 : i32, i32, i32, i32) {handshake.name = "br2"}
  ^bb4:  // pred: ^bb2
    %c1_i32_3 = arith.constant {handshake.name = "constant18"} 1 : i32
    %c4_i64_4 = arith.constant {handshake.name = "constant19"} 4 : i64
    %c2_i64_5 = arith.constant {handshake.name = "constant20"} 2 : i64
    %29 = arith.extui %2 {handshake.name = "extui4"} : i32 to i64
    %30 = arith.extui %8 {handshake.name = "extui5"} : i32 to i64
    %31 = arith.shli %29, %c2_i64_5 {handshake.name = "shli4"} : i64
    %32 = arith.shli %29, %c4_i64_4 {handshake.name = "shli5"} : i64
    %33 = arith.addi %31, %32 {handshake.name = "addi11"} : i64
    %34 = arith.addi %33, %30 {handshake.name = "addi4"} : i64
    %35 = arith.index_cast %34 {handshake.name = "index_cast2"} : i64 to index
    %36 = memref.load %arg0[%35] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<400xi32>
    %37 = arith.addi %10, %36 {handshake.name = "addi5"} : i32
    %38 = arith.addi %6, %c1_i32_3 {handshake.name = "addi6"} : i32
    cf.br ^bb5(%37, %9, %7, %38 : i32, i32, i32, i32) {handshake.name = "br3"}
  ^bb5(%39: i32, %40: i32, %41: i32, %42: i32):  // 2 preds: ^bb3, ^bb4
    %c20_i32 = arith.constant {handshake.name = "constant21"} 20 : i32
    %c1_i32_6 = arith.constant {handshake.name = "constant22"} 1 : i32
    %43 = arith.addi %8, %c1_i32_6 {handshake.name = "addi7"} : i32
    %44 = arith.cmpi ult, %43, %c20_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %44, ^bb2(%42, %41, %43, %40, %39 : i32, i32, i32, i32, i32), ^bb6(%39, %40, %41, %42 : i32, i32, i32, i32) {handshake.name = "cond_br1"}
  ^bb6(%45: i32, %46: i32, %47: i32, %48: i32):  // pred: ^bb5
    %c20_i32_7 = arith.constant {handshake.name = "constant23"} 20 : i32
    %c1_i32_8 = arith.constant {handshake.name = "constant24"} 1 : i32
    %49 = arith.addi %2, %c1_i32_8 {handshake.name = "addi8"} : i32
    %50 = arith.cmpi ult, %49, %c20_i32_7 {handshake.name = "cmpi2"} : i32
    cf.cond_br %50, ^bb1(%48, %47, %49, %46, %45 : i32, i32, i32, i32, i32), ^bb7(%45, %46, %47, %48 : i32, i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb7(%51: i32, %52: i32, %53: i32, %54: i32):  // pred: ^bb6
    %c0 = arith.constant {handshake.name = "constant25"} 0 : index
    %c1 = arith.constant {handshake.name = "constant26"} 1 : index
    %c2 = arith.constant {handshake.name = "constant27"} 2 : index
    %c3 = arith.constant {handshake.name = "constant28"} 3 : index
    memref.store %52, %arg1[%c0] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : memref<4xi32>
    memref.store %53, %arg1[%c1] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : memref<4xi32>
    memref.store %51, %arg1[%c2] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : memref<4xi32>
    memref.store %54, %arg1[%c3] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : memref<4xi32>
    return {handshake.name = "return0"}
  }
}

