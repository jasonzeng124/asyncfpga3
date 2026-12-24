module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%69, %addressResult_17, %dataResult_18) %83#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %83#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %83#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = mux %index [%2, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%0#2, %trueResult_21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %5 = constant %4#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7 = extui %6#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = extui %6#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %9 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i6>
    %10 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %11 = mux %10 [%7, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = mux %27#1 [%8, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %15:4 = fork [4] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %16 = extui %15#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %17 = extui %15#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %18 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %19 = extui %15#3 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %20 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i7} : <>, <i7>
    %21 = mux %27#0 [%9, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i6>
    %24:3 = fork [3] %23 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %25 = extui %24#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %26 = extui %24#2 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %27:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %31 = addi %26, %16 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%31] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %32 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%15#1] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %33 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %34 = muli %32, %33 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %35 = extsi %34 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %36 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %37 = buffer %36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i64>
    %39 = addi %38, %35 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %40 = addi %19, %20 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %42 = addi %25, %41#0 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_7, %dataResult_8 = load[%42] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i16>, <i7>, <i16>
    %43 = extsi %dataResult_8 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %44 = trunci %41#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %addressResult_9, %dataResult_10 = load[%44] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i6>, <i16>, <i6>, <i16>
    %45 = extsi %dataResult_10 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %46 = muli %43, %45 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %47 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %48 = extsi %47 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %49 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %50 = addi %49, %48 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %51 = addi %17, %18 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i7>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %53 = trunci %52#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i7> to <i6>
    %54 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 50 : i7} : <>, <i7>
    %55 = cmpi ult, %52#1, %54 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %57:4 = fork [4] %56 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %58 = buffer %57#2, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult, %falseResult = cond_br %58, %50 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %59 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i47>
    %60 = buffer %53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i6>
    %trueResult_11, %falseResult_12 = cond_br %57#0, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_12 {handshake.name = "sink0"} : <i6>
    %61 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i6>
    %trueResult_13, %falseResult_14 = cond_br %57#1, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %62 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %63 = buffer %57#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %63, %62 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %64 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 15 : i47} : <>, <i47>
    %65:2 = fork [2] %falseResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i6>
    %66 = extui %65#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i6> to <i7>
    %67 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i7} : <>, <i7>
    %68:2 = fork [2] %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %69 = constant %68#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %73 = shrui %59, %64 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %75 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i6>
    %addressResult_17, %dataResult_18 = store[%75] %74 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i6>, <i32>, <i6>, <i32>
    %76 = addi %66, %67 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i7>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %79 = trunci %78#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i7> to <i6>
    %80 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 50 : i7} : <>, <i7>
    %81 = cmpi ult, %78#1, %80 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %82#0, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_20 {handshake.name = "sink2"} : <i6>
    %trueResult_21, %falseResult_22 = cond_br %82#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %83:3 = fork [3] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

