module {
  handshake.func @modul64(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.channel<i64>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "y", "z", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i64>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i64>
    %3 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %4 = br %3 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %6 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i64>
    %7 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %8 = mux %17#1 [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i64>
    %10 = mux %17#2 [%2, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %12 = mux %17#0 [%5, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i7>, <i7>] to <i7>
    %13 = extui %12 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %14 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i8} : <>, <i8>
    %15 = mux %17#3 [%6, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %result, %index = control_merge [%7, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 63 : i64} : <>, <i64>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i64} : <>, <i64>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 64 : i128} : <>, <i128>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i128>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i128} : <>, <i128>
    %30 = shrsi %9#1, %20 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %31 = extui %9#0 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i64> to <i128>
    %32 = extui %11#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i64> to <i128>
    %33 = shli %31, %27#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i128>
    %34 = ori %33, %32 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i128>
    %35 = shli %34, %29 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i128>
    %36 = shrui %35, %27#0 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i128>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i128> to <i64>
    %38:3 = fork [3] %37 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %39 = shli %11#0, %24#1 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = ori %38#2, %30 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %42 = cmpi ult, %41, %16#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %44 = subi %38#1, %16#1 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %45 = ori %40#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %46 = select %43#1[%40#0, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %47 = select %43#0[%38#0, %44] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %48 = addi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i8>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i8>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i7>
    %51 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 65 : i8} : <>, <i8>
    %52 = cmpi ult, %49#1, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i8>
    %53:5 = fork [5] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult, %falseResult = cond_br %53#1, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    %trueResult_0, %falseResult_1 = cond_br %53#2, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    sink %falseResult_1 {handshake.name = "sink0"} : <i64>
    %trueResult_2, %falseResult_3 = cond_br %53#0, %50 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i7>
    sink %falseResult_3 {handshake.name = "sink1"} : <i7>
    %trueResult_4, %falseResult_5 = cond_br %53#3, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult_5 {handshake.name = "sink2"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %53#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %54 = merge %falseResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 32 : i64} : <>, <i64>
    %58 = shrui %55#1, %57 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %59 = xori %55#0, %58 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %60 = trunci %59 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %60, %0#1 : <i32>, <>
  }
}

