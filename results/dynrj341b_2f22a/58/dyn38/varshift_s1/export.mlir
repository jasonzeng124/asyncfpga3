module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer97"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %8 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %23 = cmpi ult, %21, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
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
    %32 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i3>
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
    %41 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i32>
    %42 = subi %falseResult_17, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = addi %44#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i32>
    %47 = shrui %46, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %48 = shli %47, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %49 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %51 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %53 = mux %72#1 [%50, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %56:9 = fork [9] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %57 = mux %72#2 [%52, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %61 = mux %72#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %64:9 = fork [9] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %65 = mux %72#0 [%33#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %66 = mux %72#4 [%44#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %70 = mux %72#5 [%48, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <>
    %result, %index = control_merge [%35#2, %71]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %72:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %87:8 = fork [8] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %90:8 = fork [8] %89 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %94:9 = fork [9] %93 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %95 = constant %94#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %96 = shrui %60#2, %90#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %100 = trunci %99#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %101 = constant %94#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %102 = andi %100, %101 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %103 = extui %102 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %104 = shli %60#1, %103 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %105 = shrui %64#8, %99#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %106 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %107 = xori %106, %105 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %108 = xori %99#1, %87#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %109 = shrsi %60#0, %108 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %111 = xori %107, %110 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %113 = xori %112, %56#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %117 = addi %56#7, %84 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %118 = shrui %116#2, %90#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %121 = trunci %120#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %122 = constant %94#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %123 = andi %121, %122 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %124 = extui %123 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %125 = shli %116#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %126 = shrui %64#7, %120#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %127 = xori %125, %126 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %128 = xori %120#1, %87#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %129 = shrsi %116#0, %128 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %130 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %132 = xori %131, %129 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %135 = xori %134, %117 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %136:3 = fork [3] %135 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %137 = addi %56#6, %82 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %138 = shrui %136#2, %90#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %142 = trunci %141#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %143 = constant %94#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %144 = andi %142, %143 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %145 = extui %144 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %146 = shli %136#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %147 = shrui %64#6, %141#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %148 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %149 = xori %148, %147 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %150 = xori %141#1, %87#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %151 = shrsi %136#0, %150 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %154 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %156 = xori %153, %155 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %157 = xori %156, %137 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %161 = addi %56#5, %92 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %162 = shrui %160#2, %90#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %165 = constant %94#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %166 = andi %164, %165 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i3>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i3>
    %169 = extui %168 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %170 = shli %160#1, %169 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %171 = shrui %64#5, %163#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %172 = xori %170, %171 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %173 = xori %163#1, %87#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %176 = shrsi %160#0, %175 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %177 = xori %172, %176 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %180 = xori %179, %161 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %183:3 = fork [3] %182 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %184 = addi %56#4, %80 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %185 = shrui %183#2, %90#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %188:3 = fork [3] %187 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %189 = trunci %188#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %190 = constant %94#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %191 = andi %189, %190 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %192 = extui %191 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %193 = shli %183#1, %192 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %194 = shrui %64#4, %188#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %197 = xori %196, %194 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %198 = xori %188#1, %87#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %199 = shrsi %183#0, %198 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %200 = xori %197, %199 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %202 = xori %201, %184 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %204:3 = fork [3] %203 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %205 = addi %56#3, %78 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %206 = shrui %204#2, %90#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %209:3 = fork [3] %208 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %210 = trunci %209#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %211 = constant %94#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %212 = andi %210, %211 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %213 = extui %212 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %214 = shli %204#1, %213 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %215 = shrui %64#3, %209#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %216 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %218 = xori %217, %215 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %219 = xori %209#1, %87#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %220 = shrsi %204#0, %219 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %222 = xori %218, %221 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %224 = xori %223, %205 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %227:3 = fork [3] %226 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %228 = addi %56#2, %76 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %229 = shrui %227#2, %90#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %230:3 = fork [3] %229 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %231 = trunci %230#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %232 = constant %94#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %233 = andi %231, %232 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %234 = extui %233 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %237 = shli %227#1, %236 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %238 = shrui %64#2, %230#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %239 = xori %237, %238 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %240 = xori %230#1, %87#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %241 = shrsi %227#0, %240 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %244 = xori %239, %243 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %247 = xori %246, %228 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %250:3 = fork [3] %249 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %251 = addi %56#1, %95 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %252 = shrui %250#2, %90#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %255:3 = fork [3] %254 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %256 = trunci %255#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %257 = constant %94#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %258 = andi %256, %257 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %259 = extui %258 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %260 = shli %250#1, %259 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %261 = shrui %64#1, %255#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %262 = xori %260, %261 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %263 = xori %255#1, %87#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %266 = shrsi %250#0, %265 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %267 = xori %262, %266 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %270 = xori %269, %251 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %271 = addi %56#0, %74 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %272:2 = fork [2] %271 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %273 = cmpi ne, %272#1, %69#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %274:7 = fork [7] %273 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %274#6, %272#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %275 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %274#5, %275 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %274#4, %64#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %276 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i3>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %274#0, %277 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %274#3, %69#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %278 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %274#2, %279 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %280 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_30, %falseResult_31 = cond_br %274#1, %280 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %281 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %282 = constant %281 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %283 = addi %falseResult_29, %282 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %284:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %285 = mux %292#1 [%29#0, %284#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %286 = mux %292#2 [%29#1, %283] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %287 = mux %292#3 [%31, %284#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %288 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer104"} : <i32>
    %289 = mux %292#4 [%288, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %290 = mux %292#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %291:2 = fork [2] %290 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %292:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %293:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %294 = constant %293#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %295 = buffer %291#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer108"} : <i3>
    %296 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer109"} : <i3>
    %297 = cmpi ne, %295, %296 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer110"} : <i1>
    %299:7 = fork [7] %298 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %299#1, %286 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %299#2, %287 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %300 = constant %293#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %299#6, %300 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %301 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %299#3, %289 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %299#0, %291#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %299#4, %293#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %299#5, %285 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %302 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer87"} : <i32>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <i32>
    %304 = mux %325#1 [%trueResult_34, %303] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %305:2 = fork [2] %304 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %306 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer89"} : <i32>
    %307 = buffer %306, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <i32>
    %308 = mux %325#2 [%trueResult_36, %307] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %310:3 = fork [3] %309 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %311 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i32>
    %313 = mux %325#3 [%301, %312] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %314 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i32>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i32>
    %316 = mux %325#4 [%trueResult_40, %315] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %317:2 = fork [2] %316 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %318 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i3>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i3>
    %320 = mux %325#0 [%trueResult_42, %319] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %321:2 = fork [2] %320 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %322 = extui %321#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %323 = buffer %index_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i1>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i1>
    %325:5 = fork [5] %324 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %326 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %327 = constant %326 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %328:2 = fork [2] %327 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %329 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %330 = constant %329 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %331 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %332 = constant %331 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %333 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %334 = shrui %310#2, %332 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %335:3 = fork [3] %334 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %336 = trunci %335#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %337 = constant %333 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %338 = andi %336, %337 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %339 = extui %338 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %340 = shli %310#1, %339 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %341 = shrui %317#1, %335#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %342 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %344 = buffer %341, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %346 = xori %343, %345 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %347 = xori %335#1, %330 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %348 = shrsi %310#0, %347 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %351 = xori %346, %350 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %352 = buffer %305#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %353 = xori %351, %352 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %354 = addi %305#0, %328#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %355 = addi %313, %328#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %356:2 = fork [2] %355 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %357 = cmpi ne, %356#1, %322 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %358:6 = fork [6] %357 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %358#5, %354 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %359 = buffer %358#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer85"} : <i1>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer86"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %360, %353 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %358#3, %356#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %358#2, %317#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %358#0, %321#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %361 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <>
    %363 = buffer %358#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %363, %362 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %364 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer111"} : <i32>
    %365 = buffer %index_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer112"} : <i2>
    %366 = mux %365 [%8, %364, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %366, %0#1 : <i32>, <>
  }
}

