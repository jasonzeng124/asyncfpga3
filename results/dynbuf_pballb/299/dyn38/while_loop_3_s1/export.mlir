module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%124, %addressResult, %dataResult) %123#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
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
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %38 = buffer %6#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %39 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %40 = select %31#2[%39, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %41 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %42 = buffer %37#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %43 = select %31#1[%42, %41] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %44 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %45 = andi %31#0, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %47 = muli %37#1, %37#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %48 = cmpi slt, %47, %10#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %49 = addi %6#5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %52 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %53 = select %46#2[%52, %40] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %54 = select %46#1[%51#3, %43] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %55 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %56 = andi %46#0, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %59 = muli %51#1, %51#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %60 = buffer %10#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %61 = cmpi slt, %59, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %62 = addi %6#4, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %65 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %66 = select %58#2[%51#0, %65] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %67 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %68 = select %58#1[%64#3, %67] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %69 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %70 = andi %58#0, %69 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %72 = muli %64#1, %64#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %73 = buffer %10#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %74 = cmpi slt, %72, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %75 = addi %6#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %78 = select %71#2[%64#0, %66] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %79 = select %71#1[%77#3, %68] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %80 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %81 = andi %71#0, %80 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %83:3 = fork [3] %82 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %84 = muli %77#1, %77#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %85 = buffer %10#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %86 = cmpi slt, %84, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %87 = addi %6#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %89:4 = fork [4] %88 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %90 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %91 = select %83#2[%77#0, %90] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %92 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %93 = select %83#1[%89#3, %92] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %94 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %95 = andi %83#0, %94 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %96:3 = fork [3] %95 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %97 = muli %89#1, %89#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %98 = buffer %10#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %99 = cmpi slt, %97, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %100 = addi %6#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %102:4 = fork [4] %101 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %103 = select %96#2[%89#0, %91] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %104 = select %96#1[%102#3, %93] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %105 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %106 = andi %96#0, %105 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %108:3 = fork [3] %107 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %109 = muli %102#1, %102#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %110 = buffer %10#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %111 = cmpi slt, %109, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %112 = addi %6#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %113 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %114 = select %108#2[%102#0, %113] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %115 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %116 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %117 = select %108#1[%116, %115] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %118 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %119 = andi %108#0, %118 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %120#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %121 = buffer %10#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %120#2, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %122 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_2, %falseResult_3 = cond_br %120#1, %122 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %120#0, %114 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %123:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %124 = constant %123#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %125 = constant %123#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%125] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

