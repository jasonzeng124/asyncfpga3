module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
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
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %12 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %23 = cmpi ult, %21, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24:6 = fork [6] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %26 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %28 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %29 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %30 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %24#5, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %24#0, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %24#4, %15#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %24#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %32 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i2>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i2>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %36 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %44 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %46 = subi %45, %35 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %48 = addi %47#1, %43 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %49 = shrui %48, %41#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %50 = shli %49, %41#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %51 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %53 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %55 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %57 = mux %75#1 [%52, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %60:5 = fork [5] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = mux %75#2 [%54, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = mux %75#3 [%56, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %68:5 = fork [5] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %69 = mux %75#0 [%34#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %70 = mux %75#4 [%47#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %74 = mux %75#5 [%50, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%38#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %75:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %84:4 = fork [4] %83 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %87:4 = fork [4] %86 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %92 = shrui %64#2, %87#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %94 = trunci %93#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %95 = constant %84#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %96 = andi %94, %95 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %97 = extui %96 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %98 = shli %64#1, %97 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %99 = shrui %68#4, %93#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %100 = xori %98, %99 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %101 = xori %93#1, %82#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %102 = shrsi %64#0, %101 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %103 = xori %100, %102 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %104 = xori %103, %60#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %106 = addi %60#3, %79 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %107 = shrui %105#2, %87#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %109 = trunci %108#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %110 = constant %84#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %111 = andi %109, %110 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %112 = extui %111 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %113 = shli %105#1, %112 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %114 = shrui %68#3, %108#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %115 = xori %113, %114 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %116 = xori %108#1, %82#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %117 = shrsi %105#0, %116 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %118 = xori %115, %117 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %119 = xori %118, %106 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %121 = addi %60#2, %89 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %122 = shrui %120#2, %87#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %124 = trunci %123#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %125 = constant %84#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %126 = andi %124, %125 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %127 = extui %126 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %128 = shli %120#1, %127 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %129 = shrui %68#2, %123#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %130 = xori %128, %129 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %131 = xori %123#1, %82#1 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %132 = shrsi %120#0, %131 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %133 = xori %130, %132 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %134 = xori %133, %121 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %136 = addi %60#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %137 = shrui %135#2, %87#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %138:3 = fork [3] %137 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %140 = constant %84#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %141 = andi %139, %140 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %142 = extui %141 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %143 = shli %135#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %144 = shrui %68#1, %138#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %145 = xori %143, %144 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %146 = xori %138#1, %82#0 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %147 = shrsi %135#0, %146 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %148 = xori %145, %147 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %149 = xori %148, %136 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %150 = addi %60#0, %77 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %152 = cmpi ne, %151#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %153:7 = fork [7] %152 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %153#6, %151#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %153#5, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %153#4, %68#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %154 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i2>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %153#0, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %153#3, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %156 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %153#2, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %158 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_30, %falseResult_31 = cond_br %153#1, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %160 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %161 = constant %160 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %162 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %164 = addi %163, %161 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %165 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %168 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %170 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i2>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i2>
    %172 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %174 = mux %182#1 [%27#0, %167#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = mux %182#2 [%27#1, %164] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %176 = mux %182#3 [%29, %167#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %182#4 [%trueResult_10, %169] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %178 = mux %182#0 [%trueResult_12, %171] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i2>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i2>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %173]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %182:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %183 = buffer %result_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %185:3 = fork [3] %184 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %186 = constant %185#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %187 = cmpi ne, %181#1, %186 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %188:7 = fork [7] %187 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %189 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %188#1, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %191 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %188#2, %192 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %193 = constant %185#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %188#6, %193 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %194 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %195 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %188#3, %196 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %188#0, %181#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %188#4, %185#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %197 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %188#5, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %199 = mux %217#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %203 = mux %217#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %206:3 = fork [3] %205 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %207 = mux %217#3 [%194, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %208 = mux %217#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %212 = mux %217#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i2>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i2>
    %215:2 = fork [2] %214 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %216 = extui %215#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %217:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %218 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %219 = constant %218 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %220:2 = fork [2] %219 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %221 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %222 = constant %221 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %223 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %224 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %225 = constant %224 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %226 = shrui %206#2, %225 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %227:3 = fork [3] %226 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %228 = trunci %227#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %229 = constant %223 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %230 = andi %228, %229 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %231 = extui %230 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %232 = shli %206#1, %231 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %233 = shrui %211#1, %227#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %234 = xori %232, %233 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %235 = xori %227#1, %222 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %236 = shrsi %206#0, %235 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %237 = xori %234, %236 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %238 = xori %237, %202#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %239 = addi %202#0, %220#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %240 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %242 = addi %241, %220#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %244 = cmpi ne, %243#1, %216 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %245:6 = fork [6] %244 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %245#5, %239 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %245#4, %238 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %245#3, %243#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %245#2, %211#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %245#0, %215#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %246 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <>
    %trueResult_60, %falseResult_61 = cond_br %245#1, %247 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %248 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %249 = buffer %result_62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer64"} : <>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer65"} : <>
    sink %250 {handshake.name = "sink21"} : <>
    %251 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %252, %0#1 : <i32>, <>
  }
}

