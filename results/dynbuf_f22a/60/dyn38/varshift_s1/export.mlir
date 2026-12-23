module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer152"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer153"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer154"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer155"} : <>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %23 = cmpi ult, %21, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer157"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer158"} : <i1>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %27 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %28 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %30 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %31 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %32 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer156"} : <i3>
    %trueResult_12, %falseResult_13 = cond_br %26#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %26#4, %15#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %26#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %33:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %35:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %41 = subi %falseResult_17, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer160"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %44 = addi %43#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %45 = shrui %44, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %46 = shli %45, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %47 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %49 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %51 = mux %67#1 [%48, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52:9 = fork [9] %51 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %53 = buffer %67#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %55 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer134"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer135"} : <i32>
    %57 = mux %54 [%50, %56] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %58:3 = fork [3] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %67#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %61:9 = fork [9] %60 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %62 = mux %67#0 [%33#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %63 = buffer %67#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %64 = mux %63 [%43#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %66 = mux %67#5 [%46, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%35#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %67:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %82:8 = fork [8] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %85:8 = fork [8] %84 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %89:9 = fork [9] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %90 = constant %89#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %91 = shrui %58#2, %85#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %93 = trunci %92#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %94 = constant %89#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i3>
    %96 = andi %93, %95 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %97 = extui %96 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %98 = buffer %58#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %99 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %101 = shli %98, %100 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %102 = shrui %61#8, %92#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %105 = xori %101, %104 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %106 = buffer %92#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %108 = xori %107, %82#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %109 = buffer %58#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %110 = shrsi %109, %108 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %111 = xori %105, %110 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %112 = buffer %52#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %114 = xori %111, %113 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %118 = buffer %52#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %120 = addi %119, %79 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %121 = buffer %85#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %122 = shrui %117#2, %121 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %126 = buffer %89#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <>
    %127 = constant %126 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %128 = andi %125, %127 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %129 = extui %128 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %130 = shli %117#1, %129 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %131 = buffer %61#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %132 = shrui %131, %124#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %133 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %135 = buffer %132, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %136 = xori %134, %135 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %137 = buffer %82#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %138 = buffer %124#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %139 = xori %138, %137 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %140 = buffer %117#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %141 = shrsi %140, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %142 = xori %136, %141 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %143 = xori %142, %120 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %145 = buffer %52#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %147 = addi %146, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %148 = buffer %85#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %149 = shrui %144#2, %148 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %152:3 = fork [3] %151 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %153 = trunci %152#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %154 = constant %89#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i3>
    %156 = andi %153, %155 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %157 = extui %156 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %158 = buffer %144#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %159 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %160 = shli %159, %157 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %161 = buffer %61#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %162 = shrui %161, %152#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %163 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %164 = xori %163, %162 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %165 = buffer %82#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %166 = xori %152#1, %165 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %167 = buffer %144#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %169 = shrsi %168, %166 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %170 = buffer %164, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %171 = xori %170, %169 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %172 = xori %171, %147 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %175:3 = fork [3] %174 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %176 = buffer %52#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %178 = addi %177, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %179 = buffer %85#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %180 = shrui %175#2, %179 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %181:3 = fork [3] %180 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %182 = trunci %181#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %183 = buffer %89#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <>
    %184 = constant %183 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %185 = andi %182, %184 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i3>
    %187 = extui %186 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %188 = buffer %175#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %189 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %190 = shli %189, %187 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %191 = buffer %61#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %192 = buffer %181#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %193 = shrui %191, %192 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %194 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %196 = xori %194, %195 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %197 = buffer %82#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %198 = xori %181#1, %197 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %199 = buffer %175#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %200 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %201 = shrsi %199, %200 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %202 = xori %196, %201 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %203 = xori %202, %178 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %205:3 = fork [3] %204 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %206 = addi %52#4, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %207 = buffer %85#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %208 = shrui %205#2, %207 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %209:3 = fork [3] %208 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %210 = trunci %209#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %211 = buffer %89#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <>
    %212 = constant %211 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %213 = andi %210, %212 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %214 = extui %213 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %215 = shli %205#1, %214 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %216 = buffer %61#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %217 = shrui %216, %209#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %218 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %220 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %221 = xori %219, %220 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %222 = buffer %82#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %223 = buffer %209#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %224 = xori %223, %222 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %225 = buffer %205#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %226 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %227 = shrsi %225, %226 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %228 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %229 = xori %228, %227 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %230 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %231 = xori %229, %230 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %232:3 = fork [3] %231 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %233 = buffer %52#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %235 = addi %234, %73 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %236 = buffer %85#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %237 = shrui %232#2, %236 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %238:3 = fork [3] %237 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %239 = trunci %238#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %240 = buffer %89#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <>
    %241 = constant %240 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %242 = andi %239, %241 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %243 = extui %242 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %244 = buffer %232#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i32>
    %245 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i32>
    %247 = shli %244, %246 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %248 = buffer %61#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %249 = buffer %238#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i32>
    %250 = shrui %248, %249 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %251 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %253 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %254 = xori %252, %253 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %255 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %256 = xori %238#1, %255 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %257 = buffer %232#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %259 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %261 = shrsi %258, %260 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %262 = xori %254, %261 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %263 = xori %262, %235 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %264:3 = fork [3] %263 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %265 = buffer %52#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %267 = addi %266, %71 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %268 = buffer %85#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %269 = shrui %264#2, %268 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %271:3 = fork [3] %270 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %272 = trunci %271#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %273 = buffer %89#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <>
    %274 = constant %273 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %275 = andi %272, %274 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i3>
    %277 = extui %276 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %278 = buffer %264#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %279 = shli %278, %277 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %280 = buffer %61#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %281 = buffer %280, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %282 = buffer %271#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %283 = shrui %281, %282 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %284 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i32>
    %285 = xori %284, %283 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %286 = buffer %82#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %287 = buffer %271#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i32>
    %288 = xori %287, %286 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %289 = buffer %264#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i32>
    %290 = buffer %289, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %291 = shrsi %290, %288 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %292 = xori %285, %291 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %293 = xori %292, %267 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i32>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i32>
    %296:3 = fork [3] %295 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %297 = addi %52#1, %90 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %298 = buffer %85#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %299 = shrui %296#2, %298 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %300:3 = fork [3] %299 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %301 = trunci %300#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %302 = buffer %89#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <>
    %303 = constant %302 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %304 = andi %301, %303 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %305 = extui %304 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %306 = shli %296#1, %305 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %307 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %309 = shrui %308, %300#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %310 = buffer %306, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i32>
    %311 = xori %310, %309 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %312 = buffer %82#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %313 = xori %300#1, %312 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %314 = buffer %296#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %315 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %316 = shrsi %314, %315 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %317 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i32>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i32>
    %319 = xori %318, %316 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %320 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %322 = xori %319, %321 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %323 = addi %52#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i32>
    %325:2 = fork [2] %324 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %326 = cmpi ne, %325#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer130"} : <i1>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i1>
    %329:7 = fork [7] %328 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %330 = buffer %325#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer129"} : <i32>
    %331 = buffer %329#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %331, %330 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %329#5, %322 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %332 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %329#4, %333 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %334 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i3>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %329#0, %335 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %336 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %338 = buffer %329#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %338, %337 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %339 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %329#2, %340 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %341 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_30, %falseResult_31 = cond_br %329#1, %342 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %343 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %344 = constant %343 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %345 = addi %falseResult_29, %344 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %346:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %347 = mux %354#1 [%29#0, %346#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %348 = mux %354#2 [%29#1, %345] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %349 = mux %354#3 [%31, %346#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %350 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer159"} : <i32>
    %351 = mux %354#4 [%350, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %352 = mux %354#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %353:2 = fork [2] %352 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %354:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %355:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %356 = constant %355#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %357 = cmpi ne, %353#1, %356 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %358 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer162"} : <i1>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer163"} : <i1>
    %360:7 = fork [7] %359 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %360#1, %348 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %360#2, %349 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %361 = constant %355#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %360#6, %361 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %362 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %360#3, %351 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %360#0, %353#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %360#4, %355#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %363 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer161"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %360#5, %363 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %364 = mux %383#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %365 = buffer %364, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer136"} : <i32>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer137"} : <i32>
    %367:2 = fork [2] %366 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %368 = mux %383#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %369 = buffer %368, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer138"} : <i32>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer139"} : <i32>
    %371:3 = fork [3] %370 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %372 = mux %383#3 [%362, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %373 = mux %383#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer142"} : <i32>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer143"} : <i32>
    %376:2 = fork [2] %375 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %377 = mux %383#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer145"} : <i3>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer146"} : <i3>
    %380:2 = fork [2] %379 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %381 = extui %380#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %382 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer151"} : <>
    %result_48, %index_49 = control_merge [%trueResult_44, %382]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %383:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %384 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %385 = constant %384 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %386:2 = fork [2] %385 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %387 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %388 = constant %387 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %389 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %390 = constant %389 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %391 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %392 = shrui %371#2, %390 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %393:3 = fork [3] %392 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %394 = trunci %393#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %395 = constant %391 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %396 = andi %394, %395 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %397 = extui %396 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %398 = shli %371#1, %397 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %399 = shrui %376#1, %393#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %400 = xori %398, %399 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %401 = xori %393#1, %388 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %402 = buffer %401, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer149"} : <i32>
    %403 = shrsi %371#0, %402 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %404 = buffer %400, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer148"} : <i32>
    %405 = xori %404, %403 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer150"} : <i32>
    %407 = xori %406, %367#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %408 = addi %367#0, %386#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %409 = buffer %372, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer140"} : <i32>
    %410 = buffer %409, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer141"} : <i32>
    %411 = addi %410, %386#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %412:2 = fork [2] %411 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %413 = cmpi ne, %412#1, %381 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %414:6 = fork [6] %413 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %414#5, %408 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %414#4, %407 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %414#3, %412#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %415 = buffer %376#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer144"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %414#2, %415 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %414#0, %380#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %416 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer147"} : <>
    %trueResult_60, %falseResult_61 = cond_br %414#1, %416 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %417 = buffer %index_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer164"} : <i2>
    %418 = mux %417 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %418, %0#1 : <i32>, <>
  }
}

