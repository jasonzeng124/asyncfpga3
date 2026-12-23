module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%99, %addressResult, %dataResult) %98#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = mux %10#0 [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:11 = fork [11] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %10#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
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
    %28 = cmpi slt, %27, %9#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %30 = addi %5#8, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %32 = muli %31#2, %31#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33 = cmpi slt, %32, %9#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %34 = addi %5#7, %14 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %36 = buffer %5#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %37 = select %29#2[%31#1, %36] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %38 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %39 = buffer %35#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %40 = select %29#1[%39, %38] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %41 = andi %29#0, %33 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %43 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = cmpi slt, %43, %9#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = addi %5#5, %16 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %47 = select %42#2[%35#0, %37] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %48 = buffer %46#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %49 = select %42#1[%48, %40] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %50 = andi %42#0, %44 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %52 = muli %46#1, %46#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %53 = cmpi slt, %52, %9#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %54 = addi %5#4, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %56 = select %51#2[%46#0, %47] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %57 = buffer %55#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %58 = select %51#1[%57, %49] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %59 = andi %51#0, %53 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %61 = muli %55#1, %55#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %62 = cmpi slt, %61, %9#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %63 = addi %5#3, %20 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %65 = select %60#2[%55#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %66 = buffer %64#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %67 = select %60#1[%66, %58] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %68 = andi %60#0, %62 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %70 = muli %64#1, %64#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %71 = cmpi slt, %70, %9#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %72 = addi %5#2, %22 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %74 = select %69#2[%64#0, %65] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %75 = buffer %73#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %76 = select %69#1[%75, %67] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %77 = andi %69#0, %71 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %79 = muli %73#1, %73#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %80 = cmpi slt, %79, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %81 = addi %5#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %82:4 = fork [4] %81 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %83 = select %78#2[%73#0, %74] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %84 = buffer %82#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %85 = select %78#1[%84, %76] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %86 = andi %78#0, %80 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %87:3 = fork [3] %86 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %88 = muli %82#1, %82#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %89 = cmpi slt, %88, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %90 = buffer %5#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %91 = addi %90, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %92 = select %87#2[%82#0, %83] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %93 = select %87#1[%91, %85] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %94 = andi %87#0, %89 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %95:4 = fork [4] %94 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %95#3, %93 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %95#2, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %96 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %97 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_2, %falseResult_3 = cond_br %95#1, %97 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %95#0, %92 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %98:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %99 = constant %98#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %100 = constant %98#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%100] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

