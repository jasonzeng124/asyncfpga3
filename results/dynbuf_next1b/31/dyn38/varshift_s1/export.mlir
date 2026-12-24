module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %43 = mux %58#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %45:5 = fork [5] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %46 = mux %58#2 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %48:3 = fork [3] %47 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %49 = mux %58#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %51:5 = fork [5] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = mux %58#0 [%26#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %53 = mux %58#4 [%35#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %57 = mux %58#5 [%38, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %65:4 = fork [4] %64 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %75 = shrui %48#2, %70#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %77 = trunci %76#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %78 = constant %67#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %79 = andi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %80 = extui %79 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %81 = shli %48#1, %80 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %82 = shrui %51#4, %76#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %83 = xori %81, %82 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %84 = xori %76#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %85 = shrsi %48#0, %84 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %86 = xori %83, %85 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %87 = xori %86, %45#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %89 = addi %45#3, %62 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90 = shrui %88#2, %70#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %92 = trunci %91#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %93 = constant %67#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %94 = andi %92, %93 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %95 = extui %94 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %96 = shli %88#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %97 = shrui %51#3, %91#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %98 = xori %96, %97 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %99 = xori %91#1, %65#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %100 = shrsi %88#0, %99 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %101 = xori %98, %100 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %102 = xori %101, %89 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %104 = addi %45#2, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %105 = shrui %103#2, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %106:3 = fork [3] %105 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %108 = constant %67#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %109 = andi %107, %108 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %110 = extui %109 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %111 = shli %103#1, %110 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %112 = shrui %51#2, %106#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %113 = xori %111, %112 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %114 = xori %106#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %115 = shrsi %103#0, %114 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %116 = xori %113, %115 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %117 = xori %116, %104 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %119 = addi %45#1, %74 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %120 = shrui %118#2, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %122 = trunci %121#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %123 = constant %67#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %124 = andi %122, %123 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %125 = extui %124 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %126 = shli %118#1, %125 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %127 = shrui %51#1, %121#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %128 = xori %126, %127 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %129 = xori %121#1, %65#0 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %130 = shrsi %118#0, %129 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %131 = xori %128, %130 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %132 = xori %131, %119 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %133 = addi %45#0, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %136 = cmpi ne, %135#1, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %137:7 = fork [7] %136 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %137#6, %135#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %138 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %137#5, %138 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %139 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %137#4, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %140 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %137#0, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %137#3, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %142 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %137#2, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %144 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_30, %falseResult_31 = cond_br %137#1, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %145 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %146 = constant %145 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %147 = addi %falseResult_29, %146 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %148:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %149 = mux %155#1 [%23#0, %148#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %155#2 [%23#1, %147] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %155#3 [%25, %148#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = mux %155#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %155#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %154:2 = fork [2] %153 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %155:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %156:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %157 = constant %156#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %158 = cmpi ne, %154#1, %157 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %159:7 = fork [7] %158 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %159#1, %150 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %159#2, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %160 = constant %156#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %159#6, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %161 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %159#3, %152 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %159#0, %154#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %159#4, %156#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %159#5, %149 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %162 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %163 = mux %182#1 [%trueResult_34, %162] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %166 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %167 = mux %182#2 [%trueResult_36, %166] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %169:3 = fork [3] %168 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %170 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %171 = mux %182#3 [%161, %170] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %172 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %173 = mux %182#4 [%trueResult_40, %172] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %176 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i2>
    %177 = mux %182#0 [%trueResult_42, %176] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i2>
    %179:2 = fork [2] %178 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %180 = extui %179#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %181 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <>
    %result_48, %index_49 = control_merge [%trueResult_44, %181]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %182:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %183 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %184 = constant %183 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %185:2 = fork [2] %184 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %186 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %187 = constant %186 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %188 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %189 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %190 = constant %189 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %191 = shrui %169#2, %190 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %192:3 = fork [3] %191 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %193 = trunci %192#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %194 = constant %188 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %195 = andi %193, %194 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %196 = extui %195 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %197 = shli %169#1, %196 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %198 = shrui %175#1, %192#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %199 = xori %197, %198 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %200 = xori %192#1, %187 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %201 = shrsi %169#0, %200 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %202 = xori %199, %201 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %203 = xori %202, %165#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %204 = addi %165#0, %185#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %205 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %206 = addi %205, %185#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %208 = cmpi ne, %207#1, %180 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %209:6 = fork [6] %208 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %209#5, %204 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %209#4, %203 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %209#3, %207#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %209#2, %175#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %209#0, %179#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %trueResult_60, %falseResult_61 = cond_br %209#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %210 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %210, %0#1 : <i32>, <>
  }
}

