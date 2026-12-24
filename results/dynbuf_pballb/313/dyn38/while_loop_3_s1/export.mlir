module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%132, %addressResult, %dataResult) %131#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = mux %10#0 [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:11 = fork [11] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %10#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %9:9 = fork [9] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 6 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %27 = muli %5#9, %5#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %30 = cmpi slt, %29, %9#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %32 = addi %5#8, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %34 = buffer %33#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %36 = buffer %33#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %38 = muli %35, %37 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %39 = cmpi slt, %38, %9#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %40 = addi %5#7, %14 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %44 = buffer %5#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %45 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %46 = select %31#2[%45, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %48 = select %31#1[%43#3, %47] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %49 = andi %31#0, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %52 = muli %43#1, %43#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %53 = cmpi slt, %52, %9#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %54 = buffer %5#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %55 = addi %54, %16 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %56:4 = fork [4] %55 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %57 = select %51#2[%43#0, %46] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %58 = select %51#1[%56#3, %48] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %59 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %60 = andi %51#0, %59 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %62 = muli %56#1, %56#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %63 = cmpi slt, %62, %9#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %64 = addi %5#4, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %68 = select %61#2[%56#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %69 = select %61#1[%67#3, %58] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %70 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %71 = andi %61#0, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %74:3 = fork [3] %73 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %75 = muli %67#1, %67#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %76 = cmpi slt, %75, %9#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %77 = addi %5#3, %20 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %80 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %82 = select %74#2[%67#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %83 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %85 = select %74#1[%79#3, %84] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %86 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %88 = andi %74#0, %87 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %89:3 = fork [3] %88 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %90 = muli %79#1, %79#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %91 = cmpi slt, %90, %9#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %92 = buffer %5#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %93 = addi %92, %22 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %95 = select %89#2[%79#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %96 = select %89#1[%94#3, %85] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %97 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %98 = andi %89#0, %97 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %100 = muli %94#1, %94#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %101 = cmpi slt, %100, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %102 = addi %5#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %104:4 = fork [4] %103 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %105 = select %99#2[%94#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %106 = select %99#1[%104#3, %96] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %109 = andi %99#0, %108 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %110:3 = fork [3] %109 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %111 = muli %104#1, %104#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %112 = cmpi slt, %111, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %113 = addi %5#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %114 = select %110#2[%104#0, %105] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %115 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %117 = buffer %110#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %119 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %120 = select %118[%119, %116] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %121 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %123 = andi %110#0, %122 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %126:4 = fork [4] %125 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %126#3, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %127 = buffer %9#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %126#2, %127 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %128 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_2, %falseResult_3 = cond_br %126#1, %129 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %130 = buffer %114, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %126#0, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %131:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %132 = constant %131#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %133 = constant %131#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%133] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

