module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32], "2" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%55, %addressResult_13, %dataResult_14) %71#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5) %71#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>) -> !handshake.channel<i16>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult) %71#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>) -> !handshake.channel<i16>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = mux %index [%2, %trueResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%0#2, %trueResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %5 = constant %4#0 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7 = extui %6#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = extui %6#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %9 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %10 = mux %9 [%7, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %11 = mux %21#1 [%8, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %12:3 = fork [3] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %13 = extui %12#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %14 = extui %12#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %15 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i7} : <>, <i7>
    %16 = mux %21#0 [%3, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %20 = extui %19#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %24 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i7>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i7>
    %26 = addi %20, %25 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%26] %outputs_1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %27 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%12#1] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %28 = buffer %dataResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i16>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i16>
    %30 = extsi %29 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %31 = muli %27, %30 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %32 = extsi %31 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %33 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i64>
    %34 = buffer %33, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %36 = addi %35, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %37 = addi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i7>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i7>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %41 = trunci %40#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %42 = constant %22 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 50 : i7} : <>, <i7>
    %43 = cmpi ult, %40#1, %42 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %44:4 = fork [4] %43 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %45 = buffer %44#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %46 = buffer %45, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult, %falseResult = cond_br %46, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %47 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i47>
    %trueResult_7, %falseResult_8 = cond_br %44#0, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_8 {handshake.name = "sink0"} : <i6>
    %trueResult_9, %falseResult_10 = cond_br %44#1, %19#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %48 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_11, %falseResult_12 = cond_br %44#3, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %50 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 15 : i47} : <>, <i47>
    %51:2 = fork [2] %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i6>
    %52 = extui %51#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %53 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i7} : <>, <i7>
    %54:2 = fork [2] %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %55 = constant %54#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %59 = shrui %47, %50 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %60 = trunci %59 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %61 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i6>
    %62 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i6>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i6>
    %addressResult_13, %dataResult_14 = store[%63] %60 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i6>, <i32>, <i6>, <i32>
    %64 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i7>
    %65 = addi %64, %53 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %67 = trunci %66#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i7> to <i6>
    %68 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 50 : i7} : <>, <i7>
    %69 = cmpi ult, %66#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %70#0, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_16 {handshake.name = "sink2"} : <i6>
    %trueResult_17, %falseResult_18 = cond_br %70#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %71:3 = fork [3] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

