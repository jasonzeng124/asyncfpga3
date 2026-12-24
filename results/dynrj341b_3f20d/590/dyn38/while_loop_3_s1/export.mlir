module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%112, %addressResult, %dataResult) %111#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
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
    %37 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %38 = select %29#2[%37, %36] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %40 = select %29#1[%35#3, %39] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %41 = andi %29#0, %33 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %43 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = cmpi slt, %43, %9#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = addi %5#5, %16 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %47 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %48 = select %42#2[%47, %38] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %49 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %50 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %51 = buffer %46#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %52 = select %50[%51, %49] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %53 = andi %42#0, %44 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %55 = muli %46#1, %46#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %56 = cmpi slt, %55, %9#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %57 = addi %5#4, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %60 = select %54#2[%46#0, %48] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %61 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %62 = select %61[%59#3, %52] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %63 = andi %54#0, %56 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %66 = muli %59#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %67 = buffer %9#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %68 = cmpi slt, %66, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = addi %5#3, %20 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %72 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %73 = select %65#2[%59#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %74 = select %65#1[%71#3, %62] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %75 = andi %65#0, %68 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %77 = muli %71#1, %71#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %78 = buffer %9#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %79 = cmpi slt, %77, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %80 = buffer %5#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %81 = addi %80, %22 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %82:4 = fork [4] %81 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %83 = select %76#2[%71#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %84 = select %76#1[%82#3, %74] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %85 = andi %76#0, %79 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %87 = muli %82#1, %82#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %88 = buffer %9#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %89 = cmpi slt, %87, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %90 = addi %5#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %92 = select %86#2[%82#0, %83] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %93 = select %86#1[%91#3, %84] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %94 = andi %86#0, %89 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %96:3 = fork [3] %95 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %97 = muli %91#1, %91#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %98 = cmpi slt, %97, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %99 = addi %5#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %100 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %101 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %102 = select %96#2[%100, %101] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %103 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %104 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %105 = select %96#1[%104, %103] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %106 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %107 = andi %96#0, %106 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %108#3, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %109 = buffer %9#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %108#2, %109 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %110 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_2, %falseResult_3 = cond_br %108#1, %110 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %108#0, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %111:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %112 = constant %111#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %113 = constant %111#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%113] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

