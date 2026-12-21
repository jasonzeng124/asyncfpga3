module {
  func.func @expint(%arg0: i32 {handshake.arg_name = "n"}, %arg1: i64 {handshake.arg_name = "x"}) -> i32 {
    %c-1_i32 = arith.constant {handshake.name = "constant0"} -1 : i32
    %c1_i64 = arith.constant {handshake.name = "constant1"} 1 : i64
    %0 = arith.addi %arg0, %c-1_i32 {handshake.name = "addi0"} : i32
    %1 = arith.cmpi sgt, %arg1, %c1_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %1, ^bb1, ^bb5 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c2000000_i32 = arith.constant {handshake.name = "constant18"} 2000000 : i32
    %c30000000_i64 = arith.constant {handshake.name = "constant19"} 30000000 : i64
    %c1_i32 = arith.constant {handshake.name = "constant20"} 1 : i32
    %2 = arith.extsi %arg0 {handshake.name = "extsi0"} : i32 to i64
    %3 = arith.addi %2, %arg1 {handshake.name = "addi1"} : i64
    cf.br ^bb3(%c1_i32, %c30000000_i64, %3, %c2000000_i32, %c30000000_i64 : i32, i64, i64, i32, i64) {handshake.name = "br0"}
  ^bb2(%4: i64, %5: i32, %6: i64, %7: i64, %8: i32):  // pred: ^bb3
    %c101_i32 = arith.constant {handshake.name = "constant21"} 101 : i32
    %9 = arith.cmpi ult, %8, %c101_i32 {handshake.name = "cmpi1"} : i32
    %10 = llvm.mlir.undef {handshake.name = "mlir.undef0"} : i64
    cf.cond_br %9, ^bb3(%8, %7, %6, %5, %4 : i32, i64, i64, i32, i64), ^bb12(%10 : i64) {handshake.name = "cond_br1"}
  ^bb3(%11: i32, %12: i64, %13: i64, %14: i32, %15: i64):  // 2 preds: ^bb1, ^bb2
    %c10000_i64 = arith.constant {handshake.name = "constant22"} 10000 : i64
    %c2_i64 = arith.constant {handshake.name = "constant23"} 2 : i64
    %c0_i32 = arith.constant {handshake.name = "constant24"} 0 : i32
    %c1_i32_0 = arith.constant {handshake.name = "constant25"} 1 : i32
    %c1_i64_1 = arith.constant {handshake.name = "constant26"} 1 : i64
    %c3_i64 = arith.constant {handshake.name = "constant27"} 3 : i64
    %16 = arith.addi %0, %11 {handshake.name = "addi2"} : i32
    %17 = arith.muli %11, %16 {handshake.name = "muli0"} : i32
    %18 = arith.subi %c0_i32, %17 {handshake.name = "subi0"} : i32
    %19 = arith.extsi %18 {handshake.name = "extsi1"} : i32 to i64
    %20 = arith.addi %13, %c2_i64 {handshake.name = "addi3"} : i64
    %21 = arith.muli %15, %19 {handshake.name = "muli1"} : i64
    %22 = arith.addi %21, %20 {handshake.name = "addi4"} : i64
    %23 = arith.shli %22, %c1_i64_1 {handshake.name = "shli1"} : i64
    %24 = arith.shli %22, %c3_i64 {handshake.name = "shli2"} : i64
    %25 = arith.addi %23, %24 {handshake.name = "addi14"} : i64
    %26 = arith.divsi %18, %14 {handshake.name = "divsi0"} : i32
    %27 = arith.extsi %26 {handshake.name = "extsi2"} : i32 to i64
    %28 = arith.addi %20, %27 {handshake.name = "addi5"} : i64
    %29 = arith.muli %28, %25 {handshake.name = "muli3"} : i64
    %30 = arith.muli %12, %29 {handshake.name = "muli4"} : i64
    %31 = arith.cmpi slt, %29, %c10000_i64 {handshake.name = "cmpi2"} : i64
    %32 = arith.addi %11, %c1_i32_0 {handshake.name = "addi6"} : i32
    %33 = arith.trunci %28 {handshake.name = "trunci0"} : i64 to i32
    cf.cond_br %31, ^bb4(%30 : i64), ^bb2(%25, %33, %20, %30, %32 : i64, i32, i64, i64, i32) {handshake.name = "cond_br2"}
  ^bb4(%34: i64):  // pred: ^bb3
    %c32_i64 = arith.constant {handshake.name = "constant28"} 32 : i64
    %c0_i64 = arith.constant {handshake.name = "constant29"} 0 : i64
    %35 = arith.muli %34, %arg1 {handshake.name = "muli5"} : i64
    %36 = arith.subi %c0_i64, %35 {handshake.name = "subi1"} : i64
    %37 = arith.shrui %36, %c32_i64 {handshake.name = "shrui0"} : i64
    %38 = arith.xori %37, %36 {handshake.name = "xori0"} : i64
    %39 = arith.trunci %38 {handshake.name = "trunci1"} : i64 to i32
    cf.br ^bb13(%39 : i32) {handshake.name = "br1"}
  ^bb5:  // pred: ^bb0
    %c2_i32 = arith.constant {handshake.name = "constant30"} 2 : i32
    %c1000_i32 = arith.constant {handshake.name = "constant31"} 1000 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant32"} 0 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant33"} 1 : i32
    %c1_i64_4 = arith.constant {handshake.name = "constant34"} 1 : i64
    %40 = arith.cmpi eq, %0, %c0_i32_2 {handshake.name = "cmpi3"} : i32
    %41 = arith.select %40, %c1000_i32, %c2_i32 {handshake.name = "select0"} : i32
    %42 = arith.extui %41 {handshake.name = "extui0"} : i32 to i64
    %43 = arith.trunci %arg1 {handshake.name = "trunci2"} : i64 to i32
    %44 = arith.subi %c0_i32_2, %43 {handshake.name = "subi2"} : i32
    cf.br ^bb6(%42, %c1_i32_3, %c1_i64_4 : i64, i32, i64) {handshake.name = "br2"}
  ^bb6(%45: i64, %46: i32, %47: i64):  // 2 preds: ^bb5, ^bb11
    %48 = arith.divsi %44, %46 {handshake.name = "divsi1"} : i32
    %49 = arith.extsi %48 {handshake.name = "extsi3"} : i32 to i64
    %50 = arith.muli %47, %49 {handshake.name = "muli6"} : i64
    %51 = arith.cmpi eq, %46, %0 {handshake.name = "cmpi4"} : i32
    cf.cond_br %51, ^bb7, ^bb8 {handshake.name = "cond_br3"}
  ^bb7:  // pred: ^bb6
    %c255_i64 = arith.constant {handshake.name = "constant35"} 255 : i64
    %c1_i32_5 = arith.constant {handshake.name = "constant36"} 1 : i32
    %52 = arith.cmpi sgt, %arg0, %c1_i32_5 {handshake.name = "cmpi5"} : i32
    cf.cond_br %52, ^bb9(%c255_i64, %c1_i32_5 : i64, i32), ^bb10(%c255_i64 : i64) {handshake.name = "cond_br4"}
  ^bb8:  // pred: ^bb6
    %c0_i32_6 = arith.constant {handshake.name = "constant37"} 0 : i32
    %53 = arith.trunci %50 {handshake.name = "trunci3"} : i64 to i32
    %54 = arith.subi %c0_i32_6, %53 {handshake.name = "subi3"} : i32
    %55 = arith.subi %46, %0 {handshake.name = "subi4"} : i32
    %56 = arith.divsi %54, %55 {handshake.name = "divsi2"} : i32
    %57 = arith.extsi %56 {handshake.name = "extsi4"} : i32 to i64
    cf.br ^bb11(%57 : i64) {handshake.name = "br3"}
  ^bb9(%58: i64, %59: i32):  // 2 preds: ^bb7, ^bb9
    %c1_i32_7 = arith.constant {handshake.name = "constant38"} 1 : i32
    %60 = arith.addi %59, %0 {handshake.name = "addi7"} : i32
    %61 = arith.extsi %60 {handshake.name = "extsi5"} : i32 to i64
    %62 = arith.addi %58, %61 {handshake.name = "addi8"} : i64
    %63 = arith.addi %59, %c1_i32_7 {handshake.name = "addi9"} : i32
    %64 = arith.cmpi slt, %63, %arg0 {handshake.name = "cmpi6"} : i32
    cf.cond_br %64, ^bb9(%62, %63 : i64, i32), ^bb10(%62 : i64) {handshake.name = "cond_br5"}
  ^bb10(%65: i64):  // 2 preds: ^bb7, ^bb9
    %c4_i64 = arith.constant {handshake.name = "constant39"} 4 : i64
    %c8_i64 = arith.constant {handshake.name = "constant40"} 8 : i64
    %66 = arith.addi %arg1, %c8_i64 {handshake.name = "addi10"} : i64
    %67 = arith.muli %66, %arg1 {handshake.name = "muli7"} : i64
    %68 = arith.subi %c4_i64, %arg1 {handshake.name = "subi5"} : i64
    %69 = arith.shli %67, %68 {handshake.name = "shli0"} : i64
    %70 = arith.muli %50, %69 {handshake.name = "muli8"} : i64
    %71 = arith.addi %65, %70 {handshake.name = "addi11"} : i64
    cf.br ^bb11(%71 : i64) {handshake.name = "br4"}
  ^bb11(%72: i64):  // 2 preds: ^bb8, ^bb10
    %c1_i32_8 = arith.constant {handshake.name = "constant41"} 1 : i32
    %c101_i32_9 = arith.constant {handshake.name = "constant42"} 101 : i32
    %73 = arith.addi %45, %72 {handshake.name = "addi12"} : i64
    %74 = arith.addi %46, %c1_i32_8 {handshake.name = "addi13"} : i32
    %75 = arith.cmpi ult, %74, %c101_i32_9 {handshake.name = "cmpi7"} : i32
    cf.cond_br %75, ^bb6(%73, %74, %50 : i64, i32, i64), ^bb12(%73 : i64) {handshake.name = "cond_br6"}
  ^bb12(%76: i64):  // 2 preds: ^bb2, ^bb11
    %c32_i64_10 = arith.constant {handshake.name = "constant43"} 32 : i64
    %77 = arith.shrui %76, %c32_i64_10 {handshake.name = "shrui1"} : i64
    %78 = arith.xori %76, %77 {handshake.name = "xori1"} : i64
    %79 = arith.trunci %78 {handshake.name = "trunci4"} : i64 to i32
    cf.br ^bb13(%79 : i32) {handshake.name = "br5"}
  ^bb13(%80: i32):  // 2 preds: ^bb4, ^bb12
    return {handshake.name = "return0"} %80 : i32
  }
}

