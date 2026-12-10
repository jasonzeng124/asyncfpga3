module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %4 = mux %index [%falseResult_3, %falseResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%falseResult, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %10 = andi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %11 = cmpi eq, %10, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %11, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %11, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %11, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %12 = merge %trueResult_4 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %13 = merge %trueResult_6 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %14 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %15 = constant %14 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %16 = shrsi %12, %15 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %17 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %18 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %19 = br %result_10 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <>
    %20 = merge %falseResult_5 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %21 = merge %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %22 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %24 = shli %20, %23 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %25 = addi %20, %24 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %26 = addi %25, %23 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %27 = br %26 {handshake.bb = 3 : ui32, handshake.name = "br5"} : <i32>
    %28 = br %21 {handshake.bb = 3 : ui32, handshake.name = "br6"} : <i32>
    %29 = br %result_12 {handshake.bb = 3 : ui32, handshake.name = "br7"} : <>
    %30 = mux %index_15 [%17, %27] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_15 [%18, %28] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%19, %29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %32 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %33 = constant %32 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %34 = addi %31, %33 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %35 = cmpi eq, %30, %33 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %35, %34 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %35, %result_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %35, %30 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %36 = mux %index_23 [%trueResult, %trueResult_16] {handshake.bb = 5 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%trueResult_0, %trueResult_18]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %36, %arg1 : <i32>, <>
  }
}

