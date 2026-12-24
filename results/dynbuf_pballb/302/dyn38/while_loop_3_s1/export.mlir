module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%112, %addressResult, %dataResult) %111#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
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
    %38 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %39 = select %30#2[%38, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %40 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %41 = buffer %36#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %42 = select %30#1[%41, %40] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %43 = andi %30#0, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %45 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %46 = cmpi slt, %45, %10#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %47 = addi %6#5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %49 = select %44#2[%36#0, %39] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %50 = select %44#1[%48#3, %42] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %51 = andi %44#0, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %54 = muli %48#1, %48#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %55 = cmpi slt, %54, %10#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %56 = addi %6#4, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %59 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %60 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %61 = select %53#2[%59, %60] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %62 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %63 = select %53#1[%58#3, %62] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %64 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %65 = andi %53#0, %64 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = muli %58#1, %58#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %68 = buffer %10#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %69 = cmpi slt, %67, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %70 = addi %6#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %72 = select %66#2[%58#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %73 = buffer %71#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %74 = select %66#1[%73, %63] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %75 = andi %66#0, %69 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %77 = muli %71#1, %71#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %78 = cmpi slt, %77, %10#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %79 = addi %6#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %80:4 = fork [4] %79 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %81 = select %76#2[%71#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %82 = select %76#1[%80#3, %74] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %83 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %84 = andi %76#0, %83 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %87 = muli %80#1, %80#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %88 = cmpi slt, %87, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %89 = addi %6#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %92 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %93 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %94 = select %86#2[%92, %93] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %95 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %96 = select %86#1[%91#3, %95] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %97 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %98 = andi %86#0, %97 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %100 = muli %91#1, %91#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %101 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %102 = cmpi slt, %100, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %103 = addi %6#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %104 = select %99#2[%91#0, %94] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %106 = select %99#1[%105, %96] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %107 = andi %99#0, %102 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %108#3, %106 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %109 = buffer %10#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %108#2, %109 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %110 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_2, %falseResult_3 = cond_br %108#1, %110 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %108#0, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %111:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %112 = constant %111#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %113 = constant %111#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%113] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

