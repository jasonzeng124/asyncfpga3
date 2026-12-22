module {
  handshake.func @prime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i8>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %3 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = andi %2, %3 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i1>
    %7 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %8 = cmpi eq, %6, %7 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i1>
    %9:2 = fork [2] %8 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %9#0, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %9#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %10 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink0"} : <i1>
    %12:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 9 : i32} : <>, <i32>
    %15 = cmpi ult, %11#1, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %16#2, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %17 = trunci %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i4>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i4> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %16#1, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %19 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %16#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_6 {handshake.name = "sink1"} : <i1>
    %20 = extsi %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %22 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_8, %index_9 = control_merge [%trueResult_0]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink2"} : <i1>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %25 = cmpi eq, %22, %24 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %26 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %27 = br %result_8 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <>
    %28 = mux %32#0 [%21, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %29:3 = fork [3] %28 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i32>
    %30 = mux %32#1 [%falseResult_3, %falseResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31:4 = fork [4] %30 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_5, %falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %32:2 = fork [2] %index_11 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %35 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %36 = constant %35 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %37:2 = fork [2] %36 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %38 = divui %31#3, %29#2 {handshake.bb = 3 : ui32, handshake.name = "divui0"} : <i32>
    %39 = muli %38, %29#1 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %40 = subi %31#2, %39 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %42 = cmpi eq, %41#1, %37#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %44 = addi %29#0, %34 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %46 = muli %45#1, %45#2 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %47 = cmpi ugt, %46, %31#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %48 = cmpi ne, %41#0, %37#0 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %49 = andi %48, %47 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %50 = ori %43#1, %49 {handshake.bb = 3 : ui32, handshake.name = "ori0"} : <i1>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %51#3, %31#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %51#2, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink3"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %51#1, %result_10 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %51#0, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink4"} : <i32>
    %52 = merge %trueResult_12 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %53 = merge %trueResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i1>
    %54:3 = fork [3] %53 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %result_20, %index_21 = control_merge [%trueResult_16]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_21 {handshake.name = "sink5"} : <i1>
    %55:2 = fork [2] %result_20 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <>
    %56 = constant %55#1 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %54#2, %52 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink6"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %54#1, %55#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %54#0, %56 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink7"} : <i1>
    %57 = mux %index_29 [%18, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_28, %index_29 = control_merge [%trueResult_4, %trueResult_24]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %58 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %60 = cmpi ugt, %57, %59 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %61 = br %60 {handshake.bb = 5 : ui32, handshake.name = "br4"} : <i1>
    %62 = br %result_28 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <>
    %63 = mux %index_31 [%26, %falseResult_27, %61] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i2>, [<i1>, <i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%27, %falseResult_25, %62]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_30 {handshake.name = "sink8"} : <>
    %64 = extui %63 {handshake.bb = 6 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %64, %0#0 : <i8>, <>
  }
}

