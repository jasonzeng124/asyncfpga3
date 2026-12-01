module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = mux %14#0 [%falseResult_3, %falseResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %13 = mux %14#1 [%7, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %18 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %19 = cmpi eq, %17, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %21 = merge %trueResult_4 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %22 = merge %trueResult_6 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink1"} : <i1>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %25 = shrsi %21, %24 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %26 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %27 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %28 = br %result_10 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <>
    %29 = merge %falseResult_5 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i32>
    %31 = merge %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink2"} : <i1>
    %32 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %35 = shli %30#1, %34#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %36 = addi %30#0, %35 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %37 = addi %36, %34#0 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %38 = br %37 {handshake.bb = 3 : ui32, handshake.name = "br5"} : <i32>
    %39 = br %31 {handshake.bb = 3 : ui32, handshake.name = "br6"} : <i32>
    %40 = br %result_12 {handshake.bb = 3 : ui32, handshake.name = "br7"} : <>
    %41 = mux %44#0 [%26, %38] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 4 : ui32, handshake.name = "fork8"} : <i32>
    %43 = mux %44#1 [%27, %39] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%28, %40]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %44:2 = fork [2] %index_15 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i1>
    %45 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %46 = constant %45 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %47:2 = fork [2] %46 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i32>
    %48 = addi %43, %47#1 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %49 = cmpi eq, %42#1, %47#0 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %50#2, %48 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %50#1, %result_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %50#0, %42#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink3"} : <i32>
    %51 = mux %index_23 [%8, %trueResult_16] {handshake.bb = 5 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%trueResult_0, %trueResult_18]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    sink %result_22 {handshake.name = "sink4"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %51, %0#1 : <i32>, <>
  }
}

