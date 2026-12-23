module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%63, %addressResult_17, %dataResult_18) %77#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %77#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %77#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = mux %index [%2, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%0#2, %trueResult_21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %5 = constant %4#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7 = extui %6#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = extui %6#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %9 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %10 = mux %9 [%7, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %11 = mux %22#1 [%8, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %12:4 = fork [4] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %13 = extui %12#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %14 = extui %12#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %15 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %16 = extui %12#3 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %17 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i7} : <>, <i7>
    %18 = mux %22#0 [%3, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %19:3 = fork [3] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %20 = extui %19#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %21 = extui %19#2 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %26 = addi %21, %13 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%26] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %27 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%12#1] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %28 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %29 = muli %27, %28 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %30 = extsi %29 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %31 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i64>
    %32 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %34 = addi %33, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %35 = addi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %37 = addi %20, %36#0 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_7, %dataResult_8 = load[%37] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i16>, <i7>, <i16>
    %38 = extsi %dataResult_8 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %39 = trunci %36#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %addressResult_9, %dataResult_10 = load[%39] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i6>, <i16>, <i6>, <i16>
    %40 = extsi %dataResult_10 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %41 = muli %38, %40 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %42 = extsi %41 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %43 = addi %34, %42 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %44 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i7>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i7>
    %46 = addi %45, %15 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i7>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %48 = trunci %47#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i7> to <i6>
    %49 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 50 : i7} : <>, <i7>
    %50 = cmpi ult, %47#1, %49 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %52 = buffer %51#2, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult, %falseResult = cond_br %52, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %53 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i47>
    %trueResult_11, %falseResult_12 = cond_br %51#0, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_12 {handshake.name = "sink0"} : <i6>
    %54 = buffer %19#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %trueResult_13, %falseResult_14 = cond_br %51#1, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %56 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_15, %falseResult_16 = cond_br %51#3, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %58 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 15 : i47} : <>, <i47>
    %59:2 = fork [2] %falseResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i6>
    %60 = extui %59#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i6> to <i7>
    %61 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i7} : <>, <i7>
    %62:2 = fork [2] %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %63 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = shrui %53, %58 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %68 = trunci %67 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %69 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i6>
    %70 = buffer %69, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i6>
    %addressResult_17, %dataResult_18 = store[%70] %68 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i6>, <i32>, <i6>, <i32>
    %71 = addi %60, %61 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %73 = trunci %72#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i7> to <i6>
    %74 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 50 : i7} : <>, <i7>
    %75 = cmpi ult, %72#1, %74 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %76#0, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_20 {handshake.name = "sink2"} : <i6>
    %trueResult_21, %falseResult_22 = cond_br %76#1, %62#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %77:3 = fork [3] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

