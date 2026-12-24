module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:7 = fork [7] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#6 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1150833019 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:7 = fork [7] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -59837582 : i27} : <>, <i27>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i27>
    %10 = extsi %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i27> to <i30>
    %11 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %12 = extui %10 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %13 = extui %11 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i30> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#6, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    %14 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -368449945 : i30} : <>, <i30>
    %trueResult_4, %falseResult_5 = cond_br %6#2, %14 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i30>
    %15 = extsi %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extsi2"} : <i30> to <i31>
    %16 = extsi %trueResult_4 {handshake.bb = 0 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %17 = extui %15 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i31> to <i32>
    %18 = extui %16 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %6#5, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %6#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %6#3, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %19 = mux %34#0 [%8, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = mux %34#1 [%13, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %23 = mux %34#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = mux %34#3 [%18, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %27 = mux %34#4 [%trueResult_6, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %30 = mux %34#5 [%trueResult_8, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%trueResult_10, %trueResult_24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %34:6 = fork [6] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %39 = xori %26#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %40 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %42 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %43 = addi %41, %42 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %44 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %45 = shrui %44, %38 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %46 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %47 = addi %46, %45 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %48 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %50 = addi %49, %36 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %53 = cmpi slt, %52#1, %33#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %55:7 = fork [7] %54 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %56 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %55#6, %56 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink2"} : <i32>
    %57 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %55#5, %57 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %58 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %55#4, %58 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %59 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %55#3, %59 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %60 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %55#2, %60 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %61 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %55#1, %61 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink3"} : <i32>
    %62 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_24, %falseResult_25 = cond_br %55#0, %62 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %63 = mux %67#0 [%falseResult_7, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %67#1 [%17, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = mux %67#2 [%falseResult_3, %falseResult_17] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %67#3 [%12, %falseResult_15] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_26, %index_27 = control_merge [%falseResult_11, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %67:4 = fork [4] %index_27 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    sink %result_26 {handshake.name = "sink4"} : <>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %69 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %71 = constant %70 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %74 = shli %64, %71 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %75 = shli %63, %69 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %76 = xori %74, %75 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i32>
    %77 = shli %66, %73 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i32>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %79 = xori %78, %77 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %81 = xori %80, %65 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %81, %0#3 : <i32>, <>
  }
}

