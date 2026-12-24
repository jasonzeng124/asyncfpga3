module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11 = mux %19#0 [%7, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %15 = mux %19#1 [%falseResult_3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %result, %index = control_merge [%falseResult_1, %18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %28 = addi %12#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %31 = addi %16#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %32 = andi %16#0, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %33:5 = fork [5] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %36 = cmpi eq, %33#4, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %37:3 = fork [3] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %38 = addi %12#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %41 = addi %33#3, %40 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %42 = andi %33#2, %41 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %46 = cmpi eq, %43#3, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %47 = select %37#2[%28, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %48 = select %37#1[%33#1, %43#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %51 = cmpi ne, %33#0, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %52 = andi %51, %46 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %53 = ori %37#0, %52 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %55 = addi %12#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %58 = addi %43#1, %57 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %59 = andi %43#0, %58 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %60:4 = fork [4] %59 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %63 = cmpi eq, %60#3, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %64 = select %54#3[%47, %55] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %65 = select %54#2[%48, %60#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %68 = xori %54#1, %67 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %69 = andi %68, %63 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %70 = ori %54#0, %69 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %72 = addi %12#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %75 = addi %60#1, %74 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %76 = andi %60#0, %75 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %80 = cmpi eq, %77#1, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %81 = select %71#3[%64, %72] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %82 = select %71#2[%65, %77#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %85 = xori %71#1, %84 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %86 = andi %85, %80 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %87 = ori %71#0, %86 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %88:3 = fork [3] %87 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %88#2, %81 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %88#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %88#0, %82 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %89 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %89, %0#1 : <i32>, <>
  }
}

