module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %7 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %8 = mux %6 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %22#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %13 = mux %12 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %17 = buffer %22#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %18 = mux %17 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = mux %22#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %21 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %35 = shli %18, %34#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %36 = buffer %10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %37 = shrui %36, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %39 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %40 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i2>
    %41 = andi %40, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %43 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %45 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %47 = ori %44, %46 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %49 = buffer %9#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %51 = shli %50, %34#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %53 = trunci %52#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %54 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %55 = shli %16#1, %27#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %57 = buffer %34#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %58 = shli %16#0, %57 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %59 = ori %58, %27#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %61 = cmpi ult, %48#2, %60#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %63 = subi %48#1, %60#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %64 = ori %56#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %65 = select %62#1[%48#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %66 = select %62#0[%56#0, %64] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %70 = buffer %34#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %71 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %72 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %74 = shli %73, %70 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %75 = shrui %53, %54 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %77 = trunci %76 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %78 = buffer %29#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %80 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i2>
    %81 = andi %80, %79 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %82 = extui %81 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %84 = ori %74, %83 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %86 = shli %52#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %87 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %88 = shli %69#1, %87 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %89 = buffer %88, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %91 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %92 = shli %69#0, %91 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %93 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %94 = ori %92, %93 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %95 = buffer %94, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %98 = cmpi ult, %85#2, %97#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %101 = buffer %85#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %102 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %103 = subi %101, %102 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %104 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %105 = ori %90#1, %104 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %106 = buffer %85#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %107 = select %100#1[%106, %103] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %108 = select %100#0[%90#0, %105] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %109 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i6>
    %111:2 = fork [2] %110 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %112 = buffer %111#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i6>
    %113 = trunci %112 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %114 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %115 = cmpi ult, %111#1, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %118:5 = fork [5] %117 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %118#1, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %119 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %120 = buffer %118#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %120, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %121 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %122 = buffer %118#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %122, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %118#0, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %123 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %118#4, %124 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %125:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %126 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %127 = constant %126 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %128 = shrui %125#1, %127 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %129 = xori %125#0, %128 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %130, %0#2 : <i32>, <>
  }
}

