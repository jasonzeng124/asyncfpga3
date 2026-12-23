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
    %9 = mux %17#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %17#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %16 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <>
    %result, %index = control_merge [%falseResult_1, %16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %29 = addi %15#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %30 = buffer %15#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %31 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %32 = andi %30, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %33:5 = fork [5] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %36 = cmpi eq, %33#4, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %38:3 = fork [3] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %39 = addi %12#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %42 = buffer %33#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %43 = addi %42, %41 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %44 = buffer %33#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %45 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %46 = andi %44, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %50 = buffer %47#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %51 = cmpi eq, %50, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %52 = buffer %38#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %53 = select %52[%26, %39] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %54 = select %38#1[%33#1, %47#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %57 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %58 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %59 = cmpi ne, %58, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %60 = andi %59, %51 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %61 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %62 = ori %61, %60 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %65 = addi %12#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %68 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %70 = addi %69, %67 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %71 = buffer %47#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %72 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %73 = andi %72, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %77 = buffer %74#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %78 = cmpi eq, %77, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %79 = buffer %64#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %80 = select %79[%53, %65] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %81 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %82 = select %64#2[%81, %74#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %85 = xori %64#1, %84 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %86 = andi %85, %78 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %87 = ori %64#0, %86 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %91 = addi %12#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %94 = addi %74#1, %93 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %95 = andi %74#0, %94 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %98:2 = fork [2] %97 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %101 = cmpi eq, %98#1, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %102 = select %90#3[%80, %91] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %103 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %104 = select %90#2[%103, %98#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %107 = xori %90#1, %106 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %108 = andi %107, %101 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %109 = ori %90#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %110:3 = fork [3] %109 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %110#2, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %111 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %110#1, %112 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %113 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %110#0, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %114 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %114, %0#1 : <i32>, <>
  }
}

