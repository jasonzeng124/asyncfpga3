module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %15#0 [%falseResult_3, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10:5 = fork [5] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %eq2s = source {handshake.bb = 1 : ui32, handshake.name = "sourceeq2"} : <>
    %eq2c = constant %eq2s {handshake.bb = 1 : ui32, handshake.name = "constanteq2", value = 2 : i64} : <>, <i64>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %12 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = mux %15#1 [%7, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %21 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i64} : <>, <i64>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %23 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %25 = cmpi eq, %23, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %26 = shrsi %10#3, %22#3 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %27 = shli %10#2, %22#2 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %28 = addi %10#1, %27 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %29 = addi %28, %22#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %30 = select %25[%26, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %32 = addi %14#1, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %33 = cmpi eq, %10#4, %eq2c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %34#3, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %34#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %34#1, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %34#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    sink %trueResult_10 {handshake.name = "sink3"} : <i64>
    %35 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %36 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i64>
    %37:5 = fork [5] %36 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %eq2s_1 = source {handshake.bb = 1 : ui32, handshake.name = "sourceeq2_1"} : <>
    %eq2c_1 = constant %eq2s_1 {handshake.bb = 1 : ui32, handshake.name = "constanteq2_1", value = 2 : i64} : <>, <i64>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %39 = constant %44#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %result_12, %index_13 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink4"} : <i1>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %45 = constant %44#1 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %47 = andi %38, %39 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %48 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %49 = cmpi eq, %47, %48 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i1>
    %50 = shrsi %37#3, %46#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i64>
    %51 = shli %37#2, %46#2 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %52 = addi %37#1, %51 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %53 = addi %52, %46#1 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i64>
    %54 = select %49[%50, %53] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %56 = addi %35, %41 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %57 = cmpi eq, %37#4, %eq2c_1 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i64>
    %58:3 = fork [3] %57 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %58#2, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %58#1, %result_12 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %58#0, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink5"} : <i64>
    %59 = mux %index_21 [%8, %trueResult_4, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>, <>] to <>, <i2>
    sink %result_20 {handshake.name = "sink6"} : <>
    sink %22#0 {handshake.name = "sinkeq2"} : <i64>
    sink %46#0 {handshake.name = "sinkeq2_1"} : <i64>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %59, %0#1 : <i32>, <>
  }
}

