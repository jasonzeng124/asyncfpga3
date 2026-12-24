module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], resNames = ["out0", "end"]} {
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
    %7 = mux %19#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %19#1 [%6, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %15 = mux %19#2 [%trueResult_2, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 7 : i32} : <>, <i32>
    %24 = shli %10#1, %23 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %25 = xori %10#0, %24 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %26 = addi %25, %14#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = addi %14#0, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %29 = cmpi slt, %28#1, %18#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %30#3, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %30#2, %28#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %30#1, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_11 {handshake.name = "sink3"} : <i32>
    %31 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %30#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %33 = mux %index_15 [%falseResult, %falseResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %37 = trunci %36#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i8>
    %38 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %39 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %41:3 = fork [3] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %43 = andi %37, %38 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i8>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i8>
    %45 = constant %41#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %46 = cmpi ugt, %44#1, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i8>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %48 = constant %41#1 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %47#3, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_17 {handshake.name = "sink4"} : <i1>
    %49 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i8>
    %trueResult_18, %falseResult_19 = cond_br %47#1, %36#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %47#0, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %falseResult_21 {handshake.name = "sink5"} : <i8>
    %trueResult_22, %falseResult_23 = cond_br %47#2, %41#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %50 = mux %64#0 [%49, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i8>, <i8>] to <i8>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i8>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i8>
    %53 = extui %52 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i8> to <i9>
    %54 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %55 = mux %64#2 [%trueResult_18, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %64#1 [%trueResult_20, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i8>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i8>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %63 = extui %62#0 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %result_24, %index_25 = control_merge [%trueResult_22, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:3 = fork [3] %index_25 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 40503 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %70 = shrui %58#1, %68 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %71 = xori %58#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %72 = addi %71, %66 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %73 = addi %53, %54 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i9>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i9>
    %75 = trunci %74#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i9> to <i8>
    %76 = cmpi ult, %74#1, %63 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i9>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %77#0, %75 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i8>
    sink %falseResult_27 {handshake.name = "sink6"} : <i8>
    %trueResult_28, %falseResult_29 = cond_br %77#1, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %77#3, %62#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i8>
    sink %falseResult_31 {handshake.name = "sink7"} : <i8>
    %78 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_32, %falseResult_33 = cond_br %77#2, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %80 = mux %index_35 [%falseResult_19, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_23, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %81 = buffer %result_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer22"} : <>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer23"} : <>
    sink %82 {handshake.name = "sink8"} : <>
    %83 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %84, %0#1 : <i32>, <>
  }
}

