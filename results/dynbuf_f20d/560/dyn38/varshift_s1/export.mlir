module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = buffer %9#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11 = trunci %10 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %13:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %19 = addi %9#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %23:6 = fork [6] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %25 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %27 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %23#2, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %28 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %23#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %23#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %23#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %23#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %29:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %31:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %37 = subi %falseResult_17, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %39 = addi %38#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %40 = shrui %39, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = shli %40, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %42 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %44 = constant %31#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %46 = mux %64#1 [%43, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %49:5 = fork [5] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %64#2 [%45, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %53:3 = fork [3] %52 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %54 = mux %64#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %57:5 = fork [5] %56 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %58 = mux %64#0 [%29#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %59 = mux %64#4 [%38#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %63 = mux %64#5 [%41, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%31#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %71:4 = fork [4] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %76:4 = fork [4] %75 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %81 = shrui %53#2, %76#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %83 = trunci %82#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %84 = constant %73#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %85 = andi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %86 = extui %85 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %87 = shli %53#1, %86 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %88 = shrui %57#4, %82#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %89 = xori %87, %88 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %90 = xori %82#1, %71#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %91 = shrsi %53#0, %90 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %92 = xori %89, %91 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %93 = xori %92, %49#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %96 = addi %49#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %97 = buffer %76#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %98 = shrui %95#2, %97 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %100 = trunci %99#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %101 = constant %73#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i3>
    %103 = andi %100, %102 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %104 = extui %103 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %105 = shli %95#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %106 = buffer %57#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %107 = shrui %106, %99#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %108 = xori %105, %107 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %109 = buffer %71#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %110 = xori %99#1, %109 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %111 = buffer %110, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %112 = shrsi %95#0, %111 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %113 = xori %108, %112 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %114 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %115 = xori %113, %114 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %118 = buffer %49#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %119 = addi %118, %78 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %120 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %121 = shrui %117#2, %120 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %123 = trunci %122#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %124 = constant %73#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i3>
    %126 = andi %123, %125 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %127 = extui %126 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %128 = shli %117#1, %127 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %129 = buffer %57#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %130 = shrui %129, %122#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %131 = xori %128, %130 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %132 = buffer %71#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %133 = xori %122#1, %132 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %134 = shrsi %117#0, %133 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %135 = xori %131, %134 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %136 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %138 = xori %137, %136 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %140 = addi %49#1, %80 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %141 = buffer %76#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %142 = shrui %139#2, %141 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %143:3 = fork [3] %142 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %144 = trunci %143#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %145 = constant %73#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %146 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i3>
    %147 = andi %144, %146 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %148 = extui %147 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %149 = shli %139#1, %148 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %150 = buffer %57#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %151 = shrui %150, %143#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %152 = xori %149, %151 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %153 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %154 = buffer %143#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %155 = xori %154, %153 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %156 = buffer %139#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %157 = shrsi %156, %155 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %158 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %159 = xori %158, %157 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %160 = buffer %140, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %161 = xori %159, %160 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %162 = addi %49#0, %66 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %164 = cmpi ne, %163#1, %62#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %166:7 = fork [7] %165 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %167 = buffer %163#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %166#6, %167 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %166#5, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %168 = buffer %57#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %166#4, %168 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %169 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i2>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %166#0, %170 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %171 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %166#3, %171 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %172 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %166#2, %173 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %174 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_30, %falseResult_31 = cond_br %166#1, %174 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %175 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %176 = constant %175 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %177 = addi %falseResult_29, %176 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %178 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %180 = mux %186#1 [%26#0, %179#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %181 = mux %186#2 [%26#1, %177] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = mux %186#3 [%28, %179#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = mux %186#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %184 = mux %186#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %185:2 = fork [2] %184 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %186:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %187:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %188 = constant %187#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %189 = cmpi ne, %185#1, %188 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %190:7 = fork [7] %189 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %190#1, %181 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %190#2, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %191 = constant %187#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %190#6, %191 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %192 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %190#3, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %190#0, %185#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %190#4, %187#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %190#5, %180 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %193 = mux %210#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %197 = mux %210#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %199:3 = fork [3] %198 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %200 = mux %210#3 [%192, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %201 = mux %210#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %205 = mux %210#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i2>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i2>
    %208:2 = fork [2] %207 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %209 = extui %208#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %210:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %211 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %212 = constant %211 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %213:2 = fork [2] %212 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %214 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %215 = constant %214 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %216 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %217 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %218 = constant %217 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %219 = shrui %199#2, %218 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %221:3 = fork [3] %220 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %222 = trunci %221#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %223 = constant %216 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %224 = andi %222, %223 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %225 = extui %224 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %226 = buffer %199#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %227 = shli %226, %225 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %228 = shrui %204#1, %221#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %229 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %230 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %231 = xori %229, %230 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %232 = xori %221#1, %215 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %233 = buffer %199#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %234 = shrsi %233, %232 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %236 = xori %231, %235 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %237 = xori %236, %196#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %238 = addi %196#0, %213#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %239 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %241 = addi %240, %213#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %242:2 = fork [2] %241 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %243 = cmpi ne, %242#1, %209 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %244:6 = fork [6] %243 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %244#5, %238 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %244#4, %237 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %244#3, %242#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %245 = buffer %204#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %244#2, %245 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %244#0, %208#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %246 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <>
    %trueResult_60, %falseResult_61 = cond_br %244#1, %246 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %247 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %247, %0#1 : <i32>, <>
  }
}

