module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%89, %addressResult_17, %dataResult_18) %104#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %104#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %104#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i6>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i6>
    %5 = mux %index [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %6 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <>
    %result, %index = control_merge [%0#2, %6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = extui %9#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %11 = extui %9#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %12 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i6>
    %13 = buffer %36#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %14 = buffer %13, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %15 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i64>
    %16 = mux %14 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i6>
    %18 = mux %36#1 [%11, %17] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i6>
    %20:4 = fork [4] %19 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %21 = extui %20#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %22 = extui %20#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %23 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %24 = buffer %20#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i6>
    %25 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %27 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i7} : <>, <i7>
    %28 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i6>
    %29 = mux %36#0 [%12, %28] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i6>
    %31 = buffer %30, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i6>
    %32:3 = fork [3] %31 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %33 = extui %32#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %34 = extui %32#2 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%7#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %35 = buffer %index_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i1>
    %36:3 = fork [3] %35 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i7>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i7>
    %42 = addi %34, %41 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%42] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %43 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %44 = buffer %20#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i6>
    %addressResult_5, %dataResult_6 = load[%44] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %45 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %46 = muli %43, %45 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %47 = extsi %46 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %48 = buffer %16, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i64>
    %49 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i64>
    %51 = addi %48, %50 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %52 = addi %26, %27 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %54 = addi %33, %53#0 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_7, %dataResult_8 = load[%54] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i16>, <i7>, <i16>
    %55 = buffer %dataResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i16>
    %56 = extsi %55 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %57 = trunci %53#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %addressResult_9, %dataResult_10 = load[%57] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i6>, <i16>, <i6>, <i16>
    %58 = buffer %dataResult_10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i16>
    %59 = extsi %58 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %60 = muli %56, %59 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %63 = extsi %62 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %64 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i64>
    %66 = addi %65, %63 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %67 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i7>
    %68 = addi %67, %23 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i7>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i7>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %71 = trunci %70#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i7> to <i6>
    %72 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 50 : i7} : <>, <i7>
    %73 = cmpi ult, %70#1, %72 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %75:4 = fork [4] %74 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %76 = buffer %75#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %77 = buffer %76, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult, %falseResult = cond_br %77, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %78 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i47>
    %trueResult_11, %falseResult_12 = cond_br %75#0, %71 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_12 {handshake.name = "sink0"} : <i6>
    %trueResult_13, %falseResult_14 = cond_br %75#1, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %79 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_15, %falseResult_16 = cond_br %75#3, %80 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %81 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 15 : i47} : <>, <i47>
    %82 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i6>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i6>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i6>
    %85 = extui %84#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i6> to <i7>
    %86 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i7} : <>, <i7>
    %87 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %89 = constant %88#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %93 = shrui %78, %81 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %94 = trunci %93 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %95 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i6>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i6>
    %addressResult_17, %dataResult_18 = store[%96] %94 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i6>, <i32>, <i6>, <i32>
    %97 = addi %85, %86 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %99 = trunci %98#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i7> to <i6>
    %100 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 50 : i7} : <>, <i7>
    %101 = cmpi ult, %98#1, %100 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %102#0, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_20 {handshake.name = "sink2"} : <i6>
    %103 = buffer %102#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %103, %88#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %104:3 = fork [3] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

