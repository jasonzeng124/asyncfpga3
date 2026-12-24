module {
  handshake.func @share_test_2(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%20, %addressResult, %addressResult_0, %dataResult_1) %falseResult_5 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i7>
    %5 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i7>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i7>
    %7 = mux %18#0 [%4, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %8:4 = fork [4] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %9 = extui %8#2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %10 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i8} : <>, <i8>
    %11 = extui %8#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %18#1 [%3, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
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
    %53 = buffer %8#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i7>
    %addressResult, %dataResult = load[%53] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %54 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %55:14 = fork [14] %54 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %56 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %58 = addi %57, %14#0 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %59 = addi %58, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %61 = muli %60#2, %14#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %64 = muli %63, %24 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %65 = shli %55#0, %40 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %66 = shli %55#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %67 = shli %55#2, %36 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %68 = addi %66, %67 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %69 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %71 = addi %69, %70 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %72 = shli %55#3, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %73 = shli %55#4, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %74 = shli %55#5, %28 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %75 = addi %73, %74 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %76 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %78 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %80 = addi %77, %79 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %81 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %83 = addi %82, %80 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %84 = buffer %14#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %85 = buffer %84, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %86 = muli %83, %85 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %89 = addi %64, %88 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %90 = shli %55#6, %52 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %91 = shli %55#7, %50 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %92 = addi %90, %91 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %93 = shli %55#8, %48 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i32>
    %94 = shli %55#9, %46 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i32>
    %95 = addi %93, %94 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %96 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %98 = addi %96, %97 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %99 = shli %55#10, %34#0 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i32>
    %100 = shli %55#11, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i32>
    %101 = addi %99, %100 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %102 = shli %55#12, %44 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i32>
    %103 = shli %55#13, %42 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i32>
    %104 = addi %102, %103 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %105 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %107 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %109 = addi %106, %108 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %110 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %111 = addi %110, %109 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %112 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %114 = muli %111, %113 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %117 = addi %89, %116 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %118 = buffer %8#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i7>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i7>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i7>
    %121 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %addressResult_0, %dataResult_1 = store[%120] %121 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %122 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i8>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i8>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i8>
    %125:2 = fork [2] %124 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %126 = trunci %125#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %127 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 100 : i8} : <>, <i8>
    %128 = cmpi ult, %125#1, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %129:3 = fork [3] %128 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult, %falseResult = cond_br %129#0, %126 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %130 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %132 = buffer %129#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %132, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %133 = buffer %19#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_4, %falseResult_5 = cond_br %129#2, %134 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

