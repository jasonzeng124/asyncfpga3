module {
  func.func @share_test_2(%arg0: memref<100xi32> {handshake.arg_name = "a"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32, %c0_i32 : i32, i32) {handshake.name = "br0"}
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb1
    %c100_i32 = arith.constant {handshake.name = "constant18"} 100 : i32
    %c2_i32 = arith.constant {handshake.name = "constant19"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant20"} 1 : i32
    %c456784_i32 = arith.constant {handshake.name = "constant21"} 456784 : i32
    %c123456_i32 = arith.constant {handshake.name = "constant22"} 123456 : i32
    %c16_i32 = arith.constant {handshake.name = "constant23"} 16 : i32
    %c15_i32 = arith.constant {handshake.name = "constant24"} 15 : i32
    %c14_i32 = arith.constant {handshake.name = "constant25"} 14 : i32
    %c13_i32 = arith.constant {handshake.name = "constant26"} 13 : i32
    %c9_i32 = arith.constant {handshake.name = "constant27"} 9 : i32
    %c6_i32 = arith.constant {handshake.name = "constant28"} 6 : i32
    %c18_i32 = arith.constant {handshake.name = "constant29"} 18 : i32
    %c17_i32 = arith.constant {handshake.name = "constant30"} 17 : i32
    %c11_i32 = arith.constant {handshake.name = "constant31"} 11 : i32
    %c4_i32 = arith.constant {handshake.name = "constant32"} 4 : i32
    %c3_i32 = arith.constant {handshake.name = "constant33"} 3 : i32
    %2 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    %3 = arith.index_cast %2 {handshake.name = "index_cast0"} : i64 to index
    %4 = memref.load %arg0[%3] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<100xi32>
    %5 = arith.addi %1, %0 {handshake.name = "addi0"} : i32
    %6 = arith.addi %5, %c123456_i32 {handshake.name = "addi1"} : i32
    %7 = arith.muli %6, %0 {handshake.name = "muli0"} : i32
    %8 = arith.muli %7, %c456784_i32 {handshake.name = "muli1"} : i32
    %9 = arith.shli %4, %c6_i32 {handshake.name = "shli0"} : i32
    %10 = arith.shli %4, %c9_i32 {handshake.name = "shli1"} : i32
    %11 = arith.shli %4, %c13_i32 {handshake.name = "shli2"} : i32
    %12 = arith.addi %10, %11 {handshake.name = "addi10"} : i32
    %13 = arith.addi %9, %12 {handshake.name = "addi11"} : i32
    %14 = arith.shli %4, %c14_i32 {handshake.name = "shli3"} : i32
    %15 = arith.shli %4, %c15_i32 {handshake.name = "shli4"} : i32
    %16 = arith.shli %4, %c16_i32 {handshake.name = "shli5"} : i32
    %17 = arith.addi %15, %16 {handshake.name = "addi12"} : i32
    %18 = arith.addi %14, %17 {handshake.name = "addi13"} : i32
    %19 = arith.addi %13, %18 {handshake.name = "addi14"} : i32
    %20 = arith.muli %19, %0 {handshake.name = "muli3"} : i32
    %21 = arith.addi %8, %20 {handshake.name = "addi2"} : i32
    %22 = arith.shli %4, %c2_i32 {handshake.name = "shli6"} : i32
    %23 = arith.shli %4, %c3_i32 {handshake.name = "shli7"} : i32
    %24 = arith.addi %22, %23 {handshake.name = "addi15"} : i32
    %25 = arith.shli %4, %c4_i32 {handshake.name = "shli8"} : i32
    %26 = arith.shli %4, %c11_i32 {handshake.name = "shli9"} : i32
    %27 = arith.addi %25, %26 {handshake.name = "addi16"} : i32
    %28 = arith.addi %24, %27 {handshake.name = "addi17"} : i32
    %29 = arith.shli %4, %c14_i32 {handshake.name = "shli10"} : i32
    %30 = arith.shli %4, %c15_i32 {handshake.name = "shli11"} : i32
    %31 = arith.addi %29, %30 {handshake.name = "addi18"} : i32
    %32 = arith.shli %4, %c17_i32 {handshake.name = "shli12"} : i32
    %33 = arith.shli %4, %c18_i32 {handshake.name = "shli13"} : i32
    %34 = arith.addi %32, %33 {handshake.name = "addi19"} : i32
    %35 = arith.addi %31, %34 {handshake.name = "addi20"} : i32
    %36 = arith.addi %28, %35 {handshake.name = "addi21"} : i32
    %37 = arith.muli %36, %6 {handshake.name = "muli5"} : i32
    %38 = arith.addi %21, %37 {handshake.name = "addi3"} : i32
    %39 = arith.extui %0 {handshake.name = "extui1"} : i32 to i64
    %40 = arith.index_cast %39 {handshake.name = "index_cast1"} : i64 to index
    memref.store %38, %arg0[%40] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : memref<100xi32>
    %41 = arith.addi %0, %c1_i32 {handshake.name = "addi4"} : i32
    %42 = arith.extui %41 {handshake.name = "extui2"} : i32 to i64
    %43 = arith.index_cast %42 {handshake.name = "index_cast2"} : i64 to index
    %44 = memref.load %arg0[%43] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<100xi32>
    %45 = arith.addi %6, %41 {handshake.name = "addi5"} : i32
    %46 = arith.addi %45, %c123456_i32 {handshake.name = "addi6"} : i32
    %47 = arith.muli %46, %41 {handshake.name = "muli6"} : i32
    %48 = arith.muli %47, %c456784_i32 {handshake.name = "muli7"} : i32
    %49 = arith.shli %44, %c6_i32 {handshake.name = "shli14"} : i32
    %50 = arith.shli %44, %c9_i32 {handshake.name = "shli15"} : i32
    %51 = arith.shli %44, %c13_i32 {handshake.name = "shli16"} : i32
    %52 = arith.addi %50, %51 {handshake.name = "addi22"} : i32
    %53 = arith.addi %49, %52 {handshake.name = "addi23"} : i32
    %54 = arith.shli %44, %c14_i32 {handshake.name = "shli17"} : i32
    %55 = arith.shli %44, %c15_i32 {handshake.name = "shli18"} : i32
    %56 = arith.shli %44, %c16_i32 {handshake.name = "shli19"} : i32
    %57 = arith.addi %55, %56 {handshake.name = "addi24"} : i32
    %58 = arith.addi %54, %57 {handshake.name = "addi25"} : i32
    %59 = arith.addi %53, %58 {handshake.name = "addi26"} : i32
    %60 = arith.muli %59, %41 {handshake.name = "muli9"} : i32
    %61 = arith.addi %48, %60 {handshake.name = "addi7"} : i32
    %62 = arith.shli %44, %c2_i32 {handshake.name = "shli20"} : i32
    %63 = arith.shli %44, %c3_i32 {handshake.name = "shli21"} : i32
    %64 = arith.addi %62, %63 {handshake.name = "addi27"} : i32
    %65 = arith.shli %44, %c4_i32 {handshake.name = "shli22"} : i32
    %66 = arith.shli %44, %c11_i32 {handshake.name = "shli23"} : i32
    %67 = arith.addi %65, %66 {handshake.name = "addi28"} : i32
    %68 = arith.addi %64, %67 {handshake.name = "addi29"} : i32
    %69 = arith.shli %44, %c14_i32 {handshake.name = "shli24"} : i32
    %70 = arith.shli %44, %c15_i32 {handshake.name = "shli25"} : i32
    %71 = arith.addi %69, %70 {handshake.name = "addi30"} : i32
    %72 = arith.shli %44, %c17_i32 {handshake.name = "shli26"} : i32
    %73 = arith.shli %44, %c18_i32 {handshake.name = "shli27"} : i32
    %74 = arith.addi %72, %73 {handshake.name = "addi31"} : i32
    %75 = arith.addi %71, %74 {handshake.name = "addi32"} : i32
    %76 = arith.addi %68, %75 {handshake.name = "addi33"} : i32
    %77 = arith.muli %76, %46 {handshake.name = "muli11"} : i32
    %78 = arith.addi %61, %77 {handshake.name = "addi8"} : i32
    %79 = arith.extui %41 {handshake.name = "extui3"} : i32 to i64
    %80 = arith.index_cast %79 {handshake.name = "index_cast3"} : i64 to index
    memref.store %78, %arg0[%80] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : memref<100xi32>
    %81 = arith.addi %0, %c2_i32 {handshake.name = "addi9"} : i32
    %82 = arith.cmpi ult, %81, %c100_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %82, ^bb1(%81, %46 : i32, i32), ^bb2 {handshake.name = "cond_br0"}
  ^bb2:  // pred: ^bb1
    return {handshake.name = "return0"}
  }
}

