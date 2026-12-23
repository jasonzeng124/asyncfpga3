module {
  handshake.func @if_loop_3(%arg0: memref<100xi32>, %arg1: memref<100xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "n", "a_start", "b_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 0.024390243999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 1 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:5 = fork [5] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %outputs, %memEnd = mem_controller[%arg1 : memref<100xi32>] %arg4 (%addressResult_8) %63#1 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i7>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<100xi32>] %arg3 (%addressResult) %63#0 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i7>) -> !handshake.channel<i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -24 : i6} : <>, <i6>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %9 = extsi %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i6> to <i10>
    %10 = extsi %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i6> to <i10>
    %11 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i10> to <i32>
    %12 = extui %10 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i10> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %5#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %13 = mux %20#0 [%7, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i7>
    %17 = trunci %15#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i7>
    %18 = mux %20#1 [%12, %trueResult_24] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %20#2 [%trueResult_4, %trueResult_26] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_28]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%17] %outputs_0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %addressResult_8, %dataResult_9 = load[%16] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %23 = subi %dataResult, %dataResult_9 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %26 = cmpi sgt, %25#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %29 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %28#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %31 = buffer %15#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %28#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %32 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %28#2, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %34 = buffer %25#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %28#1, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink2"} : <i32>
    %35 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_18, %falseResult_19 = cond_br %28#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %36 = divsi %trueResult_14, %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "divsi0"} : <i32>
    %37 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %38 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %39 = mux %46#0 [%falseResult_15, %36] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %46#1 [%falseResult_11, %37] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %44 = mux %46#2 [%falseResult_13, %38] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%falseResult_19, %trueResult_18]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45 = buffer %index_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %46:3 = fork [3] %45 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %49 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %51 = addi %50, %48 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %54 = cmpi slt, %53#1, %43#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %56:4 = fork [4] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %57 = buffer %53#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %56#3, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink4"} : <i32>
    %58 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %56#2, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %60 = buffer %43#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %56#1, %60 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink5"} : <i32>
    %61 = buffer %result_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_28, %falseResult_29 = cond_br %56#0, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %62 = mux %index_31 [%11, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_7, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %63:2 = fork [2] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %62, %memEnd_1, %memEnd, %0#2 : <i32>, <>, <>, <>
  }
}

