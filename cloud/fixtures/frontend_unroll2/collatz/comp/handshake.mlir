module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %4 = mux %index [%falseResult_3, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%falseResult, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %10 = andi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %11 = cmpi eq, %10, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %12 = shrsi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %13 = shli %4, %9 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %14 = addi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %15 = addi %14, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = select %11[%12, %15] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %17 = addi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %18 = cmpi eq, %16, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %18, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %18, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %18, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %18, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %19 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %20 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %27 = andi %20, %26 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i32>
    %28 = cmpi eq, %27, %24 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %29 = shrsi %20, %26 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %30 = shli %20, %26 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %31 = addi %20, %30 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %32 = addi %31, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %33 = select %28[%29, %32] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %34 = addi %19, %22 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %35 = cmpi eq, %33, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %35, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %35, %result_12 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %35, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %36 = mux %index_21 [%trueResult, %trueResult_4, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %36, %arg1 : <i32>, <>
  }
}

