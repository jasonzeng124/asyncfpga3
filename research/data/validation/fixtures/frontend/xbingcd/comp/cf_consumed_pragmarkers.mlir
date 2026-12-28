module {
  func.func @xbingcd(%arg0: i64 {handshake.arg_name = "a"}, %arg1: i64 {handshake.arg_name = "b"}) -> i32 {
    %c0_i64 = arith.constant {handshake.name = "constant0"} 0 : i64
    %c1_i64 = arith.constant {handshake.name = "constant1"} 1 : i64
    %0 = arith.cmpi eq, %arg0, %c0_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %0, ^bb2(%c1_i64, %c0_i64 : i64, i64), ^bb1(%arg0, %c0_i64, %c1_i64 : i64, i64, i64) {handshake.name = "cond_br0"}
  ^bb1(%1: i64, %2: i64, %3: i64):  // 2 preds: ^bb0, ^bb1
    %true = arith.constant {handshake.name = "constant4"} true
    %c1_i64_0 = arith.constant {handshake.name = "constant5"} 1 : i64
    %c0_i64_1 = arith.constant {handshake.name = "constant6"} 0 : i64
    %4 = arith.andi %3, %c1_i64_0 {handshake.name = "andi0"} : i64
    %5 = arith.cmpi eq, %4, %c0_i64_1 {handshake.name = "cmpi1"} : i64
    %6 = arith.shrui %3, %c1_i64_0 {handshake.name = "shrui0"} : i64
    %7 = arith.shrui %2, %c1_i64_0 {handshake.name = "shrui1"} : i64
    %8 = arith.xori %3, %arg1 {handshake.name = "xori0"} : i64
    %9 = arith.shrui %8, %c1_i64_0 {handshake.name = "shrui2"} : i64
    %10 = arith.andi %3, %arg1 {handshake.name = "andi1"} : i64
    %11 = arith.addi %9, %10 {handshake.name = "addi0"} : i64
    %12 = arith.shrui %2, %c1_i64_0 {handshake.name = "shrui3"} : i64
    %13 = arith.addi %12, %arg0 {handshake.name = "addi1"} : i64
    %14 = arith.select %5, %6, %11 {handshake.name = "select0"} : i64
    %15 = arith.select %5, %7, %13 {handshake.name = "select1"} : i64
    %16 = arith.shrui %1, %c1_i64_0 {handshake.name = "shrui4"} : i64
    %17 = arith.cmpi eq, %16, %c0_i64_1 {handshake.name = "cmpi2"} : i64
    %18 = arith.andi %14, %c1_i64_0 {handshake.name = "andi2"} : i64
    %19 = arith.cmpi eq, %18, %c0_i64_1 {handshake.name = "cmpi3"} : i64
    %20 = arith.shrui %14, %c1_i64_0 {handshake.name = "shrui5"} : i64
    %21 = arith.shrui %15, %c1_i64_0 {handshake.name = "shrui6"} : i64
    %22 = arith.xori %14, %arg1 {handshake.name = "xori1"} : i64
    %23 = arith.shrui %22, %c1_i64_0 {handshake.name = "shrui7"} : i64
    %24 = arith.andi %14, %arg1 {handshake.name = "andi3"} : i64
    %25 = arith.addi %23, %24 {handshake.name = "addi2"} : i64
    %26 = arith.shrui %15, %c1_i64_0 {handshake.name = "shrui8"} : i64
    %27 = arith.addi %26, %arg0 {handshake.name = "addi3"} : i64
    %28 = arith.select %19, %20, %25 {handshake.name = "select2"} : i64
    %29 = arith.select %19, %21, %27 {handshake.name = "select3"} : i64
    %30 = arith.shrui %16, %c1_i64_0 {handshake.name = "shrui9"} : i64
    %31 = arith.cmpi eq, %30, %c0_i64_1 {handshake.name = "cmpi4"} : i64
    %32 = arith.select %17, %14, %28 {handshake.name = "select4"} : i64
    %33 = arith.select %17, %15, %29 {handshake.name = "select5"} : i64
    %34 = arith.select %17, %16, %30 {handshake.name = "select6"} : i64
    %35 = arith.cmpi ne, %16, %c0_i64_1 {handshake.name = "cmpi9"} : i64
    %36 = arith.andi %35, %31 {handshake.name = "andi8"} : i1
    %37 = arith.ori %17, %36 {handshake.name = "ori0"} : i1
    %38 = arith.andi %28, %c1_i64_0 {handshake.name = "andi4"} : i64
    %39 = arith.cmpi eq, %38, %c0_i64_1 {handshake.name = "cmpi5"} : i64
    %40 = arith.shrui %28, %c1_i64_0 {handshake.name = "shrui10"} : i64
    %41 = arith.shrui %29, %c1_i64_0 {handshake.name = "shrui11"} : i64
    %42 = arith.xori %28, %arg1 {handshake.name = "xori2"} : i64
    %43 = arith.shrui %42, %c1_i64_0 {handshake.name = "shrui12"} : i64
    %44 = arith.andi %28, %arg1 {handshake.name = "andi5"} : i64
    %45 = arith.addi %43, %44 {handshake.name = "addi4"} : i64
    %46 = arith.shrui %29, %c1_i64_0 {handshake.name = "shrui13"} : i64
    %47 = arith.addi %46, %arg0 {handshake.name = "addi5"} : i64
    %48 = arith.select %39, %40, %45 {handshake.name = "select8"} : i64
    %49 = arith.select %39, %41, %47 {handshake.name = "select9"} : i64
    %50 = arith.shrui %30, %c1_i64_0 {handshake.name = "shrui14"} : i64
    %51 = arith.cmpi eq, %50, %c0_i64_1 {handshake.name = "cmpi6"} : i64
    %52 = arith.select %37, %32, %48 {handshake.name = "select10"} : i64
    %53 = arith.select %37, %33, %49 {handshake.name = "select11"} : i64
    %54 = arith.select %37, %34, %50 {handshake.name = "select12"} : i64
    %55 = arith.xori %37, %true {handshake.name = "xori7"} : i1
    %56 = arith.andi %55, %51 {handshake.name = "andi9"} : i1
    %57 = arith.ori %37, %56 {handshake.name = "ori1"} : i1
    %58 = arith.andi %48, %c1_i64_0 {handshake.name = "andi6"} : i64
    %59 = arith.cmpi eq, %58, %c0_i64_1 {handshake.name = "cmpi7"} : i64
    %60 = arith.shrui %48, %c1_i64_0 {handshake.name = "shrui15"} : i64
    %61 = arith.shrui %49, %c1_i64_0 {handshake.name = "shrui16"} : i64
    %62 = arith.xori %48, %arg1 {handshake.name = "xori3"} : i64
    %63 = arith.shrui %62, %c1_i64_0 {handshake.name = "shrui17"} : i64
    %64 = arith.andi %48, %arg1 {handshake.name = "andi7"} : i64
    %65 = arith.addi %63, %64 {handshake.name = "addi6"} : i64
    %66 = arith.shrui %49, %c1_i64_0 {handshake.name = "shrui18"} : i64
    %67 = arith.addi %66, %arg0 {handshake.name = "addi7"} : i64
    %68 = arith.select %59, %60, %65 {handshake.name = "select14"} : i64
    %69 = arith.select %59, %61, %67 {handshake.name = "select15"} : i64
    %70 = arith.shrui %50, %c1_i64_0 {handshake.name = "shrui19"} : i64
    %71 = arith.cmpi eq, %70, %c0_i64_1 {handshake.name = "cmpi8"} : i64
    %72 = arith.select %57, %52, %68 {handshake.name = "select16"} : i64
    %73 = arith.select %57, %53, %69 {handshake.name = "select17"} : i64
    %74 = arith.select %57, %54, %70 {handshake.name = "select18"} : i64
    %75 = arith.xori %57, %true {handshake.name = "xori8"} : i1
    %76 = arith.andi %75, %71 {handshake.name = "andi10"} : i1
    %77 = arith.ori %57, %76 {handshake.name = "ori2"} : i1
    cf.cond_br %77, ^bb2(%72, %73 : i64, i64), ^bb1(%74, %73, %72 : i64, i64, i64) {handshake.name = "cond_br1"}
  ^bb2(%78: i64, %79: i64):  // 2 preds: ^bb0, ^bb1
    %c32_i64 = arith.constant {handshake.name = "constant7"} 32 : i64
    %80 = arith.xori %78, %79 {handshake.name = "xori4"} : i64
    %81 = arith.shrui %80, %c32_i64 {handshake.name = "shrui20"} : i64
    %82 = arith.xori %79, %81 {handshake.name = "xori5"} : i64
    %83 = arith.xori %82, %78 {handshake.name = "xori6"} : i64
    %84 = arith.trunci %83 {handshake.name = "trunci0"} : i64 to i32
    return {handshake.name = "return0"} %84 : i32
  }
}

