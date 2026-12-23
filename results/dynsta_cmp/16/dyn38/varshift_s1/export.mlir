module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %23 = cmpi ult, %21, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24:6 = fork [6] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %26 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %28 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %29 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %30 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %24#5, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %24#0, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %24#4, %15#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %24#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %32 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %36 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %44 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %46 = subi %45, %35 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %48 = addi %47#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %49 = shrui %48, %43#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %50 = shli %49, %43#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %51 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %53 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %55 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %57 = mux %75#1 [%52, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = mux %75#2 [%54, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = mux %75#3 [%56, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %69 = mux %75#0 [%34#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %70 = mux %75#4 [%47#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %74 = mux %75#5 [%50, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%38#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %75:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 31 : i32} : <>, <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 27 : i32} : <>, <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %88 = shrui %64#2, %85#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %90 = trunci %89#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %91 = constant %82#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %92 = andi %90, %91 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %93 = extui %92 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %94 = shli %64#1, %93 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = shrui %68#2, %89#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %96 = xori %94, %95 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %97 = xori %89#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %98 = shrsi %64#0, %97 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %99 = xori %96, %98 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %100 = xori %99, %60#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %102 = addi %60#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %103 = shrui %101#2, %85#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %105 = trunci %104#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %106 = constant %82#1 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = -1 : i3} : <>, <i3>
    %107 = andi %105, %106 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %108 = extui %107 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %109 = shli %101#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %110 = shrui %68#1, %104#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %111 = xori %109, %110 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %112 = xori %104#1, %80#0 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %113 = shrsi %101#0, %112 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %114 = xori %111, %113 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %115 = xori %114, %102 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %116 = addi %60#0, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %118 = cmpi ne, %117#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %119:7 = fork [7] %118 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %119#6, %117#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %119#5, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %119#4, %68#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %120 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %119#0, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %119#3, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %122 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %119#2, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %124 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_30, %falseResult_31 = cond_br %119#1, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %126 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %127 = constant %126 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %128 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %130 = addi %129, %127 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %131 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %134 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %136 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i1>
    %138 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %140 = mux %145#1 [%27#0, %133#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = mux %145#2 [%27#1, %130] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = mux %145#3 [%29, %133#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = mux %145#4 [%trueResult_10, %135] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %145#0 [%trueResult_12, %137] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_14, %139]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %145:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %146 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %147 = constant %146 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %148 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i1>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i1>
    %150 = cmpi ne, %149, %147 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %151:5 = fork [5] %150 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %152 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %151#0, %153 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %154 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %151#1, %155 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %156 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %151#2, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %158 = buffer %result_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %trueResult_40, %falseResult_41 = cond_br %151#3, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %160 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %151#4, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink14"} : <i32>
    %162 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %164:3 = fork [3] %163 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %165 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %166 = constant %165 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 31 : i32} : <>, <i32>
    %167 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %168 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %169 = constant %168 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 27 : i32} : <>, <i32>
    %170 = shrui %164#2, %169 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %172 = trunci %171#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %173 = constant %167 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = -1 : i3} : <>, <i3>
    %174 = andi %172, %173 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i3>
    %175 = extui %174 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %176 = shli %164#1, %175 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %177 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %179 = shrui %178, %171#2 {handshake.bb = 6 : ui32, handshake.name = "shrui6"} : <i32>
    %180 = xori %176, %179 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %181 = xori %171#1, %166 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %182 = shrsi %164#0, %181 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %183 = xori %180, %182 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %184 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %186 = xori %183, %185 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %187 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <>
    %189 = mux %index_45 [%7, %falseResult_43, %186] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%falseResult_3, %falseResult_41, %188]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %190 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer60"} : <>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer61"} : <>
    sink %191 {handshake.name = "sink16"} : <>
    %192 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %193, %0#1 : <i32>, <>
  }
}

