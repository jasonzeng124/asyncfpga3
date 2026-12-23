module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%136, %addressResult, %dataResult) %135#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = mux %11#0 [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:11 = fork [11] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = mux %11#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %10:9 = fork [9] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 6 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %28 = muli %6#9, %6#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %29 = cmpi slt, %28, %10#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %32 = addi %6#8, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %34 = muli %33#2, %33#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35 = cmpi slt, %34, %10#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %36 = addi %6#7, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %39 = buffer %6#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %40 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %41 = select %31#2[%40, %39] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %42 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %43 = select %31#1[%38#3, %42] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %44 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %45 = andi %31#0, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %47:3 = fork [3] %46 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %48 = muli %38#1, %38#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %49 = buffer %10#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %50 = cmpi slt, %48, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %51 = addi %6#5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %54 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %55 = select %47#2[%38#0, %54] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %56 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %57 = select %47#1[%53#3, %56] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %58 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %59 = andi %47#0, %58 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %62 = muli %53#1, %53#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %63 = buffer %10#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %64 = cmpi slt, %62, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %65 = addi %6#4, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %68 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %69 = select %61#2[%53#0, %68] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %70 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %71 = select %61#1[%67#3, %70] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %72 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %73 = andi %61#0, %72 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %76 = muli %67#1, %67#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %77 = buffer %10#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %78 = cmpi slt, %76, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %79 = addi %6#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %82 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %83 = select %75#2[%67#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %84 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %85 = select %75#1[%81#3, %84] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %86 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %87 = andi %75#0, %86 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %89:3 = fork [3] %88 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %90 = muli %81#1, %81#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %91 = buffer %10#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %92 = cmpi slt, %90, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %93 = addi %6#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %95:4 = fork [4] %94 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %96 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %97 = select %89#2[%81#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %98 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %99 = select %89#1[%95#3, %98] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %100 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %101 = andi %89#0, %100 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %104 = muli %95#1, %95#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %105 = buffer %10#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %106 = cmpi slt, %104, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %107 = addi %6#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %109 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %110 = select %103#2[%95#0, %109] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %111 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %112 = buffer %108#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %113 = select %103#1[%112, %111] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %114 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %115 = andi %103#0, %114 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %117:3 = fork [3] %116 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %118 = muli %108#1, %108#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %119 = cmpi slt, %118, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %120 = addi %6#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %121 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %122 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %123 = select %117#2[%121, %122] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %124 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %125 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %126 = select %117#1[%125, %124] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %127 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %128 = andi %117#0, %127 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %131 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult, %falseResult = cond_br %130#3, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %132 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %130#2, %132 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %133 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_2, %falseResult_3 = cond_br %130#1, %133 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %134 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %130#0, %134 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %135:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %136 = constant %135#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %137 = constant %135#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%137] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

