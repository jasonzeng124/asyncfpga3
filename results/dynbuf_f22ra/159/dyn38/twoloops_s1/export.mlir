module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %6 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = mux %20#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %11 = mux %20#1 [%6, %10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %14 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %15 = mux %20#2 [%trueResult_2, %14] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %18 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <>
    %result, %index = control_merge [%trueResult_4, %19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 7 : i32} : <>, <i32>
    %25 = shli %9#1, %24 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %26 = xori %9#0, %25 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %27 = addi %26, %13#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %28 = addi %13#0, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %30 = cmpi slt, %29#1, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %32 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %33 = buffer %31#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %31#2, %29#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %31#1, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_11 {handshake.name = "sink3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %31#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %34 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %35 = mux %index_15 [%34, %falseResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i8>
    %39 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %40 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %result_14, %index_15 = control_merge [%40, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %41 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %42:3 = fork [3] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = andi %38, %39 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i8>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i8>
    %46 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %47 = cmpi ugt, %45#1, %46 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i8>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %51 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %50#3, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_17 {handshake.name = "sink4"} : <i1>
    %52 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i8>
    %trueResult_18, %falseResult_19 = cond_br %50#1, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %50#0, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %falseResult_21 {handshake.name = "sink5"} : <i8>
    %trueResult_22, %falseResult_23 = cond_br %50#2, %42#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %53 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i8>
    %54 = mux %68#0 [%52, %53] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i8>, <i8>] to <i8>
    %55 = extui %54 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i8> to <i9>
    %56 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %57 = mux %68#2 [%trueResult_18, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %61 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i8>
    %62 = mux %68#1 [%trueResult_20, %61] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i8>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %65 = extui %64#0 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %66 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %result_24, %index_25 = control_merge [%trueResult_22, %67]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %68:3 = fork [3] %index_25 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 40503 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %74 = shrui %60#1, %72 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %75 = xori %60#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %76 = addi %75, %70 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %77 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i9>
    %78 = addi %77, %56 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i9>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i9>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i9> to <i8>
    %81 = cmpi ult, %79#1, %65 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i9>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %82#0, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i8>
    sink %falseResult_27 {handshake.name = "sink6"} : <i8>
    %83 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %83, %76 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %82#3, %64#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i8>
    sink %falseResult_31 {handshake.name = "sink7"} : <i8>
    %trueResult_32, %falseResult_33 = cond_br %82#2, %result_24 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %84 = mux %index_35 [%falseResult_19, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_23, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %84, %0#1 : <i32>, <>
  }
}

