module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %7 = trunci %6#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %8 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %9:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %15 = addi %6#2, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = andi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %17 = cmpi ult, %15, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %18#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %20 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %18#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %18#0, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %18#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %18#2, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %22:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %24:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %30 = subi %falseResult_13, %23 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %32 = addi %31#1, %29 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %33 = shrui %32, %27#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %34 = shli %33, %27#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %35 = constant %24#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %36 = extui %35 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %37 = mux %50#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %40 = mux %50#2 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %43:9 = fork [9] %42 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %44 = mux %50#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %45 = mux %50#3 [%31#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %49 = mux %50#4 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%24#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %50:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %67:9 = fork [9] %66 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %68 = shli %39#1, %67#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %69 = xori %39#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %70 = addi %69, %43#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %72 = addi %43#7, %62 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %73 = shli %71#1, %67#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %74 = xori %71#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %75 = addi %74, %72 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %77 = addi %43#6, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %78 = shli %76#1, %67#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %79 = xori %76#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %80 = addi %79, %77 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %83 = addi %43#5, %64 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %84 = shli %82#1, %67#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %85 = xori %82#0, %84 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %86 = addi %85, %83 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %88 = addi %43#4, %58 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %89 = shli %87#1, %67#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %90 = xori %87#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %91 = addi %90, %88 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %93 = addi %43#3, %56 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %94 = shli %92#1, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %95 = xori %92#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %96 = addi %95, %93 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %99 = addi %43#2, %54 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %100 = shli %98#1, %67#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %101 = xori %98#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %102 = addi %101, %99 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %104 = addi %43#1, %67#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %105 = shli %103#1, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %106 = xori %103#0, %105 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %107 = addi %106, %104 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %108 = addi %43#0, %52 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %110 = cmpi ne, %109#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %111:6 = fork [6] %110 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %111#5, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %111#4, %109#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %112 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i3>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %111#0, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %111#3, %48#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %114 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %111#2, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %116 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_24, %falseResult_25 = cond_br %111#1, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %120 = addi %falseResult_23, %119 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %121:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %122 = mux %127#1 [%21#0, %121#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %127#2 [%trueResult_6, %121#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %127#3 [%21#1, %120] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %127#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %126:2 = fork [2] %125 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %127:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %128:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %129 = constant %128#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %130 = cmpi ne, %126#1, %129 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %131:6 = fork [6] %130 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %131#1, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %131#2, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %132 = constant %128#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %131#5, %132 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %133 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %131#0, %126#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %131#3, %128#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %131#4, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %134 = mux %144#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %136 = mux %144#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %137:2 = fork [2] %136 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %138 = mux %144#3 [%133, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %144#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i3>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i3>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %143 = extui %142#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %144:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %145 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %146 = constant %145 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %147:2 = fork [2] %146 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %148 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %149 = constant %148 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %150 = shli %135#1, %149 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %151 = xori %135#0, %150 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %152 = addi %151, %137#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %153 = buffer %137#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %155 = addi %154, %147#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %156 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %158 = addi %157, %147#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %160 = cmpi ne, %159#1, %143 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %161:5 = fork [5] %160 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %162 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %161#4, %163 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %161#3, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %161#2, %159#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %161#0, %142#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %164 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <>
    %trueResult_50, %falseResult_51 = cond_br %161#1, %165 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %166 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %169 = trunci %168#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %170 = constant %172 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %171 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer43"} : <>
    %result_52, %index_53 = control_merge [%falseResult_3, %171, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %172 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %173 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %174 = andi %169, %170 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <i8>
    %176:2 = fork [2] %175 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %177 = constant %173 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %178 = cmpi ugt, %176#1, %177 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %179:3 = fork [3] %178 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %179#1, %168#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %179#0, %176#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %179#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %180:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %181 = extui %180#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %182 = constant %188 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %183 = trunci %180#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %184 = constant %187#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %185:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %186 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %187:2 = fork [2] %186 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %188 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %189 = addi %181, %182 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %190 = andi %183, %184 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %191 = constant %187#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %192 = cmpi ult, %189, %191 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %193:5 = fork [5] %192 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %194 = constant %185#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %193#3, %194 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %195 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %193#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %193#4, %190 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %193#2, %185#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %193#0, %180#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %196 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %197:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %198 = extui %197#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %199:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %200 = subi %196, %198 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %201 = constant %199#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %202 = extui %201 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %203 = mux %214#2 [%202, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = mux %214#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %208 = mux %214#1 [%197#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %209 = mux %214#0 [%200, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i9>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i9>
    %212:2 = fork [2] %211 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %213 = extsi %212#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%199#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %214:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %215 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %216 = constant %215 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %217:8 = fork [8] %216 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %218 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %219 = constant %218 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %220 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %221 = constant %220 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %222:8 = fork [8] %221 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %223 = shrui %207#1, %222#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %224 = xori %207#0, %223 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %225 = addi %224, %217#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %226:2 = fork [2] %225 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %227 = shrui %226#1, %222#6 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %228 = xori %226#0, %227 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %229 = addi %228, %217#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %231 = shrui %230#1, %222#5 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %232 = xori %230#0, %231 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %233 = addi %232, %217#5 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %235 = shrui %234#1, %222#4 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %236 = xori %234#0, %235 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %237 = addi %236, %217#4 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %239 = shrui %238#1, %222#3 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %240 = xori %238#0, %239 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %242 = addi %241, %217#3 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %244 = shrui %243#1, %222#2 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %245 = xori %243#0, %244 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %247 = addi %246, %217#2 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %248:2 = fork [2] %247 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %249 = shrui %248#1, %222#1 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %250 = xori %248#0, %249 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %251 = addi %250, %217#1 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %252:2 = fork [2] %251 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %253 = shrui %252#1, %222#0 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %254 = xori %252#0, %253 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %255 = addi %254, %217#0 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %256 = addi %203, %219 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %259:2 = fork [2] %258 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %260 = cmpi ne, %259#1, %213 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %261:5 = fork [5] %260 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %261#4, %259#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %261#3, %255 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %262:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %263 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i3>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %261#1, %264 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %261#0, %212#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %265 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_80, %falseResult_81 = cond_br %261#2, %266 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %267 = mux %272#1 [%195, %262#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %268 = mux %272#2 [%trueResult_62, %262#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %269 = mux %272#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %270:2 = fork [2] %269 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %271 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer46"} : <>
    %result_82, %index_83 = control_merge [%271, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %272:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %273:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %274 = constant %273#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %275 = cmpi ne, %270#1, %274 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %276:5 = fork [5] %275 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %276#1, %268 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %277 = constant %273#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %276#4, %277 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %278 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %276#0, %270#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %276#2, %273#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %276#3, %267 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %279 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer12"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer13"} : <i32>
    %281 = mux %293#1 [%trueResult_84, %280] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %282:2 = fork [2] %281 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %283 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer14"} : <i32>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer15"} : <i32>
    %285 = mux %293#2 [%278, %284] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %286 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer16"} : <i3>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer17"} : <i3>
    %288 = mux %293#0 [%trueResult_88, %287] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %289:2 = fork [2] %288 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %290 = extui %289#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %291 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer18"} : <>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer19"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %292]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %293:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %294 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %295 = constant %294 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %296 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %297 = constant %296 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %298 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %299 = constant %298 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %300 = shrui %282#1, %299 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %301 = xori %282#0, %300 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %302 = addi %301, %295 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %303 = addi %285, %297 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %304:2 = fork [2] %303 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %305 = cmpi ne, %304#1, %290 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %306:4 = fork [4] %305 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %306#3, %302 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %306#2, %304#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %306#0, %289#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %trueResult_102, %falseResult_103 = cond_br %306#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %307 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %307, %0#0 : <i32>, <>
  }
}

