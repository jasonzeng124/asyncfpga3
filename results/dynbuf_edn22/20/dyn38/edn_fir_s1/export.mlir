module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32], "2" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%62, %addressResult_13, %dataResult_14) %79#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5) %79#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>) -> !handshake.channel<i16>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult) %79#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>) -> !handshake.channel<i16>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = mux %index [%2, %trueResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%0#2, %trueResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %5 = constant %4#0 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7 = buffer %6#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %8 = buffer %7, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %11 = extui %6#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %12 = buffer %33#2, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %13 = mux %12 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i6>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i6>
    %16 = buffer %trueResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i6>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i6>
    %18 = mux %33#1 [%15, %17] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %19:3 = fork [3] %18 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %20 = extui %19#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %21 = extui %19#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %22 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i7} : <>, <i7>
    %23 = buffer %33#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %24 = buffer %trueResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i6>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i6>
    %26 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i6>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i6>
    %28 = mux %23 [%27, %25] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %31 = buffer %index_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i1>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %33:3 = fork [3] %32 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %36 = addi %30, %20 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%36] %outputs_1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %37 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%19#1] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %38 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %39 = muli %37, %38 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %40 = extsi %39 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %41 = addi %13, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %42 = addi %21, %22 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %44 = trunci %43#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %45 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 50 : i7} : <>, <i7>
    %46 = cmpi ult, %43#1, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %48:4 = fork [4] %47 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %49 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i64>
    %51 = buffer %48#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %52 = buffer %51, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i1>
    %trueResult, %falseResult = cond_br %52, %50 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %53 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i47>
    %trueResult_7, %falseResult_8 = cond_br %48#0, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_8 {handshake.name = "sink0"} : <i6>
    %trueResult_9, %falseResult_10 = cond_br %48#1, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %54 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_11, %falseResult_12 = cond_br %48#3, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %56 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 15 : i47} : <>, <i47>
    %57:2 = fork [2] %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i6>
    %58 = extui %57#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %59 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i7} : <>, <i7>
    %60 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %62 = constant %61#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = shrui %53, %56 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %67 = trunci %66 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %68 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i6>
    %69 = buffer %68, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i6>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i6>
    %addressResult_13, %dataResult_14 = store[%70] %67 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i6>, <i32>, <i6>, <i32>
    %71 = addi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i7>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i7>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %75 = trunci %74#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i7> to <i6>
    %76 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 50 : i7} : <>, <i7>
    %77 = cmpi ult, %74#1, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %78#0, %75 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_16 {handshake.name = "sink2"} : <i6>
    %trueResult_17, %falseResult_18 = cond_br %78#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %79:3 = fork [3] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

