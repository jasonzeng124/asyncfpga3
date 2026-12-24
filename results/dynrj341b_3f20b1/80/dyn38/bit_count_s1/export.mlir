module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %17#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %17#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %26 = addi %12#3, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %29 = addi %16#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %30 = andi %16#0, %29 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %32:5 = fork [5] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %35 = cmpi eq, %32#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %36:3 = fork [3] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %37 = addi %12#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %40 = addi %32#3, %39 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %41 = andi %32#2, %40 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %45 = cmpi eq, %42#3, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %46 = select %36#2[%26, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = select %36#1[%32#1, %42#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %50 = cmpi ne, %32#0, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %51 = andi %50, %45 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %52 = ori %36#0, %51 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %54 = addi %12#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %57 = addi %42#1, %56 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %58 = andi %42#0, %57 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %62 = cmpi eq, %59#3, %61 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %63 = select %53#3[%46, %54] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %64 = select %53#2[%47, %59#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %67 = xori %53#1, %66 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %68 = andi %67, %62 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %69 = ori %53#0, %68 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %71 = addi %12#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %74 = addi %59#1, %73 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %75 = andi %59#0, %74 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %79 = cmpi eq, %76#1, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %80 = select %70#3[%63, %71] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %81 = select %70#2[%64, %76#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %84 = xori %70#1, %83 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %85 = andi %84, %79 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %86 = ori %70#0, %85 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %87:3 = fork [3] %86 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %87#2, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %88 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %87#1, %88 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %87#0, %81 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %89 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %89, %0#1 : <i32>, <>
  }
}

