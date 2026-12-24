module {
  handshake.func @share_test_1(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [1 : ui32]}>, resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult_2, %addressResult_14) %77#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult, %addressResult_12) %77#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i10>
    %5 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %6 = buffer %5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %7 = mux %6 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %14#0 [%4, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i10>, <i10>] to <i10>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i10>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i10>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i10>
    %12 = extui %11#2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i10> to <i11>
    %13 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i11} : <>, <i11>
    %result, %index = control_merge [%0#2, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %15 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%11#1] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %22 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -25 : i10} : <>, <i10>
    %23 = subi %22, %11#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i10>
    %addressResult_2, %dataResult_3 = load[%23] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %24 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %26 = shli %25#1, %21 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %27 = addi %25#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %28 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %30 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %31 = addi %29, %30 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %32 = addi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i11>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i11>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i11>
    %35 = trunci %34#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %36 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1000 : i11} : <>, <i11>
    %37 = cmpi ult, %34#1, %36 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %40 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %41 = buffer %39#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %trueResult, %falseResult = cond_br %41, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %42 = buffer %35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i10>
    %trueResult_4, %falseResult_5 = cond_br %39#0, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i10>
    sink %falseResult_5 {handshake.name = "sink0"} : <i10>
    %trueResult_6, %falseResult_7 = cond_br %39#2, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %43 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_8, %falseResult_9 = cond_br %39#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink1"} : <i1>
    %44 = extui %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i10>
    %45 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %46 = buffer %45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %47 = mux %46 [%falseResult, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %54#0 [%44, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i10>, <i10>] to <i10>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %51:3 = fork [3] %50 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i10>
    %52 = extui %51#2 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i10> to <i11>
    %53 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i11} : <>, <i11>
    %result_10, %index_11 = control_merge [%falseResult_7, %trueResult_20]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %54:2 = fork [2] %index_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -25 : i10} : <>, <i10>
    %59 = subi %58, %51#0 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i10>
    %addressResult_12, %dataResult_13 = load[%59] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_14, %dataResult_15 = load[%51#1] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %60 = muli %dataResult_13, %dataResult_15 {handshake.bb = 2 : ui32, handshake.name = "muli2"} : <i32>
    %61 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %63 = addi %62, %60 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %64 = addi %52, %53 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i11>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i11>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i11>
    %67 = trunci %66#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i11> to <i10>
    %68 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1000 : i11} : <>, <i11>
    %69 = cmpi ult, %66#1, %68 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i11>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %71:3 = fork [3] %70 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %72 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %73 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %74 = buffer %73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %74, %72 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %75 = buffer %67, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %trueResult_18, %falseResult_19 = cond_br %71#0, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i10>
    sink %falseResult_19 {handshake.name = "sink2"} : <i10>
    %76 = buffer %result_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_20, %falseResult_21 = cond_br %71#2, %76 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %77:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %falseResult_17, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

