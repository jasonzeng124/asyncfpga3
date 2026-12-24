module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<101xi32>] %arg2 (%addressResult, %addressResult_12) %result_26 {connectedBlocks = [1 : i32, 3 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %2 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %3 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %4 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%2, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%3, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 101 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %10 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %11 = trunci %10 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%11] %outputs#0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %12 = cmpi eq, %dataResult, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %13 = addi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %14 = cmpi ult, %13, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %15 = cmpi ne, %dataResult, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %16 = andi %15, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %trueResult, %falseResult = cond_br %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %16, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %16, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %16, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %16, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %17 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %18 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %19 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %result_8, %index_9 = control_merge [%falseResult_3]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %20 = constant %result_8 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %23 = select %19[%18, %22] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %24 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %25 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %26 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %27 = br %result_8 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %28 = mux %index_11 [%24, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %index_11 [%25, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %index_11 [%26, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%27, %trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %31 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 101 : i32} : <>, <i32>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %35 = extui %28 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %36 = trunci %35 {handshake.bb = 3 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_12, %dataResult_13 = load[%36] %outputs#1 {handshake.bb = 3 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %37 = cmpi eq, %dataResult_13, %29 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %38 = addi %28, %34 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %39 = cmpi ult, %38, %32 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %40 = cmpi ne, %dataResult_13, %29 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %41 = andi %40, %39 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %41, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %41, %29 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %41, %30 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %41, %result_10 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_22, %falseResult_23 = cond_br %41, %28 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %41, %37 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    %42 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %43 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %44 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i1>
    %result_26, %index_27 = control_merge [%falseResult_21]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %45 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %46 = constant %45 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %47 = select %44[%43, %46] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %48 = cmpi eq, %42, %46 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %49 = select %48[%47, %42] {handshake.bb = 4 : ui32, handshake.name = "select5"} : <i1>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %49, %memEnd, %arg3 : <i32>, <>, <>
  }
}

