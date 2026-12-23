module {
  handshake.func @share_test_2(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%20, %addressResult, %addressResult_0, %dataResult_1) %falseResult_5 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i7>
    %5 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i7>
    %6 = mux %17#0 [%4, %5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i7>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i7>
    %9:4 = fork [4] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %10 = extui %9#2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %11 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i8} : <>, <i8>
    %12 = extui %9#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i32>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %15 = mux %17#1 [%3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <>
    %result, %index = control_merge [%0#2, %16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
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
    %addressResult, %dataResult = load[%9#1] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %53:14 = fork [14] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %54 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %56 = addi %55, %13#0 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %58 = addi %57, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %60 = buffer %13#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %61 = muli %59#2, %60 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %62 = muli %61, %24 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %63 = shli %53#0, %40 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %64 = shli %53#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %65 = shli %53#2, %36 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %66 = addi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %67 = buffer %63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %68 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %69 = addi %67, %68 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %70 = shli %53#3, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %71 = shli %53#4, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %72 = shli %53#5, %28 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %73 = addi %71, %72 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %74 = buffer %70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %75 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %76 = addi %74, %75 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %77 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %79 = addi %77, %78 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %80 = buffer %13#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %81 = muli %79, %80 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %82 = addi %62, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %83 = shli %53#6, %52 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %84 = shli %53#7, %50 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %86 = shli %53#8, %48 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i32>
    %87 = shli %53#9, %46 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i32>
    %88 = addi %86, %87 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %89 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %90 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %91 = addi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %92 = shli %53#10, %34#0 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i32>
    %93 = shli %53#11, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i32>
    %94 = addi %92, %93 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %95 = shli %53#12, %44 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i32>
    %96 = shli %53#13, %42 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i32>
    %97 = addi %95, %96 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %98 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %99 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %100 = addi %98, %99 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %101 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %103 = addi %101, %102 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %104 = buffer %59#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %105 = muli %103, %104 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %106 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %107 = addi %106, %105 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %108 = buffer %9#0, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i7>
    %addressResult_0, %dataResult_1 = store[%108] %107 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %109 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i8>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i8>
    %111:2 = fork [2] %110 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %112 = trunci %111#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %113 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 100 : i8} : <>, <i8>
    %114 = cmpi ult, %111#1, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult, %falseResult = cond_br %115#0, %112 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_2, %falseResult_3 = cond_br %115#1, %59#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %115#2, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

