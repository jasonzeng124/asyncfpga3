module {
  handshake.func @share_test_2(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%17, %addressResult, %addressResult_0, %dataResult_1) %falseResult_5 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i7>
    %5 = mux %15#0 [%4, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %6:4 = fork [4] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %7 = buffer %6#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i7>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i7>
    %9 = extui %8 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %10 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i8} : <>, <i8>
    %11 = extui %6#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i32>
    %12 = buffer %11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %15#1 [%3, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 456784 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 123456 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 16 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 15 : i32} : <>, <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 13 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 9 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = 6 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = 18 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = 17 : i32} : <>, <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant30", value = 11 : i32} : <>, <i32>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source13"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant31", value = 4 : i32} : <>, <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source14"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant32", value = 3 : i32} : <>, <i32>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source15"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant33", value = 2 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%6#1] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %50:14 = fork [14] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %51 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %53 = addi %52, %13#0 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %54 = addi %53, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %56 = muli %55#2, %13#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %57 = muli %56, %21 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %58 = shli %50#0, %37 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %59 = shli %50#1, %35 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %60 = shli %50#2, %33 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %61 = addi %59, %60 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %62 = addi %58, %61 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %63 = shli %50#3, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %64 = shli %50#4, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %65 = shli %50#5, %25 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %66 = addi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %67 = addi %63, %66 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %68 = addi %62, %67 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %69 = muli %68, %13#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %71 = buffer %70, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %72 = addi %57, %71 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %73 = shli %50#6, %49 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %74 = shli %50#7, %47 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %75 = addi %73, %74 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %76 = shli %50#8, %45 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i32>
    %77 = shli %50#9, %43 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i32>
    %78 = addi %76, %77 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %79 = addi %75, %78 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %80 = shli %50#10, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i32>
    %81 = shli %50#11, %28#0 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i32>
    %82 = addi %80, %81 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %83 = shli %50#12, %41 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i32>
    %84 = shli %50#13, %39 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %86 = addi %82, %85 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %87 = addi %79, %86 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %88 = muli %87, %55#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %90 = buffer %89, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %91 = addi %72, %90 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %92 = buffer %6#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i7>
    %93 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i7>
    %addressResult_0, %dataResult_1 = store[%93] %91 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %94 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i8>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %96 = trunci %95#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %97 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 100 : i8} : <>, <i8>
    %98 = cmpi ult, %95#1, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult, %falseResult = cond_br %99#0, %96 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_2, %falseResult_3 = cond_br %99#1, %55#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %100 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_4, %falseResult_5 = cond_br %99#2, %101 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

