module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %11:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:6 = fork [6] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %22 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %24 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %25 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %20#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %20#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %20#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %26:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %28:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %34 = subi %falseResult_17, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %33 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %31#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %31#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %41 = constant %28#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %43 = mux %61#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = mux %61#2 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %51 = mux %61#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %54:5 = fork [5] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = mux %61#0 [%26#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %56 = mux %61#4 [%35#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %60 = mux %61#5 [%38, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %68:4 = fork [4] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %78 = shrui %50#2, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %81 = constant %70#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %82 = andi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %83 = extui %82 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %84 = shli %50#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %85 = shrui %54#4, %79#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %86 = xori %84, %85 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %87 = xori %79#1, %68#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %88 = shrsi %50#0, %87 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %89 = xori %86, %88 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %90 = xori %89, %46#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %92 = addi %46#3, %65 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %93 = shrui %91#2, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %95 = trunci %94#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %96 = constant %70#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %97 = andi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %98 = extui %97 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %99 = shli %91#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %100 = shrui %54#3, %94#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %101 = xori %99, %100 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %102 = buffer %68#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %103 = xori %94#1, %102 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %104 = shrsi %91#0, %103 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %105 = xori %101, %104 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %106 = xori %105, %92 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %108 = addi %46#2, %75 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %109 = shrui %107#2, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %111 = trunci %110#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %112 = constant %70#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %113 = andi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %114 = extui %113 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %115 = shli %107#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %116 = shrui %54#2, %110#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %117 = xori %115, %116 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %118 = xori %110#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %119 = shrsi %107#0, %118 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %120 = xori %117, %119 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %121 = xori %120, %108 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %124 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %125 = addi %124, %77 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %126 = buffer %73#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %127 = shrui %123#2, %126 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %129 = trunci %128#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %130 = buffer %70#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %131 = constant %130 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %132 = andi %129, %131 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %133 = extui %132 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %134 = shli %123#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %135 = buffer %54#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %136 = shrui %135, %128#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %137 = xori %134, %136 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %138 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %139 = xori %128#1, %138 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %140 = shrsi %123#0, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %141 = xori %137, %140 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %142 = xori %141, %125 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %143 = buffer %46#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %144 = addi %143, %63 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %146 = cmpi ne, %145#1, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %147:7 = fork [7] %146 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %147#6, %145#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %147#5, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %148 = buffer %54#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %147#4, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %149 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i2>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %147#0, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %147#3, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %151 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %147#2, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %153 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_30, %falseResult_31 = cond_br %147#1, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %154 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %155 = constant %154 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %156 = addi %falseResult_29, %155 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %157:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %158 = mux %164#1 [%23#0, %157#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %164#2 [%23#1, %156] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = mux %164#3 [%25, %157#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = mux %164#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %162 = mux %164#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %164:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %165:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %166 = constant %165#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %167 = cmpi ne, %163#1, %166 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %168:7 = fork [7] %167 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %168#1, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %168#2, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %169 = constant %165#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %168#6, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %170 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %168#3, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %168#0, %163#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %168#4, %165#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %168#5, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %171 = mux %190#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %175 = mux %190#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %178:3 = fork [3] %177 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %179 = mux %190#3 [%170, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = buffer %190#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i1>
    %181 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %182 = mux %180 [%trueResult_40, %181] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %184:2 = fork [2] %183 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %185 = mux %190#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i2>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i2>
    %188:2 = fork [2] %187 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %189 = extui %188#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %190:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %191 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %192 = constant %191 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %193:2 = fork [2] %192 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %194 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %195 = constant %194 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %196 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %197 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %198 = constant %197 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %199 = shrui %178#2, %198 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %200:3 = fork [3] %199 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %201 = trunci %200#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %202 = constant %196 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %203 = andi %201, %202 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %204 = extui %203 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %205 = shli %178#1, %204 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %206 = shrui %184#1, %200#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %207 = xori %205, %206 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %208 = xori %200#1, %195 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %209 = shrsi %178#0, %208 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %210 = xori %207, %209 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %211 = xori %210, %174#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %212 = addi %174#0, %193#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %213 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %215 = addi %214, %193#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %216:2 = fork [2] %215 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %217 = cmpi ne, %216#1, %189 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %218:6 = fork [6] %217 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %218#5, %212 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %218#4, %211 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %218#3, %216#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %218#2, %184#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %218#0, %188#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %219 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <>
    %trueResult_60, %falseResult_61 = cond_br %218#1, %219 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %220 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %220, %0#1 : <i32>, <>
  }
}

