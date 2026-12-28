module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %4 = mux %index [%falseResult_3, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %5 = mux %index [%falseResult, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i64} : <>, <i64>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i64} : <>, <i64>
    %12 = andi %4, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %13 = cmpi eq, %12, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %14 = shrsi %4, %11 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %15 = shli %4, %11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %16 = addi %4, %15 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %17 = addi %16, %11 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %18 = select %13[%14, %17] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %19 = addi %5, %7 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %20 = cmpi eq, %18, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %20, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %20, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %20, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %20, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %21 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %22 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i64>
    %result_12, %index_13 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 0 : i64} : <>, <i64>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %29 = andi %22, %28 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i64>
    %30 = cmpi eq, %29, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i64>
    %31 = shrsi %22, %28 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i64>
    %32 = shli %22, %28 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %33 = addi %22, %32 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %34 = addi %33, %28 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i64>
    %35 = select %30[%31, %34] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %36 = addi %21, %24 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %37 = cmpi eq, %35, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %37, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %37, %result_12 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %37, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %38 = mux %index_21 [%trueResult, %trueResult_4, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %38, %arg1 : <i32>, <>
  }
}

