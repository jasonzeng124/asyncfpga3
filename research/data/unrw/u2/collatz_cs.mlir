module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = mux %15#1 [%7, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %24 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = false} : <>, <i1>
    %26 = cmpi eq, %24, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs1_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %cs1_7c = constant %cs1_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %27 = shrsi %10#3, %cs1_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %cs1_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %cs1_6c = constant %cs1_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %28 = shli %10#2, %cs1_6c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %29 = addi %10#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %30 = addi %29, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31 = select %26[%27, %30] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %32:6 = fork [6] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %eq2s = source {handshake.bb = 1 : ui32, handshake.name = "sourceeq2"} : <>
    %eq2c = constant %eq2s {handshake.bb = 1 : ui32, handshake.name = "constanteq2", value = 2 : i32} : <>, <i32>
    %33 = trunci %32#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %34 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %35 = addi %14#1, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %36 = cmpi eq, %32#4, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %38 = andi %33, %34 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %39 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %40 = cmpi eq, %38, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %41 = shrsi %32#3, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %42 = shli %32#2, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %43 = addi %32#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %44 = addi %43, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %45 = select %40[%41, %44] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %47 = addi %14#0, %17 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %49 = cmpi eq, %32#5, %eq2c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %50 = ori %37#1, %49 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %52 = select %37#0[%35, %48#1] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %51#3, %52 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %51#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %51#1, %45 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %51#0, %48#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink3"} : <i32>
    %53 = mux %index_13 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_12 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %53, %0#1 : <i32>, <>
  }
}

