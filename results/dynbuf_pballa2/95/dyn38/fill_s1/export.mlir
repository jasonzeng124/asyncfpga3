module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:6 = fork [6] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%40, %addressResult, %dataResult, %addressResult_10, %dataResult_11) %result_28 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %2 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %4 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer48"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer49"} : <i1>
    %7:6 = fork [6] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %11 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <i32>
    %13 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %14 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %15 = extui %14 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i5>
    %trueResult_2, %falseResult_3 = cond_br %7#5, %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %7#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %7#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %7#2, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink3"} : <i1>
    %16 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %18 = mux %37#1 [%12#0, %17] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %20 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %21 = mux %20 [%15, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i5>
    %23 = mux %37#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %25 = buffer %37#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %26 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %28 = mux %25 [%12#1, %27] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %31 = mux %37#4 [%trueResult_4, %30] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %35 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <>
    %result, %index = control_merge [%trueResult_6, %36]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %37:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %38 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <>
    %40 = constant %39#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = 5 : i32} : <>, <i32>
    %49 = shli %24#1, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %50 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %54 = xori %51, %53 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %55 = buffer %19#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %56 = addi %54, %55 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %57:5 = fork [5] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %58 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %addressResult, %dataResult = store[%22#1] %59 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i5>, <i32>, <i5>, <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 7 : i5} : <>, <i5>
    %62 = addi %22#0, %61 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i5>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = -1 : i5} : <>, <i5>
    %65 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i5>
    %67 = andi %66, %64 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i5>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 3 : i32} : <>, <i32>
    %71 = buffer %57#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %73 = shrsi %72, %70 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %74 = addi %28, %73 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %76 = addi %19#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %80 = cmpi slt, %79#1, %34#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = 5 : i32} : <>, <i32>
    %84 = buffer %57#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %85 = shli %84, %83 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %86 = buffer %57#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %88 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %89 = xori %87, %88 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %90 = addi %89, %79#0 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %94 = select %81#0[%68#1, %22#2] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i5>
    %95 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %97 = buffer %81#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %98 = select %97[%93#2, %96] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %99 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i5>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i5>
    %addressResult_10, %dataResult_11 = store[%100] %98 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i5>, <i32>, <i5>, <i32>
    %101 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i5} : <>, <i5>
    %102 = addi %68#0, %101 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i5>
    %103 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i5} : <>, <i5>
    %104 = andi %102, %103 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i5>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %107 = shrsi %93#1, %106 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %108 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %110 = addi %109, %107 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %111 = addi %19#0, %46 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %115 = cmpi slt, %114#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %116 = andi %81#2, %115 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %117:8 = fork [8] %116 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %117#7, %114#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink4"} : <i32>
    %118 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i5>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i5>
    %120 = buffer %117#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %121, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink5"} : <i5>
    %122 = buffer %117#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %123, %93#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink6"} : <i32>
    %124 = buffer %117#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %124, %110 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %117#4, %34#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %117#3, %39#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %117#2, %75#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %117#1, %81#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink9"} : <i1>
    %125 = mux %129#0 [%10#0, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %129#1 [%10#1, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %129#2 [%falseResult_9, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %128 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <>
    %result_28, %index_29 = control_merge [%128, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %129:3 = fork [3] %index_29 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i1>
    %130 = select %127[%126, %125] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %130, %memEnd, %0#2 : <i32>, <>, <>
  }
}

