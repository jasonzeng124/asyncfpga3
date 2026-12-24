module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32], "2" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%50, %addressResult_13, %dataResult_14) %63#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5) %63#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>) -> !handshake.channel<i16>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult) %63#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>) -> !handshake.channel<i16>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %3 = mux %index [%2, %trueResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%0#2, %trueResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %5 = constant %4#0 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %7 = extui %6#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = extui %6#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %9 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i6>
    %10 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %11 = mux %10 [%7, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = mux %23#1 [%8, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %14:3 = fork [3] %13 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %15 = extui %14#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %16 = buffer %14#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %17 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %18 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i7} : <>, <i7>
    %19 = mux %23#0 [%9, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %21:2 = fork [2] %20 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %22 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %26 = addi %22, %15 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%26] %outputs_1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %27 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%14#1] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %28 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %29 = muli %27, %28 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %30 = extsi %29 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %31 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %32 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i64>
    %34 = addi %33, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %35 = addi %17, %18 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %37 = trunci %36#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %38 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 50 : i7} : <>, <i7>
    %39 = cmpi ult, %36#1, %38 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %40:4 = fork [4] %39 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %41 = buffer %40#2, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult, %falseResult = cond_br %41, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %42 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i47>
    %trueResult_7, %falseResult_8 = cond_br %40#0, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_8 {handshake.name = "sink0"} : <i6>
    %43 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i6>
    %trueResult_9, %falseResult_10 = cond_br %40#1, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %44 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_11, %falseResult_12 = cond_br %40#3, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %45 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 15 : i47} : <>, <i47>
    %46:2 = fork [2] %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i6>
    %47 = extui %46#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %48 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i7} : <>, <i7>
    %49:2 = fork [2] %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %50 = constant %49#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %54 = shrui %42, %45 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %55 = trunci %54 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %56 = buffer %46#0, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i6>
    %addressResult_13, %dataResult_14 = store[%56] %55 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i6>, <i32>, <i6>, <i32>
    %57 = addi %47, %48 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %59 = trunci %58#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i7> to <i6>
    %60 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 50 : i7} : <>, <i7>
    %61 = cmpi ult, %58#1, %60 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %62#0, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_16 {handshake.name = "sink2"} : <i6>
    %trueResult_17, %falseResult_18 = cond_br %62#1, %49#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %63:3 = fork [3] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

