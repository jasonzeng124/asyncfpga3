module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %20#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = mux %20#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = mux %20#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = mux %20#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %25:6 = fork [6] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %32:6 = fork [6] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %33 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %35 = shli %34, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %36 = shrui %9, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %38 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %35, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %45 = shli %44, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %48 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %49 = shli %14#1, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %51 = shli %14#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %52 = ori %51, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %54 = cmpi ult, %43#2, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = subi %43#1, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %57 = ori %50#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %58 = select %55#1[%43#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = select %55#0[%50#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %61 = shli %58, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %62 = buffer %48, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %63 = shrui %47, %62 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %64 = trunci %63 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %65 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %67 = andi %64, %66 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %68 = extui %67 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %69 = ori %61, %68 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %72 = shli %46#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %73 = shli %60#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %75 = shli %60#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %76 = ori %75, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %79 = cmpi ult, %71#2, %78#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %81 = subi %71#1, %78#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %82 = ori %74#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %83 = select %80#1[%71#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %84 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %85 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %86 = select %80#0[%84, %85] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %87 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i6>
    %88 = addi %87, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %90 = trunci %89#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %91 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %92 = cmpi ult, %89#1, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %93:5 = fork [5] %92 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %94 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %trueResult, %falseResult = cond_br %93#1, %94 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %93#2, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %93#3, %83 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %93#0, %90 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %95 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %93#4, %95 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %96:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %99 = shrui %96#1, %98 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %100 = xori %96#0, %99 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %101, %0#2 : <i32>, <>
  }
}

