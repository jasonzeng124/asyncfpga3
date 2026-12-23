module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %7 = mux %24#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %13 = mux %24#2 [%3#0, %12] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %17 = mux %24#3 [%3#1, %16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i5>
    %19 = mux %24#0 [%5, %18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %22 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %23 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %result, %index = control_merge [%0#3, %23]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %29:6 = fork [6] %28 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %36:6 = fork [6] %35 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %37 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %38 = shli %37, %36#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %39 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = trunci %39 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %41 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %42 = andi %40, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %43 = extui %42 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %44 = ori %38, %43 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %46 = shli %9#1, %36#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %48 = trunci %47#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %49 = constant %33#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %50 = shli %15#1, %29#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = shli %15#0, %36#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %53 = ori %52, %29#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %55 = cmpi ult, %45#2, %54#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %57 = subi %45#1, %54#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %58 = ori %51#1, %29#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %59 = select %56#1[%45#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %60 = select %56#0[%51#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %62 = shli %59, %36#2 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %63 = shrui %48, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %64 = trunci %63 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %65 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %66 = andi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %67 = extui %66 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %68 = ori %62, %67 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %70 = shli %47#1, %36#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %71 = shli %61#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %73 = shli %61#0, %36#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %74 = ori %73, %29#1 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %76 = cmpi ult, %69#2, %75#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %78 = subi %69#1, %75#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %79 = ori %72#1, %29#0 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %80 = select %77#1[%69#0, %78] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %81 = select %77#0[%72#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %82 = addi %21, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %84 = trunci %83#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %85 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %86 = cmpi ult, %83#1, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %87:5 = fork [5] %86 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %87#1, %70 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %87#2, %81 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %87#3, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %87#0, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %87#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %88:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %91 = shrui %88#1, %90 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %92 = xori %88#0, %91 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %93, %0#2 : <i32>, <>
  }
}

