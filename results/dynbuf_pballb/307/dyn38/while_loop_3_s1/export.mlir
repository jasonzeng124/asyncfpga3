module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%93, %addressResult, %dataResult) %92#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = mux %12#0 [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:11 = fork [11] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = mux %12#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %10:9 = fork [9] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %result, %index = control_merge [%0#2, %11]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 6 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %29 = muli %6#9, %6#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = cmpi slt, %29, %10#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %32 = addi %6#8, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %34 = muli %33#2, %33#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35 = cmpi slt, %34, %10#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %36 = addi %6#7, %16 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %38 = buffer %6#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %39 = select %31#2[%33#1, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %40 = buffer %33#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %41 = select %31#1[%37#3, %40] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %42 = andi %31#0, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %44 = muli %37#1, %37#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %45 = cmpi slt, %44, %10#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %46 = addi %6#5, %18 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %48 = select %43#2[%37#0, %39] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %49 = select %43#1[%47#3, %41] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %50 = andi %43#0, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %52 = muli %47#1, %47#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %53 = cmpi slt, %52, %10#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %54 = addi %6#4, %20 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %56 = select %51#2[%47#0, %48] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %57 = select %51#1[%55#3, %49] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %58 = andi %51#0, %53 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %60 = muli %55#1, %55#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %61 = cmpi slt, %60, %10#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %62 = addi %6#3, %22 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %64 = select %59#2[%55#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %65 = select %59#1[%63#3, %57] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %66 = andi %59#0, %61 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %68 = muli %63#1, %63#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %69 = cmpi slt, %68, %10#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %70 = addi %6#2, %24 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %72 = select %67#2[%63#0, %64] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %73 = select %67#1[%71#3, %65] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %74 = andi %67#0, %69 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %75:3 = fork [3] %74 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %76 = muli %71#1, %71#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %77 = cmpi slt, %76, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %78 = addi %6#1, %26 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %80 = select %75#2[%71#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %81 = select %75#1[%79#3, %73] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %82 = andi %75#0, %77 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %83:3 = fork [3] %82 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %84 = muli %79#1, %79#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %85 = cmpi slt, %84, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %86 = addi %6#0, %28 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %87 = select %83#2[%79#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %88 = select %83#1[%86, %81] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %89 = andi %83#0, %85 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %90#3, %88 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %90#2, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %91 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_2, %falseResult_3 = cond_br %90#1, %91 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %90#0, %87 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %92:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %93 = constant %92#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %94 = constant %92#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%94] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

