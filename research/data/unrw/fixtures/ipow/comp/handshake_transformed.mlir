module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = mux %17#0 [%trueResult, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %17#1 [%trueResult_0, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %15 = mux %17#2 [%8, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %20 = constant %19#2 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %24 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %26 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %27 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %28 = cmpi eq, %26, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = muli %16#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = select %28[%16#0, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %32 = muli %10#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %34 = shrsi %12#1, %21#1 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %35:3 = fork [3] %34 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %36 = trunci %35#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %37 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %38 = cmpi sle, %35#2, %25#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %40 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %41 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %42 = cmpi eq, %40, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %43 = muli %31#2, %33#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = select %42[%31#1, %43] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %46 = muli %33#0, %33#1 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %47 = shrsi %35#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %49 = cmpi sle, %48#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %50 = ori %39#1, %49 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %51:5 = fork [5] %50 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %52 = select %39#0[%31#0, %45#1] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %51#4, %52 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %51#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %51#2, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %51#1, %48#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %51#0, %45#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %53 = mux %index_17 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%falseResult_5, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_16 {handshake.name = "sink6"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %53, %0#1 : <i32>, <>
  }
}

