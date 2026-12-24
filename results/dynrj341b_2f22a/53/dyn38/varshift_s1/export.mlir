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
    %8:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %11:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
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
    %trueResult_12, %falseResult_13 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %20#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %20#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %26:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %28:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %34 = subi %falseResult_17, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %33 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %31#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %31#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %41 = constant %28#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %43 = mux %55#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44:9 = fork [9] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = mux %55#2 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %46:3 = fork [3] %45 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %47 = mux %55#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %48:9 = fork [9] %47 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %49 = mux %55#0 [%26#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %50 = mux %55#4 [%35#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %54 = mux %55#5 [%38, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %70:8 = fork [8] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %73:8 = fork [8] %72 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %77:9 = fork [9] %76 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %78 = constant %77#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %79 = shrui %46#2, %73#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %82 = constant %77#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %83 = andi %81, %82 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %84 = extui %83 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %85 = shli %46#1, %84 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %86 = shrui %48#8, %80#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %87 = xori %85, %86 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %88 = xori %80#1, %70#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %89 = shrsi %46#0, %88 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %90 = xori %87, %89 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %91 = xori %90, %44#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %93 = addi %44#7, %67 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %94 = shrui %92#2, %73#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %96 = trunci %95#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %97 = constant %77#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %98 = andi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %99 = extui %98 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %100 = shli %92#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %101 = shrui %48#7, %95#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %102 = xori %100, %101 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %103 = xori %95#1, %70#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %104 = shrsi %92#0, %103 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %105 = xori %102, %104 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %106 = xori %105, %93 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %108 = addi %44#6, %65 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %109 = shrui %107#2, %73#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %111 = trunci %110#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %112 = constant %77#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %113 = andi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %114 = extui %113 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %115 = shli %107#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %116 = shrui %48#6, %110#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %117 = xori %115, %116 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %118 = xori %110#1, %70#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %119 = shrsi %107#0, %118 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %120 = xori %117, %119 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %121 = xori %120, %108 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %124 = addi %44#5, %75 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %125 = shrui %123#2, %73#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %126:3 = fork [3] %125 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %127 = trunci %126#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %128 = constant %77#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %129 = andi %127, %128 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %130 = extui %129 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %131 = shli %123#1, %130 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %132 = shrui %48#5, %126#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %133 = xori %131, %132 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %134 = xori %126#1, %70#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %135 = shrsi %123#0, %134 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %136 = xori %133, %135 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %137 = xori %136, %124 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %138:3 = fork [3] %137 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %139 = addi %44#4, %63 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %140 = shrui %138#2, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %142 = trunci %141#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %143 = constant %77#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %144 = andi %142, %143 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %145 = extui %144 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %146 = shli %138#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %147 = shrui %48#4, %141#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %148 = xori %146, %147 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %149 = xori %141#1, %70#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %150 = shrsi %138#0, %149 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %151 = xori %148, %150 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %152 = xori %151, %139 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %153:3 = fork [3] %152 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %154 = addi %44#3, %61 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %155 = shrui %153#2, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %156:3 = fork [3] %155 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %157 = trunci %156#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %158 = constant %77#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %159 = andi %157, %158 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %160 = extui %159 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %161 = shli %153#1, %160 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %162 = shrui %48#3, %156#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %163 = xori %161, %162 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %164 = xori %156#1, %70#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %165 = shrsi %153#0, %164 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %166 = xori %163, %165 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %167 = xori %166, %154 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %168:3 = fork [3] %167 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %169 = addi %44#2, %59 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %170 = shrui %168#2, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %172 = trunci %171#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %173 = constant %77#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %174 = andi %172, %173 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %175 = extui %174 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %176 = shli %168#1, %175 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %177 = shrui %48#2, %171#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %178 = xori %176, %177 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %179 = xori %171#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %180 = shrsi %168#0, %179 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %181 = xori %178, %180 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %182 = xori %181, %169 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %183:3 = fork [3] %182 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %184 = addi %44#1, %78 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %185 = shrui %183#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %186:3 = fork [3] %185 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %188 = constant %77#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %189 = andi %187, %188 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %190 = extui %189 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %191 = shli %183#1, %190 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %192 = shrui %48#1, %186#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %193 = xori %191, %192 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %194 = xori %186#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %195 = buffer %183#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %197 = shrsi %195, %196 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %198 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %199 = xori %198, %197 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %200 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %201 = xori %199, %200 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %202 = addi %44#0, %57 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %206 = cmpi ne, %205#1, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %207:7 = fork [7] %206 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %207#6, %205#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %207#5, %201 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %208 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %207#4, %209 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %210 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i3>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %207#0, %211 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %207#3, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %212 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %207#2, %213 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %214 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_30, %falseResult_31 = cond_br %207#1, %215 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %216 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %217 = constant %216 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %218 = addi %falseResult_29, %217 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %219:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %220 = mux %226#1 [%23#0, %219#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %221 = mux %226#2 [%23#1, %218] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %222 = mux %226#3 [%25, %219#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %223 = mux %226#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %224 = mux %226#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %225:2 = fork [2] %224 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %226:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %227:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %228 = constant %227#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %229 = cmpi ne, %225#1, %228 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %230:7 = fork [7] %229 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %230#1, %221 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %230#2, %222 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %231 = constant %227#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %230#6, %231 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %232 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %230#3, %223 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %230#0, %225#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %230#4, %227#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %230#5, %220 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %233 = mux %251#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %237 = mux %251#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %240:3 = fork [3] %239 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %241 = mux %251#3 [%232, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = mux %251#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %245:2 = fork [2] %244 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %246 = mux %251#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i3>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i3>
    %249:2 = fork [2] %248 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %250 = extui %249#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %251:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %252 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %253 = constant %252 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %254:2 = fork [2] %253 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %255 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %256 = constant %255 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %257 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %258 = constant %257 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %259 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %260 = shrui %240#2, %258 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %261:3 = fork [3] %260 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %262 = trunci %261#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %263 = constant %259 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %264 = andi %262, %263 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %265 = extui %264 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %266 = shli %240#1, %265 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %267 = shrui %245#1, %261#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %268 = xori %266, %267 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %269 = xori %261#1, %256 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %270 = shrsi %240#0, %269 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %271 = xori %268, %270 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %272 = xori %271, %236#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %273 = addi %236#0, %254#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %274 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %276 = addi %275, %254#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %277:2 = fork [2] %276 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %278 = cmpi ne, %277#1, %250 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %279:6 = fork [6] %278 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %279#5, %273 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %279#4, %272 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %279#3, %277#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %279#2, %245#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %279#0, %249#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %280 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_60, %falseResult_61 = cond_br %279#1, %281 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %282 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %282, %0#1 : <i32>, <>
  }
}

