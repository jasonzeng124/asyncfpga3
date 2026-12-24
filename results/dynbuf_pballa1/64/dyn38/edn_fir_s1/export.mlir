module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32], "2" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%53, %addressResult_13, %dataResult_14) %68#2 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5) %68#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i6>) -> !handshake.channel<i16>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult) %68#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i7>) -> !handshake.channel<i16>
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
    %10 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %11 = mux %10 [%7, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = mux %24#1 [%8, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i6>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i6>
    %15:3 = fork [3] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %16 = extui %15#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %17 = extui %15#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %18 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i7} : <>, <i7>
    %19 = mux %24#0 [%9, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i6>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i6>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%4#1, %trueResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %24:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %27 = addi %23, %16 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%27] %outputs_1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %28 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%15#1] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %29 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %30 = muli %28, %29 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %31 = extsi %30 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %32 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %33 = buffer %32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i64>
    %35 = addi %34, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %36 = addi %17, %18 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %39 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 50 : i7} : <>, <i7>
    %40 = cmpi ult, %37#1, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i1>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %43 = buffer %42#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult, %falseResult = cond_br %43, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %44 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i47>
    %45 = buffer %38, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i6>
    %trueResult_7, %falseResult_8 = cond_br %42#0, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_8 {handshake.name = "sink0"} : <i6>
    %46 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i6>
    %trueResult_9, %falseResult_10 = cond_br %42#1, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %47 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_11, %falseResult_12 = cond_br %42#3, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %48 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 15 : i47} : <>, <i47>
    %49:2 = fork [2] %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i6>
    %50 = extui %49#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %51 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i7} : <>, <i7>
    %52:2 = fork [2] %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %53 = constant %52#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = shrui %44, %48 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %58 = trunci %57 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %59 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i6>
    %addressResult_13, %dataResult_14 = store[%59] %58 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i6>, <i32>, <i6>, <i32>
    %60 = addi %50, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i7>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %63 = trunci %62#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i7> to <i6>
    %64 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 50 : i7} : <>, <i7>
    %65 = cmpi ult, %62#1, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %66#0, %63 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_16 {handshake.name = "sink2"} : <i6>
    %67 = buffer %52#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_17, %falseResult_18 = cond_br %66#1, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %68:3 = fork [3] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

