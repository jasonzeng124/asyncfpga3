module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %18#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %18#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = mux %18#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %18#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = extui %15 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %17 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %23:6 = fork [6] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %30:6 = fork [6] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %31 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %33 = shli %32, %30#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %34 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %36 = constant %25#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %37 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %38 = extui %37 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %39 = ori %33, %38 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = shli %9#1, %30#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %43 = trunci %42#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %44 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %45 = buffer %13#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %47 = shli %46, %23#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %49 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %51 = shli %50, %30#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %52 = ori %51, %23#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %54 = cmpi ult, %40#2, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = subi %40#1, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %57 = ori %48#1, %23#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %58 = select %55#1[%40#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = select %55#0[%48#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %61 = buffer %30#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %62 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %64 = shli %63, %61 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %65 = shrui %43, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %66 = trunci %65 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %67 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %68 = andi %66, %67 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i2>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i2>
    %71 = extui %70 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %72 = ori %64, %71 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %74 = shli %42#1, %30#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %75 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %76 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %78 = shli %77, %75 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %80 = shli %60#0, %30#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %81 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %84 = ori %83, %81 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %86 = cmpi ult, %73#2, %85#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %88 = subi %73#1, %85#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %89 = buffer %23#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %90 = ori %79#1, %89 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %91 = select %87#1[%73#0, %88] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %92 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %93 = select %87#0[%79#0, %92] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %94 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i6>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i6>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %98 = trunci %97#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %99 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %100 = cmpi ult, %97#1, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %101:5 = fork [5] %100 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %102 = buffer %74, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %trueResult, %falseResult = cond_br %101#1, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %101#2, %93 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %101#3, %91 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %101#0, %98 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %103 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %101#4, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %105:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %106 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %107 = constant %106 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %108 = shrui %105#1, %107 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %109 = xori %105#0, %108 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %110, %0#2 : <i32>, <>
  }
}

