module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:6 = fork [6] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%35, %addressResult, %dataResult, %addressResult_10, %dataResult_11) %result_28 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %2 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %4 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:6 = fork [6] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <i32>
    %12 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %13 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i5>
    %trueResult_2, %falseResult_3 = cond_br %6#5, %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %6#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %6#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %6#2, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink3"} : <i1>
    %15 = mux %32#1 [%11#0, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %19 = mux %32#0 [%14, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i5>
    %23 = mux %32#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = buffer %32#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %27 = mux %26 [%11#1, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %32#4 [%trueResult_4, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %32:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %33 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <>
    %35 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = 5 : i32} : <>, <i32>
    %44 = shli %25#1, %43 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %45 = xori %25#0, %44 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %47 = addi %46, %18#2 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %49:5 = fork [5] %48 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %50 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i5>
    %addressResult, %dataResult = store[%50] %49#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i5>, <i32>, <i5>, <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 7 : i5} : <>, <i5>
    %53 = addi %22#0, %52 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i5>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = -1 : i5} : <>, <i5>
    %56 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i5>
    %57 = andi %56, %55 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i5>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i5>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 3 : i32} : <>, <i32>
    %62 = shrsi %49#4, %61 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %63 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %65 = addi %64, %62 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %68 = addi %18#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %71 = cmpi slt, %70#1, %31#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = 5 : i32} : <>, <i32>
    %76 = shli %49#3, %75 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %77 = xori %49#2, %76 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %78 = buffer %70#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %79 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %80 = addi %79, %78 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %83 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %84 = select %73#0[%59#1, %83] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i5>
    %85 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %86 = select %73#3[%82#2, %85] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %addressResult_10, %dataResult_11 = store[%84] %86 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i5>, <i32>, <i5>, <i32>
    %87 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i5} : <>, <i5>
    %88 = addi %59#0, %87 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i5>
    %89 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i5} : <>, <i5>
    %90 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i5>
    %91 = andi %90, %89 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i5>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %94 = shrsi %82#1, %93 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %95 = addi %67#1, %94 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %96 = addi %18#0, %41 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %99 = cmpi slt, %98#1, %31#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %101 = andi %73#2, %100 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %103:8 = fork [8] %102 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %104 = buffer %98#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %103#7, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %103#0, %91 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink5"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %103#6, %82#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink6"} : <i32>
    %105 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %106 = buffer %103#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %106, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %107 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %103#4, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %103#3, %34#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %103#2, %67#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %108 = buffer %73#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %103#1, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink9"} : <i1>
    %109 = mux %112#0 [%9#0, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %112#1 [%9#1, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %112#2 [%falseResult_9, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%falseResult_7, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %112:3 = fork [3] %index_29 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i1>
    %113 = select %111[%110, %109] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %113, %memEnd, %0#2 : <i32>, <>, <>
  }
}

