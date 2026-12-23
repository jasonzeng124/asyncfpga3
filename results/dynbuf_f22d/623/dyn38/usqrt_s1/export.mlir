module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %20#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %20#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %20#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %20#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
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
    %33 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %35 = shli %34, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %36 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %38 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %39 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i2>
    %40 = andi %39, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %35, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = buffer %9#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %45 = shli %44, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %48 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %49 = buffer %15#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %50 = shli %49, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = shli %15#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %53 = ori %52, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %57 = buffer %43#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %59 = cmpi ult, %58, %56#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %61 = buffer %43#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %63 = subi %62, %56#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %64 = ori %51#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %65 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %66 = select %60#1[%65, %63] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %67 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %68 = select %60#0[%51#0, %67] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %69 = buffer %68, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %72 = buffer %32#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %73 = shli %66, %72 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %74 = shrui %47, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %75 = trunci %74 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %76 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %77 = andi %75, %76 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %78 = extui %77 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %79 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %80 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %81 = ori %79, %80 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %83 = shli %46#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %84 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %85 = shli %71#1, %84 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %89 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %90 = shli %71#0, %89 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %91 = buffer %25#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %92 = ori %90, %91 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %96 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %98 = cmpi ult, %97, %95#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %100 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %102 = subi %101, %95#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %103 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %104 = ori %88#1, %103 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %105 = buffer %82#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %106 = select %99#1[%105, %102] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %107 = select %99#0[%88#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %108 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i6>
    %109 = addi %108, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %111 = trunci %110#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %112 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %113 = cmpi ult, %110#1, %112 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %116:5 = fork [5] %115 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %117 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %trueResult, %falseResult = cond_br %116#1, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %116#2, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %116#3, %106 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %118 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %116#0, %118 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %119 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_6, %falseResult_7 = cond_br %116#4, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %121:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %122 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %123 = constant %122 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %124 = shrui %121#1, %123 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %125 = xori %121#0, %124 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %126, %0#2 : <i32>, <>
  }
}

