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
    cf.br ^bb2(%c1_i32, %c30000000_i64, %3, %c2000000_i32, %c30000000_i64 : i32, i64, i64, i32, i64) {handshake.name = "br0"}
  ^bb2(%4: i32, %5: i64, %6: i64, %7: i32, %8: i64):  // 2 preds: ^bb1, ^bb2
    %c101_i32 = arith.constant {handshake.name = "constant21"} 101 : i32
    %c10000_i64 = arith.constant {handshake.name = "constant22"} 10000 : i64
    %c2_i64 = arith.constant {handshake.name = "constant23"} 2 : i64
    %c0_i32 = arith.constant {handshake.name = "constant24"} 0 : i32
    %c1_i32_0 = arith.constant {handshake.name = "constant25"} 1 : i32
    %c1_i64_1 = arith.constant {handshake.name = "constant26"} 1 : i64
    %c3_i64 = arith.constant {handshake.name = "constant27"} 3 : i64
    %9 = arith.addi %0, %4 {handshake.name = "addi2"} : i32
    %10 = arith.muli %4, %9 {handshake.name = "muli0"} : i32
    %11 = arith.subi %c0_i32, %10 {handshake.name = "subi0"} : i32
    %12 = arith.extsi %11 {handshake.name = "extsi1"} : i32 to i64
    %13 = arith.addi %6, %c2_i64 {handshake.name = "addi3"} : i64
    %14 = arith.muli %8, %12 {handshake.name = "muli1"} : i64
    %15 = arith.addi %14, %13 {handshake.name = "addi4"} : i64
    %16 = arith.shli %15, %c1_i64_1 {handshake.name = "shli1"} : i64
    %17 = arith.shli %15, %c3_i64 {handshake.name = "shli2"} : i64
    %18 = arith.addi %16, %17 {handshake.name = "addi14"} : i64
    %19 = arith.divsi %11, %7 {handshake.name = "divsi0"} : i32
    %20 = arith.extsi %19 {handshake.name = "extsi2"} : i32 to i64
    %21 = arith.addi %13, %20 {handshake.name = "addi5"} : i64
    %22 = arith.muli %21, %18 {handshake.name = "muli3"} : i64
    %23 = arith.muli %5, %22 {handshake.name = "muli4"} : i64
    %24 = arith.cmpi slt, %22, %c10000_i64 {handshake.name = "cmpi1"} : i64
    %25 = arith.addi %4, %c1_i32_0 {handshake.name = "addi6"} : i32
    %26 = arith.trunci %21 {handshake.name = "trunci0"} : i64 to i32
    %27 = arith.cmpi ult, %25, %c101_i32 {handshake.name = "cmpi2"} : i32
    %28 = arith.cmpi sge, %22, %c10000_i64 {handshake.name = "cmpi8"} : i64
    %29 = arith.andi %28, %27 {handshake.name = "andi0"} : i1
    cf.cond_br %29, ^bb2(%25, %23, %13, %26, %18 : i32, i64, i64, i32, i64), ^bb3 {handshake.name = "cond_br1"}
  ^bb3:  // pred: ^bb2
    %30 = llvm.mlir.undef {handshake.name = "mlir.undef0"} : i64
    cf.cond_br %24, ^bb4(%23 : i64), ^bb12(%30 : i64) {handshake.name = "cond_br2"}
  ^bb4(%31: i64):  // pred: ^bb3
    %c32_i64 = arith.constant {handshake.name = "constant28"} 32 : i64
    %c0_i64 = arith.constant {handshake.name = "constant29"} 0 : i64
    %32 = arith.muli %31, %arg1 {handshake.name = "muli5"} : i64
    %33 = arith.subi %c0_i64, %32 {handshake.name = "subi1"} : i64
    %34 = arith.shrui %33, %c32_i64 {handshake.name = "shrui0"} : i64
    %35 = arith.xori %34, %33 {handshake.name = "xori0"} : i64
    %36 = arith.trunci %35 {handshake.name = "trunci1"} : i64 to i32
    cf.br ^bb13(%36 : i32) {handshake.name = "br1"}
  ^bb5:  // pred: ^bb0
    %c2_i32 = arith.constant {handshake.name = "constant30"} 2 : i32
    %c1000_i32 = arith.constant {handshake.name = "constant31"} 1000 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant32"} 0 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant33"} 1 : i32
    %c1_i64_4 = arith.constant {handshake.name = "constant34"} 1 : i64
    %37 = arith.cmpi eq, %0, %c0_i32_2 {handshake.name = "cmpi3"} : i32
    %38 = arith.select %37, %c1000_i32, %c2_i32 {handshake.name = "select1"} : i32
    %39 = arith.extui %38 {handshake.name = "extui0"} : i32 to i64
    %40 = arith.trunci %arg1 {handshake.name = "trunci2"} : i64 to i32
    %41 = arith.subi %c0_i32_2, %40 {handshake.name = "subi2"} : i32
    cf.br ^bb6(%39, %c1_i32_3, %c1_i64_4 : i64, i32, i64) {handshake.name = "br2"}
  ^bb6(%42: i64, %43: i32, %44: i64):  // 2 preds: ^bb5, ^bb11
    %45 = arith.divsi %41, %43 {handshake.name = "divsi1"} : i32
    %46 = arith.extsi %45 {handshake.name = "extsi3"} : i32 to i64
    %47 = arith.muli %44, %46 {handshake.name = "muli6"} : i64
    %48 = arith.cmpi eq, %43, %0 {handshake.name = "cmpi4"} : i32
    cf.cond_br %48, ^bb7, ^bb8 {handshake.name = "cond_br3"}
  ^bb7:  // pred: ^bb6
    %c255_i64 = arith.constant {handshake.name = "constant35"} 255 : i64
    %c1_i32_5 = arith.constant {handshake.name = "constant36"} 1 : i32
    %49 = arith.cmpi sgt, %arg0, %c1_i32_5 {handshake.name = "cmpi5"} : i32
    cf.cond_br %49, ^bb9(%c255_i64, %c1_i32_5 : i64, i32), ^bb10(%c255_i64 : i64) {handshake.name = "cond_br4"}
  ^bb8:  // pred: ^bb6
    %c0_i32_6 = arith.constant {handshake.name = "constant37"} 0 : i32
    %50 = arith.trunci %47 {handshake.name = "trunci3"} : i64 to i32
    %51 = arith.subi %c0_i32_6, %50 {handshake.name = "subi3"} : i32
    %52 = arith.subi %43, %0 {handshake.name = "subi4"} : i32
    %53 = arith.divsi %51, %52 {handshake.name = "divsi2"} : i32
    %54 = arith.extsi %53 {handshake.name = "extsi4"} : i32 to i64
    cf.br ^bb11(%54 : i64) {handshake.name = "br3"}
  ^bb9(%55: i64, %56: i32):  // 2 preds: ^bb7, ^bb9
    %c1_i32_7 = arith.constant {handshake.name = "constant38"} 1 : i32
    %57 = arith.addi %56, %0 {handshake.name = "addi7"} : i32
    %58 = arith.extsi %57 {handshake.name = "extsi5"} : i32 to i64
    %59 = arith.addi %55, %58 {handshake.name = "addi8"} : i64
    %60 = arith.addi %56, %c1_i32_7 {handshake.name = "addi9"} : i32
    %61 = arith.cmpi slt, %60, %arg0 {handshake.name = "cmpi6"} : i32
    cf.cond_br %61, ^bb9(%59, %60 : i64, i32), ^bb10(%59 : i64) {handshake.name = "cond_br5"}
  ^bb10(%62: i64):  // 2 preds: ^bb7, ^bb9
    %c4_i64 = arith.constant {handshake.name = "constant39"} 4 : i64
    %c8_i64 = arith.constant {handshake.name = "constant40"} 8 : i64
    %63 = arith.addi %arg1, %c8_i64 {handshake.name = "addi10"} : i64
    %64 = arith.muli %63, %arg1 {handshake.name = "muli7"} : i64
    %65 = arith.subi %c4_i64, %arg1 {handshake.name = "subi5"} : i64
    %66 = arith.shli %64, %65 {handshake.name = "shli0"} : i64
    %67 = arith.muli %47, %66 {handshake.name = "muli8"} : i64
    %68 = arith.addi %62, %67 {handshake.name = "addi11"} : i64
    cf.br ^bb11(%68 : i64) {handshake.name = "br4"}
  ^bb11(%69: i64):  // 2 preds: ^bb8, ^bb10
    %c101_i32_8 = arith.constant {handshake.name = "constant41"} 101 : i32
    %c1_i32_9 = arith.constant {handshake.name = "constant42"} 1 : i32
    %70 = arith.addi %42, %69 {handshake.name = "addi12"} : i64
    %71 = arith.addi %43, %c1_i32_9 {handshake.name = "addi13"} : i32
    %72 = arith.cmpi ult, %71, %c101_i32_8 {handshake.name = "cmpi7"} : i32
    cf.cond_br %72, ^bb6(%70, %71, %47 : i64, i32, i64), ^bb12(%70 : i64) {handshake.name = "cond_br6"}
  ^bb12(%73: i64):  // 2 preds: ^bb3, ^bb11
    %c32_i64_10 = arith.constant {handshake.name = "constant43"} 32 : i64
    %74 = arith.shrui %73, %c32_i64_10 {handshake.name = "shrui1"} : i64
    %75 = arith.xori %73, %74 {handshake.name = "xori1"} : i64
    %76 = arith.trunci %75 {handshake.name = "trunci4"} : i64 to i32
    cf.br ^bb13(%76 : i32) {handshake.name = "br5"}
  ^bb13(%77: i32):  // 2 preds: ^bb4, ^bb12
    return {handshake.name = "return0"} %77 : i32
  }
}

