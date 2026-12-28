module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 65535 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = andi %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i32>
    %4 = andi %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "andi1"} : <i32>
    %5 = br %2 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %6 = br %3 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %7 = br %4 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %8 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %9 = mux %index [%5, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %index [%6, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %index [%7, %trueResult_24] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%8, %trueResult_26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12 = cmpi eq, %10, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %12, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %12, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %12, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %12, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %13 = merge %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %14 = merge %falseResult {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %15 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_1]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %16 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 46080 : i32} : <>, <i32>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %22 = shrui %15, %19 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %23 = andi %15, %19 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i32>
    %24 = cmpi eq, %23, %21 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = select %24[%21, %17] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %26 = xori %22, %25 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %27 = addi %14, %19 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %28 = cmpi eq, %26, %13 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %28, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %28, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %28, %13 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %28, %14 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %28, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %29 = merge %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %30 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %31 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_11]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %32 = constant %result_18 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 256 : i32} : <>, <i32>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %35 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %36 = constant %35 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 46080 : i32} : <>, <i32>
    %37 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %38 = constant %37 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %41 = shrui %31, %38 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %42 = andi %31, %38 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i32>
    %43 = cmpi eq, %42, %40 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %44 = select %43[%40, %36] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %45 = xori %41, %44 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %46 = addi %30, %34 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %47 = cmpi ult, %46, %32 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %47, %46 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %47, %45 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %47, %29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %47, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %47, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %48 = mux %index_31 [%trueResult, %trueResult_8, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_0, %trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %48, %arg2 : <i32>, <>
  }
}

