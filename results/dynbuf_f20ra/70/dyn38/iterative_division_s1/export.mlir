module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %8:4 = fork [4] %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9:4 = fork [4] %falseResult_5 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -1 : i32} : <>, <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %14 = constant %10#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %16 = cmpi sgt, %8#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %17 = subi %15#1, %8#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %18 = select %16[%8#1, %17] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %20 = cmpi sgt, %9#3, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %21 = subi %15#0, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %22 = select %20[%9#1, %21] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %24 = cmpi slt, %19#1, %23#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i1>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %27 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %28 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#5, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#4, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %26#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %26#1, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %30 = mux %38#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %38#1 [%28, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %38#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %38#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %38#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %37:3 = fork [3] %36 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %38:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %41 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %43 = subi %42, %37#2 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %45 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %46 = addi %45, %40 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %47 = cmpi slt, %44#1, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %48:6 = fork [6] %47 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i1>
    %49 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %48#5, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %50 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %48#4, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %52 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %48#3, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %54 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_24, %falseResult_25 = cond_br %48#2, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %48#1, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %48#0, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %55 = mux %60#0 [%29, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = mux %60#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %60#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = xori %58, %59 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %66 = cmpi slt, %65, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i32>
    %67 = subi %63#0, %57#1 {handshake.bb = 3 : ui32, handshake.name = "subi3"} : <i32>
    %68 = select %66[%67, %57#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %69 = mux %index_33 [%7, %68] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %69, %0#1 : <i32>, <>
  }
}

