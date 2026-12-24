module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:7 = fork [7] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#6 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1150833019 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:7 = fork [7] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -59837582 : i27} : <>, <i27>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i27>
    %9 = extsi %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i27> to <i30>
    %10 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %11 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %12 = extui %10 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i30> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#6, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    %13 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -368449945 : i30} : <>, <i30>
    %trueResult_4, %falseResult_5 = cond_br %5#2, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i30>
    %14 = extsi %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extsi2"} : <i30> to <i31>
    %15 = extsi %trueResult_4 {handshake.bb = 0 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %16 = extui %14 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i31> to <i32>
    %17 = extui %15 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %5#5, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %5#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %5#3, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %18 = mux %36#0 [%7, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %36#1 [%12, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %23 = mux %36#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = mux %36#3 [%17, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %28 = mux %36#4 [%trueResult_6, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %32 = mux %36#5 [%trueResult_8, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%trueResult_10, %trueResult_24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %36:6 = fork [6] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %41 = xori %27#1, %31#1 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %42 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %44 = addi %43, %41 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %45 = shrui %22#1, %40 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %46 = addi %44, %45 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %47 = addi %18, %38 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %51 = cmpi slt, %50#1, %35#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %52:7 = fork [7] %51 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %52#6, %50#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink2"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %52#5, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %52#4, %27#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %52#3, %31#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %52#2, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %52#1, %35#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink3"} : <i32>
    %53 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_24, %falseResult_25 = cond_br %52#0, %54 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %55 = mux %59#0 [%falseResult_7, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = mux %59#1 [%16, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = mux %59#2 [%falseResult_3, %falseResult_17] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %59#3 [%11, %falseResult_15] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_26, %index_27 = control_merge [%falseResult_11, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %59:4 = fork [4] %index_27 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    sink %result_26 {handshake.name = "sink4"} : <>
    %60 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %61 = constant %60 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %63 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %66 = shli %56, %63 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %67 = shli %55, %61 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %68 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %69 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %70 = xori %68, %69 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i32>
    %71 = shli %58, %65 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %73 = xori %70, %72 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %75 = xori %74, %57 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %75, %0#3 : <i32>, <>
  }
}

