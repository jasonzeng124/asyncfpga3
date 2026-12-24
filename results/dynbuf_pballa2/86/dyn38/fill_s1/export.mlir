module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:6 = fork [6] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%32, %addressResult, %dataResult, %addressResult_10, %dataResult_11) %result_28 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %2 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %4 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:6 = fork [6] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %12 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %13 = extui %12 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i5>
    %trueResult_2, %falseResult_3 = cond_br %5#5, %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %5#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %5#2, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink3"} : <i1>
    %14 = mux %30#1 [%10#0, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17:3 = fork [3] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %18 = mux %30#0 [%13, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i5>
    %22 = mux %30#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %25 = mux %30#3 [%10#1, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %30#4 [%trueResult_4, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %31:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <>
    %32 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = 5 : i32} : <>, <i32>
    %41 = shli %24#1, %40 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %42 = xori %24#0, %41 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %44 = addi %43, %17#2 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %45:5 = fork [5] %44 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %addressResult, %dataResult = store[%21#1] %45#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i5>, <i32>, <i5>, <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 7 : i5} : <>, <i5>
    %48 = addi %21#0, %47 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i5>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = -1 : i5} : <>, <i5>
    %51 = andi %48, %50 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i5>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i5>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 3 : i32} : <>, <i32>
    %55 = shrsi %45#4, %54 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %56 = buffer %25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %58 = addi %57, %55 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %61 = addi %17#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %63 = cmpi slt, %62#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = 5 : i32} : <>, <i32>
    %67 = shli %45#3, %66 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %68 = xori %45#2, %67 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %69 = addi %68, %62#0 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %72 = select %64#0[%52#1, %21#2] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i5>
    %73 = select %64#3[%71#2, %45#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %addressResult_10, %dataResult_11 = store[%72] %73 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i5>, <i32>, <i5>, <i32>
    %74 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i5} : <>, <i5>
    %75 = addi %52#0, %74 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i5>
    %76 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i5} : <>, <i5>
    %77 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i5>
    %78 = andi %77, %76 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i5>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %81 = shrsi %71#1, %80 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %82 = addi %60#1, %81 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %83 = addi %17#0, %38 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %85 = cmpi slt, %84#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %86 = andi %64#2, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %88:8 = fork [8] %87 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %89 = buffer %84#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %88#7, %89 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %88#0, %78 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink5"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %88#6, %71#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink6"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %88#5, %82 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %90 = buffer %29#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %88#4, %90 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %91 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_22, %falseResult_23 = cond_br %88#3, %91 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %88#2, %60#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %92 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %88#1, %92 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink9"} : <i1>
    %93 = mux %96#0 [%8#0, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %94 = mux %96#1 [%8#1, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %95 = mux %96#2 [%falseResult_9, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%falseResult_7, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %96:3 = fork [3] %index_29 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i1>
    %97 = select %95[%94, %93] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %97, %memEnd, %0#2 : <i32>, <>, <>
  }
}

