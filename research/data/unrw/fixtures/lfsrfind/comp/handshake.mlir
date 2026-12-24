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
    %9 = mux %index [%5, %falseResult_3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %index [%6, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %index [%7, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%8, %falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 256 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 46080 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %22 = cmpi eq, %10, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %23 = shrui %10, %19 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %24 = andi %10, %19 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i32>
    %25 = cmpi eq, %24, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26 = select %25[%21, %17] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %27 = xori %23, %26 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %28 = addi %9, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %29 = cmpi eq, %27, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %30 = shrui %27, %19 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %31 = andi %27, %19 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i32>
    %32 = cmpi eq, %31, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %33 = select %32[%21, %17] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %34 = xori %30, %33 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %35 = addi %9, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %36 = cmpi uge, %35, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %37 = ori %22, %29 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %38 = ori %37, %36 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %39 = select %29[%28, %13] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %40 = select %22[%9, %39] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %trueResult, %falseResult = cond_br %38, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %38, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %38, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %38, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %38, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %41 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_8, %index_9 = control_merge [%trueResult_0]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %41, %arg2 : <i32>, <>
  }
}

