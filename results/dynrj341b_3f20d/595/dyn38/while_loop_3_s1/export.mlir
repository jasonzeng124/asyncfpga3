module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%66, %addressResult, %dataResult) %65#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = mux %11#0 [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = mux %11#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %10:5 = fork [5] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 4 : i32} : <>, <i32>
    %20 = muli %6#5, %6#6 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %21 = cmpi slt, %20, %10#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %24 = addi %6#4, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %26 = muli %25#2, %25#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %27 = cmpi slt, %26, %10#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = addi %6#3, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %30 = buffer %6#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %31 = buffer %25#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %32 = select %23#2[%31, %30] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33 = buffer %25#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %34 = buffer %29#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %35 = select %23#1[%34, %33] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %36 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %37 = andi %23#0, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38:3 = fork [3] %37 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %39 = muli %29#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %40 = cmpi slt, %39, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %41 = addi %6#1, %17 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %44 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %45 = select %38#2[%44, %32] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %46 = select %38#1[%43#3, %35] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %47 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %48 = andi %38#0, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %51 = muli %43#1, %43#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %52 = buffer %10#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %53 = cmpi slt, %51, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %54 = addi %6#0, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %55 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %56 = select %50#2[%43#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %57 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %58 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %59 = select %50#1[%58, %57] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %60 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %61 = andi %50#0, %60 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult, %falseResult = cond_br %62#3, %59 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %63 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %62#2, %63 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %64 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_2, %falseResult_3 = cond_br %62#1, %64 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %62#0, %56 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %65:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %66 = constant %65#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %67 = constant %65#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%67] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

