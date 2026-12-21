module {
  handshake.func @prime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i8>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %4 = andi %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i32>
    %5 = cmpi eq, %4, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %5, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %6 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %7 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 3 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 9 : i32} : <>, <i32>
    %10 = cmpi ult, %6, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %10, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %10, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_6, %falseResult_7 = cond_br %10, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %11 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_8, %index_9 = control_merge [%trueResult_0]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %12 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %13 = constant %12 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %14 = cmpi eq, %11, %13 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %15 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %16 = br %result_8 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <>
    %17 = merge %falseResult_25 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %18 = merge %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %19 = muli %18, %18 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %20 = cmpi ugt, %19, %17 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %20, %17 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %20, %result_10 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %20, %18 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %21 = mux %index_19 [%falseResult_7, %falseResult_17] {handshake.bb = 4 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %index_19 [%falseResult_3, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%falseResult_5, %falseResult_15]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %23 = constant %result_18 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %24 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %25 = constant %24 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %28 = divui %22, %21 {handshake.bb = 4 : ui32, handshake.name = "divui0"} : <i32>
    %29 = muli %28, %21 {handshake.bb = 4 : ui32, handshake.name = "muli1"} : <i32>
    %30 = subi %22, %29 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %31 = cmpi eq, %30, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %32 = addi %21, %25 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %31, %23 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %31, %result_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %31, %22 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %31, %32 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %33 = mux %index_29 [%trueResult_2, %trueResult_12] {handshake.bb = 5 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_28, %index_29 = control_merge [%trueResult_4, %trueResult_14]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %34 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %35 = constant %34 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %36 = cmpi ugt, %33, %35 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %37 = br %36 {handshake.bb = 5 : ui32, handshake.name = "br4"} : <i1>
    %38 = br %result_28 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <>
    %39 = mux %index_31 [%15, %trueResult_20, %37] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i2>, [<i1>, <i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%16, %trueResult_22, %38]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %40 = extui %39 {handshake.bb = 6 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %40, %arg1 : <i8>, <>
  }
}

