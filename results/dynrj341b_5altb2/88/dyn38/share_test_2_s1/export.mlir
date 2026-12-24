module {
  handshake.func @share_test_2(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%20, %addressResult, %addressResult_0, %dataResult_1) %falseResult_5 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i7>
    %5 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i7>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i7>
    %7 = mux %18#0 [%4, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %8:4 = fork [4] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %9 = extui %8#2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %10 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i8} : <>, <i8>
    %11 = extui %8#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %15 = mux %18#1 [%3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %result, %index = control_merge [%0#2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 456784 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 123456 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 16 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 15 : i32} : <>, <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 13 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 9 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = 6 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = 18 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = 17 : i32} : <>, <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant30", value = 11 : i32} : <>, <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source13"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant31", value = 4 : i32} : <>, <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source14"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant32", value = 3 : i32} : <>, <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source15"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant33", value = 2 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%8#1] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %53 = buffer %dataResult, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %54:14 = fork [14] %53 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %55 = addi %15, %12#0 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %56 = addi %55, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %58 = muli %57#2, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %59 = muli %58, %24 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %60 = shli %54#0, %40 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %61 = shli %54#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %62 = shli %54#2, %36 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %63 = addi %61, %62 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %64 = addi %60, %63 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %65 = shli %54#3, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %66 = shli %54#4, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %67 = shli %54#5, %28 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %68 = addi %66, %67 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %69 = addi %65, %68 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %70 = addi %64, %69 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %71 = buffer %12#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %72 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %73 = muli %70, %72 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %74 = addi %59, %73 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %75 = shli %54#6, %52 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %76 = shli %54#7, %50 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %77 = addi %75, %76 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %78 = shli %54#8, %48 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i32>
    %79 = shli %54#9, %46 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i32>
    %80 = addi %78, %79 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %81 = addi %77, %80 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %82 = shli %54#10, %34#0 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i32>
    %83 = shli %54#11, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i32>
    %84 = addi %82, %83 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %85 = shli %54#12, %44 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i32>
    %86 = shli %54#13, %42 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i32>
    %87 = addi %85, %86 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %88 = addi %84, %87 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %89 = addi %81, %88 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %90 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %91 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %92 = muli %89, %91 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %93 = addi %74, %92 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %94 = buffer %8#0, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i7>
    %addressResult_0, %dataResult_1 = store[%94] %93 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %95 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i8>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %97 = trunci %96#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %98 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 100 : i8} : <>, <i8>
    %99 = cmpi ult, %96#1, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %100:3 = fork [3] %99 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult, %falseResult = cond_br %100#0, %97 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_2, %falseResult_3 = cond_br %100#1, %57#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %100#2, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

