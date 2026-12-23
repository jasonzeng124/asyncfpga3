module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%112, %addressResult, %dataResult) %111#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %4 = mux %13#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %7:11 = fork [11] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = mux %13#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %11:9 = fork [9] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <>
    %result, %index = control_merge [%0#2, %12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %30 = muli %7#9, %7#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %31 = cmpi slt, %30, %11#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %33 = addi %7#8, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %35 = muli %34#2, %34#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %36 = cmpi slt, %35, %11#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %37 = addi %7#7, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %39 = buffer %7#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %40 = select %32#2[%34#1, %39] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %41 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %42 = select %32#1[%38#3, %41] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %43 = andi %32#0, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %46 = muli %38#1, %38#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %47 = cmpi slt, %46, %11#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %48 = addi %7#5, %19 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %50 = select %45#2[%38#0, %40] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %51 = select %45#1[%49#3, %42] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %52 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %53 = andi %45#0, %52 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %55 = muli %49#1, %49#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %57 = cmpi slt, %56, %11#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %58 = addi %7#4, %21 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %60 = select %54#2[%49#0, %50] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %61 = select %54#1[%59#3, %51] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %62 = andi %54#0, %57 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %64 = muli %59#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %65 = cmpi slt, %64, %11#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %66 = addi %7#3, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %68 = select %63#2[%59#0, %60] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %69 = select %63#1[%67#3, %61] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %70 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %72 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %74 = andi %71, %73 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %76 = muli %67#1, %67#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %77 = buffer %11#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %79 = cmpi slt, %78, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %80 = addi %7#2, %25 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %82 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %84 = select %75#2[%67#0, %83] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %85 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %87 = select %75#1[%81#3, %86] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %88 = andi %75#0, %79 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %89:3 = fork [3] %88 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %90 = muli %81#1, %81#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %91 = cmpi slt, %90, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %92 = addi %7#1, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %94 = select %89#2[%81#0, %84] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %95 = select %89#1[%93#3, %87] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %96 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %97 = andi %89#0, %96 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %100 = muli %93#1, %93#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %101 = cmpi slt, %100, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %102 = addi %7#0, %29 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %103 = select %99#2[%93#0, %94] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %104 = select %99#1[%102, %95] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %105 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %106 = andi %99#0, %105 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %107#3, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %108 = buffer %11#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %109 = buffer %107#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %109, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %110 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_2, %falseResult_3 = cond_br %107#1, %110 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %107#0, %103 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %111:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %112 = constant %111#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %113 = constant %111#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%113] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

