module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%65, %addressResult_17, %dataResult_18) %78#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %78#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %78#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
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
    %10 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i1>
    %11 = mux %10 [%7, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = mux %25#1 [%8, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %14:4 = fork [4] %13 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %15 = extui %14#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %16 = extui %14#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %17 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %18 = extui %14#3 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %19 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i7} : <>, <i7>
    %20 = mux %25#0 [%9, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %22:3 = fork [3] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %23 = extui %22#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %24 = extui %22#2 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %25:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %29 = addi %24, %15 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%29] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %30 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%14#1] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %31 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %32 = muli %30, %31 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %33 = extsi %32 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %34 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %35 = buffer %34, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i64>
    %37 = addi %36, %33 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %38 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %40 = addi %23, %39#0 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_7, %dataResult_8 = load[%40] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i16>, <i7>, <i16>
    %41 = extsi %dataResult_8 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %42 = trunci %39#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %addressResult_9, %dataResult_10 = load[%42] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i6>, <i16>, <i6>, <i16>
    %43 = extsi %dataResult_10 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %44 = muli %41, %43 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %45 = extsi %44 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %46 = addi %37, %45 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %47 = addi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i7>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i7>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %50 = trunci %49#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i7> to <i6>
    %51 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 50 : i7} : <>, <i7>
    %52 = cmpi ult, %49#1, %51 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %53:4 = fork [4] %52 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %54 = buffer %53#2, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult, %falseResult = cond_br %54, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %55 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i47>
    %trueResult_11, %falseResult_12 = cond_br %53#0, %50 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_12 {handshake.name = "sink0"} : <i6>
    %56 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %trueResult_13, %falseResult_14 = cond_br %53#1, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %57 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_15, %falseResult_16 = cond_br %53#3, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %58 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 15 : i47} : <>, <i47>
    %59 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i6>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i6>
    %61 = extui %60#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i6> to <i7>
    %62 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i7} : <>, <i7>
    %63 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %65 = constant %64#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = shrui %55, %58 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %71 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i6>
    %addressResult_17, %dataResult_18 = store[%71] %70 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i6>, <i32>, <i6>, <i32>
    %72 = addi %61, %62 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %74 = trunci %73#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i7> to <i6>
    %75 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 50 : i7} : <>, <i7>
    %76 = cmpi ult, %73#1, %75 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %77#0, %74 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_20 {handshake.name = "sink2"} : <i6>
    %trueResult_21, %falseResult_22 = cond_br %77#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %78:3 = fork [3] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

