module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%109, %addressResult, %dataResult) %108#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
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
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %31 = addi %6#8, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %33 = muli %32#2, %32#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %34 = cmpi slt, %33, %10#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %35 = addi %6#7, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %37 = buffer %6#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %38 = select %30#2[%32#1, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = buffer %32#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %40 = select %30#1[%36#3, %39] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %41 = andi %30#0, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %43 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = cmpi slt, %43, %10#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = addi %6#5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %48 = select %42#2[%36#0, %38] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %49 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %50 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %51 = select %50[%47#3, %49] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %52 = andi %42#0, %44 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %55 = muli %47#1, %47#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %56 = buffer %10#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %57 = cmpi slt, %55, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %58 = addi %6#4, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %60 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %61 = select %54#2[%47#0, %60] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %62 = select %54#1[%59#3, %51] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %63 = andi %54#0, %57 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %65 = muli %59#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %66 = cmpi slt, %65, %10#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %67 = addi %6#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %68:4 = fork [4] %67 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %69 = select %64#2[%59#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %70 = select %64#1[%68#3, %62] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %71 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %72 = andi %64#0, %71 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %74 = muli %68#1, %68#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %75 = cmpi slt, %74, %10#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %76 = addi %6#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %79 = select %73#2[%68#0, %69] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %80 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %81 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %82 = select %81[%78#3, %80] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %83 = buffer %75, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %84 = andi %73#0, %83 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %87 = muli %78#1, %78#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %88 = buffer %10#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %89 = cmpi slt, %87, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %90 = addi %6#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %92 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %93 = select %86#2[%78#0, %92] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %94 = buffer %91#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %95 = select %86#1[%94, %82] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %96 = andi %86#0, %89 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %97:3 = fork [3] %96 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %98 = muli %91#1, %91#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %99 = cmpi slt, %98, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %100 = addi %6#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %101 = select %97#2[%91#0, %93] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %102 = select %97#1[%100, %95] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %103 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %104 = andi %97#0, %103 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %105:4 = fork [4] %104 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %105#3, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %106 = buffer %10#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %105#2, %106 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %107 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_2, %falseResult_3 = cond_br %105#1, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %105#0, %101 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %108:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %109 = constant %108#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %110 = constant %108#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%110] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

