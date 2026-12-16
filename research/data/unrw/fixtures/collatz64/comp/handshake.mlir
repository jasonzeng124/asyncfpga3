module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %4 = mux %index [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %5 = mux %index [%falseResult, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i64} : <>, <i64>
    %14 = andi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %15 = cmpi eq, %14, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %16 = shrsi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %17 = shli %4, %13 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %18 = addi %4, %17 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %19 = addi %18, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %20 = select %15[%16, %19] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %21 = addi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %22 = cmpi eq, %20, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %23 = andi %20, %13 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %24 = cmpi eq, %23, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %25 = shrsi %20, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %26 = shli %20, %13 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %27 = addi %20, %26 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %28 = addi %27, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %29 = select %24[%25, %28] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %30 = addi %5, %7 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %31 = cmpi eq, %29, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %32 = ori %22, %31 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %33 = select %22[%21, %30] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %32, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %32, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %32, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %32, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %34 = mux %index_13 [%trueResult, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %34, %arg1 : <i32>, <>
  }
}

