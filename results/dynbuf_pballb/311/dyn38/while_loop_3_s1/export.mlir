module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%93, %addressResult, %dataResult) %92#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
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
    %37 = buffer %6#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %38 = select %30#2[%32#1, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = buffer %32#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %40 = select %30#1[%36#3, %39] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %41 = andi %30#0, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %43 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = cmpi slt, %43, %10#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = addi %6#5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %47 = select %42#2[%36#0, %38] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %48 = select %42#1[%46#3, %40] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %49 = andi %42#0, %44 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %51 = muli %46#1, %46#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %52 = cmpi slt, %51, %10#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %53 = addi %6#4, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %55 = select %50#2[%46#0, %47] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %56 = select %50#1[%54#3, %48] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %57 = andi %50#0, %52 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %59 = muli %54#1, %54#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %60 = cmpi slt, %59, %10#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %61 = addi %6#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %63 = select %58#2[%54#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %64 = select %58#1[%62#3, %56] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %65 = andi %58#0, %60 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %67 = muli %62#1, %62#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %68 = cmpi slt, %67, %10#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %69 = addi %6#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %71 = select %66#2[%62#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %72 = select %66#1[%70#3, %64] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %73 = andi %66#0, %68 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %74:3 = fork [3] %73 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %75 = muli %70#1, %70#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %76 = cmpi slt, %75, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %77 = addi %6#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %79 = select %74#2[%70#0, %71] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %80 = select %74#1[%78#3, %72] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %81 = andi %74#0, %76 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %83 = muli %78#1, %78#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %84 = cmpi slt, %83, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %85 = addi %6#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %86 = select %82#2[%78#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %87 = select %82#1[%85, %80] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %88 = andi %82#0, %84 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %89:4 = fork [4] %88 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %89#3, %87 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %89#2, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %90 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_2, %falseResult_3 = cond_br %89#1, %91 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %89#0, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %92:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %93 = constant %92#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %94 = constant %92#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%94] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

