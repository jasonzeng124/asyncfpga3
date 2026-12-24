module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%79, %addressResult_17, %dataResult_18) %98#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %98#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %98#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %5 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i6>
    %6 = mux %4 [%2, %5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%0#2, %trueResult_21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %12 = extui %11#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %13 = extui %11#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %14 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %15 = mux %14 [%12, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = mux %31#1 [%13, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i6>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i6>
    %19:4 = fork [4] %18 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %20 = extui %19#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %21 = extui %19#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %22 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %23 = extui %19#3 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %24 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i7} : <>, <i7>
    %25 = mux %31#0 [%6, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %28:3 = fork [3] %27 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %29 = extui %28#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %30 = extui %28#2 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%9#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %31:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %35 = addi %30, %20 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%35] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %36 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%19#1] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %37 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %38 = muli %36, %37 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %39 = extsi %38 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %40 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i64>
    %41 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %42 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i64>
    %43 = addi %41, %42 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %44 = addi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %46 = addi %29, %45#0 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_7, %dataResult_8 = load[%46] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i16>, <i7>, <i16>
    %47 = buffer %dataResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i16>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i16>
    %49 = extsi %48 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %50 = trunci %45#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i6>
    %addressResult_9, %dataResult_10 = load[%51] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i6>, <i16>, <i6>, <i16>
    %52 = extsi %dataResult_10 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %53 = muli %49, %52 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %54 = extsi %53 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %55 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %56 = addi %55, %54 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %57 = addi %21, %22 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i7>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %59 = trunci %58#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i7> to <i6>
    %60 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 50 : i7} : <>, <i7>
    %61 = cmpi ult, %58#1, %60 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %65 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i64>
    %67 = buffer %64#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %68 = buffer %67, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %trueResult, %falseResult = cond_br %68, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %69 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i47>
    %70 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i6>
    %trueResult_11, %falseResult_12 = cond_br %64#0, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_12 {handshake.name = "sink0"} : <i6>
    %71 = buffer %28#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %trueResult_13, %falseResult_14 = cond_br %64#1, %71 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %72 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_15, %falseResult_16 = cond_br %64#3, %73 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %74 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 15 : i47} : <>, <i47>
    %75:2 = fork [2] %falseResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i6>
    %76 = extui %75#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i6> to <i7>
    %77 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i7} : <>, <i7>
    %78:2 = fork [2] %falseResult_16 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %79 = constant %78#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %83 = shrui %69, %74 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %85 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i6>
    %86 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i6>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i6>
    %addressResult_17, %dataResult_18 = store[%87] %84 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i6>, <i32>, <i6>, <i32>
    %88 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i7>
    %89 = addi %88, %77 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %91 = trunci %90#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i7> to <i6>
    %92 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 50 : i7} : <>, <i7>
    %93 = cmpi ult, %90#1, %92 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %96 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i6>
    %trueResult_19, %falseResult_20 = cond_br %95#0, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_20 {handshake.name = "sink2"} : <i6>
    %97 = buffer %78#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_21, %falseResult_22 = cond_br %95#1, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %98:3 = fork [3] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

