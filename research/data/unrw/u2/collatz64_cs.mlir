module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %13 = mux %15#1 [%7, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = false} : <>, <i1>
    %28 = cmpi eq, %26, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs1_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %cs1_6c = constant %cs1_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i64} : <>, <i64>
    %29 = shrsi %10#3, %cs1_6c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i64} : <>, <i64>
    %30 = shli %10#2, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %31 = addi %10#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i64} : <>, <i64>
    %32 = addi %31, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %33 = select %28[%29, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %eq2s = source {handshake.bb = 1 : ui32, handshake.name = "sourceeq2"} : <>
    %eq2c = constant %eq2s {handshake.bb = 1 : ui32, handshake.name = "constanteq2", value = 2 : i64} : <>, <i64>
    %35 = trunci %34#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %36 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %37 = addi %14#1, %19 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i64} : <>, <i64>
    %38 = cmpi eq, %34#4, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %40 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %41 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %42 = cmpi eq, %40, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i64} : <>, <i64>
    %43 = shrsi %34#3, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i64} : <>, <i64>
    %44 = shli %34#2, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %45 = addi %34#1, %44 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i64} : <>, <i64>
    %46 = addi %45, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %47 = select %42[%43, %46] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %49 = addi %14#0, %17 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %51 = cmpi eq, %34#5, %eq2c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %52 = ori %39#1, %51 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %54 = select %39#0[%37, %50#1] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %53#3, %54 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %53#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %53#1, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink2"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %53#0, %50#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink3"} : <i32>
    %55 = mux %index_13 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_12 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %55, %0#1 : <i32>, <>
  }
}

