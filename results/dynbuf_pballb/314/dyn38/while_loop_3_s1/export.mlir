module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%131, %addressResult, %dataResult) %130#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %5 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %7 = mux %4 [%2, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8:11 = fork [11] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %9 = mux %13#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %12:9 = fork [9] %11 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 6 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %30 = muli %8#9, %8#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %31 = cmpi slt, %30, %12#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %33 = addi %8#8, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %35 = muli %34#2, %34#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %36 = cmpi slt, %35, %12#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %37 = addi %8#7, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %39 = buffer %8#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %40 = buffer %32#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %41 = select %40[%34#1, %39] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %42 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %43 = select %32#1[%38#3, %42] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %44 = buffer %32#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %45 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %46 = andi %44, %45 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %47:3 = fork [3] %46 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %48 = muli %38#1, %38#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %49 = cmpi slt, %48, %12#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %50 = addi %8#5, %19 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %52 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %54 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %56 = buffer %47#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %58 = select %57[%53, %55] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %59 = select %47#1[%51#3, %43] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %60 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %61 = andi %47#0, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %65 = muli %51#1, %51#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %66 = cmpi slt, %65, %12#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %67 = addi %8#4, %21 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %71 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %73 = select %64#2[%72, %58] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %74 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %76 = select %64#1[%70#3, %75] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %77 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %79 = andi %64#0, %78 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %80:3 = fork [3] %79 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %81 = muli %70#1, %70#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %82 = buffer %12#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %83 = cmpi slt, %81, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %84 = addi %8#3, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %86 = select %80#2[%70#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %87 = select %80#1[%85#3, %76] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %88 = andi %80#0, %83 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %90:3 = fork [3] %89 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %91 = muli %85#1, %85#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %93 = cmpi slt, %92, %12#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %94 = addi %8#2, %25 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %95:4 = fork [4] %94 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %96 = select %90#2[%85#0, %86] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %97 = select %90#1[%95#3, %87] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %98 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %99 = andi %90#0, %98 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %100:3 = fork [3] %99 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %101 = muli %95#1, %95#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %102 = cmpi slt, %101, %12#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %103 = addi %8#1, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %104:4 = fork [4] %103 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %105 = select %100#2[%95#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %106 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %108 = buffer %100#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %109 = buffer %108, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %110 = select %109[%104#3, %107] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %111 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %112 = andi %100#0, %111 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %116 = muli %104#1, %104#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %117 = cmpi slt, %116, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %118 = addi %8#0, %29 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %119 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %121 = select %115#2[%104#0, %120] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %122 = select %115#1[%118, %110] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %123 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %125 = andi %115#0, %124 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %126:4 = fork [4] %125 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %126#3, %122 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %127 = buffer %12#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %126#2, %127 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %128 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_2, %falseResult_3 = cond_br %126#1, %129 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %126#0, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %130:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %131 = constant %130#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %132 = constant %130#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%132] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

