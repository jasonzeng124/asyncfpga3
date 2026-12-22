module {
  func.func @countnegative(%arg0: memref<400xi32> {handshake.arg_name = "Array"}, %arg1: memref<4xi32> {handshake.arg_name = "result"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32, %c0_i32, %c0_i32, %c0_i32, %c0_i32 : i32, i32, i32, i32, i32) {handshake.name = "br0"}
  ^bb1(%0: i32, %1: i32, %2: i32, %3: i32, %4: i32):  // 2 preds: ^bb0, ^bb3
    %c0_i32_0 = arith.constant {handshake.name = "constant11"} 0 : i32
    %5 = arith.extui %2 {handshake.name = "extui0"} : i32 to i64
    cf.br ^bb2(%0, %1, %c0_i32_0, %3, %4 : i32, i32, i32, i32, i32) {handshake.name = "br1"}
  ^bb2(%6: i32, %7: i32, %8: i32, %9: i32, %10: i32):  // 2 preds: ^bb1, ^bb2
    %c20_i32 = arith.constant {handshake.name = "constant12"} 20 : i32
    %c1_i32 = arith.constant {handshake.name = "constant13"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant14"} -1 : i32
    %c4_i64 = arith.constant {handshake.name = "constant15"} 4 : i64
    %c2_i64 = arith.constant {handshake.name = "constant16"} 2 : i64
    %11 = arith.extui %8 {handshake.name = "extui1"} : i32 to i64
    %12 = arith.shli %5, %c2_i64 {handshake.name = "shli0"} : i64
    %13 = arith.shli %5, %c4_i64 {handshake.name = "shli1"} : i64
    %14 = arith.addi %12, %13 {handshake.name = "addi7"} : i64
    %15 = arith.addi %14, %11 {handshake.name = "addi0"} : i64
    %16 = arith.index_cast %15 {handshake.name = "index_cast0"} : i64 to index
    %17 = memref.load %arg0[%16] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<400xi32>
    %18 = arith.cmpi sgt, %17, %c-1_i32 {handshake.name = "cmpi0"} : i32
    %19 = arith.addi %9, %17 {handshake.name = "addi1"} : i32
    %20 = arith.addi %7, %c1_i32 {handshake.name = "addi2"} : i32
    %21 = arith.addi %10, %17 {handshake.name = "addi3"} : i32
    %22 = arith.addi %6, %c1_i32 {handshake.name = "addi4"} : i32
    %23 = arith.select %18, %10, %21 {handshake.name = "select0"} : i32
    %24 = arith.select %18, %19, %9 {handshake.name = "select1"} : i32
    %25 = arith.select %18, %20, %7 {handshake.name = "select2"} : i32
    %26 = arith.select %18, %6, %22 {handshake.name = "select3"} : i32
    %27 = arith.addi %8, %c1_i32 {handshake.name = "addi5"} : i32
    %28 = arith.cmpi ult, %27, %c20_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %28, ^bb2(%26, %25, %27, %24, %23 : i32, i32, i32, i32, i32), ^bb3(%23, %24, %25, %26 : i32, i32, i32, i32) {handshake.name = "cond_br0"}
  ^bb3(%29: i32, %30: i32, %31: i32, %32: i32):  // pred: ^bb2
    %c20_i32_1 = arith.constant {handshake.name = "constant17"} 20 : i32
    %c1_i32_2 = arith.constant {handshake.name = "constant18"} 1 : i32
    %33 = arith.addi %2, %c1_i32_2 {handshake.name = "addi6"} : i32
    %34 = arith.cmpi ult, %33, %c20_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %34, ^bb1(%32, %31, %33, %30, %29 : i32, i32, i32, i32, i32), ^bb4(%29, %30, %31, %32 : i32, i32, i32, i32) {handshake.name = "cond_br1"}
  ^bb4(%35: i32, %36: i32, %37: i32, %38: i32):  // pred: ^bb3
    %c0 = arith.constant {handshake.name = "constant19"} 0 : index
    %c1 = arith.constant {handshake.name = "constant20"} 1 : index
    %c2 = arith.constant {handshake.name = "constant21"} 2 : index
    %c3 = arith.constant {handshake.name = "constant22"} 3 : index
    memref.store %36, %arg1[%c0] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : memref<4xi32>
    memref.store %37, %arg1[%c1] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : memref<4xi32>
    memref.store %35, %arg1[%c2] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : memref<4xi32>
    memref.store %38, %arg1[%c3] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : memref<4xi32>
    return {handshake.name = "return0"}
  }
}

