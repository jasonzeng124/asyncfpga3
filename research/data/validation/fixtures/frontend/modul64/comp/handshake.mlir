module {
  handshake.func @modul64(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.channel<i64>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "y", "z", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %1 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i64>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i64>
    %3 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i64>
    %4 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i64>
    %5 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %6 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = mux %index [%2, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %8 = mux %index [%3, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %9 = mux %index [%4, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%5, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 65 : i64} : <>, <i64>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 63 : i64} : <>, <i64>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i64} : <>, <i64>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 64 : i128} : <>, <i128>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i128} : <>, <i128>
    %20 = shrsi %6, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %21 = extui %6 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i64> to <i128>
    %22 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i64> to <i128>
    %23 = shli %21, %17 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i128>
    %24 = ori %23, %22 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i128>
    %25 = shli %24, %19 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i128>
    %26 = shrui %25, %17 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i128>
    %27 = trunci %26 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i128> to <i64>
    %28 = shli %7, %15 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %29 = ori %27, %20 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %30 = cmpi ult, %29, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %31 = subi %27, %9 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %32 = ori %28, %15 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %33 = select %30[%28, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %34 = select %30[%27, %31] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %35 = addi %8, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %36 = cmpi ult, %35, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %trueResult, %falseResult = cond_br %36, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    %trueResult_0, %falseResult_1 = cond_br %36, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %36, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    %trueResult_4, %falseResult_5 = cond_br %36, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %trueResult_6, %falseResult_7 = cond_br %36, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %37 = merge %falseResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %result_8, %index_9 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 32 : i64} : <>, <i64>
    %40 = shrui %37, %39 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %41 = xori %37, %40 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %42 = trunci %41 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %42, %arg3 : <i32>, <>
  }
}

