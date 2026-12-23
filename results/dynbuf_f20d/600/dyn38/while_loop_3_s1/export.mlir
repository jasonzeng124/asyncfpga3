module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%57, %addressResult, %dataResult) %56#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %4 = mux %13#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %8 = mux %13#1 [%arg1, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %11:5 = fork [5] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%0#2, %12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 4 : i32} : <>, <i32>
    %22 = muli %6#5, %6#6 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %23 = cmpi slt, %22, %11#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %25 = addi %6#4, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %27 = muli %26#2, %26#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %28 = cmpi slt, %27, %11#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29 = addi %6#3, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %31 = buffer %6#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %32 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %33 = select %24#2[%32, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %34 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %35 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %36 = select %24#1[%35, %34] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %37 = andi %24#0, %28 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38:3 = fork [3] %37 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %39 = muli %30#1, %30#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %40 = cmpi slt, %39, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %41 = addi %6#1, %19 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %43 = select %38#2[%30#0, %33] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %44 = select %38#1[%42#3, %36] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %45 = andi %38#0, %40 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %47 = muli %42#1, %42#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %48 = cmpi slt, %47, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %49 = addi %6#0, %21 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %50 = select %46#2[%42#0, %43] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %51 = select %46#1[%49, %44] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %52 = andi %46#0, %48 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult, %falseResult = cond_br %53#3, %51 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %53#2, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %54 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_2, %falseResult_3 = cond_br %53#1, %54 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %53#0, %50 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %55 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %56:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %57 = constant %56#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %58 = constant %56#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%58] %55 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

