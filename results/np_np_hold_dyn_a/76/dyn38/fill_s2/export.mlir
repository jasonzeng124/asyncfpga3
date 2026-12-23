module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:6 = fork [6] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = buffer %result_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer18"} : <>
    %3 = buffer %2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer19"} : <>
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%37, %addressResult, %dataResult, %addressResult_10, %dataResult_11) %3 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %4 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %5 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %6 = cmpi sgt, %1#1, %4 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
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
    %trueResult_8, %falseResult_9 = cond_br %7#2, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink3"} : <i1>
    %16 = mux %33#1 [%12#0, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %20 = mux %33#0 [%15, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i5>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i5>
    %24 = mux %33#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %28 = mux %33#3 [%12#1, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %33#4 [%trueResult_4, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %33:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %34 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %36:2 = fork [2] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <>
    %37 = constant %36#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = 5 : i32} : <>, <i32>
    %46 = shli %27#1, %45 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %47 = xori %27#0, %46 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %48 = addi %47, %19#2 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %49:5 = fork [5] %48 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %addressResult, %dataResult = store[%23#1] %49#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i5>, <i32>, <i5>, <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 7 : i5} : <>, <i5>
    %52 = addi %23#0, %51 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i5>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = -1 : i5} : <>, <i5>
    %55 = andi %52, %54 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i5>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i5>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 3 : i32} : <>, <i32>
    %59 = shrsi %49#4, %58 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %60 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %62 = addi %61, %59 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %64 = addi %19#1, %39 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %66 = cmpi slt, %65#1, %32#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = 5 : i32} : <>, <i32>
    %70 = shli %49#3, %69 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %71 = xori %49#2, %70 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %72 = addi %71, %65#0 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %74 = select %67#0[%56#1, %23#2] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i5>
    %75 = select %67#3[%73#2, %49#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %addressResult_10, %dataResult_11 = store[%74] %75 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i5>, <i32>, <i5>, <i32>
    %76 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i5} : <>, <i5>
    %77 = addi %56#0, %76 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i5>
    %78 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i5} : <>, <i5>
    %79 = andi %77, %78 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i5>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %82 = shrsi %73#1, %81 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %83 = addi %63#1, %82 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %84 = addi %19#0, %43 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %86 = cmpi slt, %85#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %87 = andi %67#2, %86 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %88:8 = fork [8] %87 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %88#7, %85#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %88#0, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink5"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %88#6, %73#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink6"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %88#5, %83 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %88#4, %32#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %88#3, %36#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %88#2, %63#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %88#1, %67#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink9"} : <i1>
    %89 = mux %92#0 [%10#0, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %92#1 [%10#1, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %92#2 [%falseResult_9, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%falseResult_7, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %92:3 = fork [3] %index_29 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i1>
    %93 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %95 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %97 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i1>
    %99 = select %98[%96, %94] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %99, %memEnd, %0#2 : <i32>, <>, <>
  }
}

