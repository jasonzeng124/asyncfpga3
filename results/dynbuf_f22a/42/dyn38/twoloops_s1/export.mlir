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
    %37 = mux %47#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %39 = mux %47#2 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %40:9 = fork [9] %39 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %41 = mux %47#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %42 = mux %47#3 [%31#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %46 = mux %47#4 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%24#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %64:9 = fork [9] %63 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %65 = shli %38#1, %64#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %66 = xori %38#0, %65 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %67 = addi %66, %40#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %69 = addi %40#7, %59 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %70 = shli %68#1, %64#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %71 = xori %68#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %72 = addi %71, %69 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %74 = addi %40#6, %57 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %75 = shli %73#1, %64#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %76 = xori %73#0, %75 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %77 = addi %76, %74 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %79 = addi %40#5, %61 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %80 = shli %78#1, %64#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %81 = xori %78#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %82 = addi %81, %79 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %84 = addi %40#4, %55 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %85 = shli %83#1, %64#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %86 = xori %83#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %87 = addi %86, %84 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %89 = addi %40#3, %53 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %90 = shli %88#1, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %91 = xori %88#0, %90 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %92 = addi %91, %89 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %94 = addi %40#2, %51 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %95 = shli %93#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %96 = xori %93#0, %95 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %97 = addi %96, %94 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %99 = addi %40#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %100 = shli %98#1, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %101 = xori %98#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %102 = addi %101, %99 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %103 = addi %40#0, %49 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %107 = cmpi ne, %106#1, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %108:6 = fork [6] %107 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %109 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %108#5, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %108#4, %106#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %111 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %108#0, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %108#3, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %113 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %108#2, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %115 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_24, %falseResult_25 = cond_br %108#1, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %118 = constant %117 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %119 = addi %falseResult_23, %118 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %120:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %121 = mux %126#1 [%21#0, %120#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %126#2 [%trueResult_6, %120#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %126#3 [%21#1, %119] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %126#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %126:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %127:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %128 = constant %127#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %129 = cmpi ne, %125#1, %128 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %130:6 = fork [6] %129 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %130#1, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %130#2, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %131 = constant %127#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %130#5, %131 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %132 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %130#0, %125#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %130#3, %127#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %130#4, %121 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %133 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %135 = mux %151#1 [%trueResult_28, %134] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %137 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %139 = mux %151#2 [%trueResult_30, %138] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %140:2 = fork [2] %139 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %141 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %143 = mux %151#3 [%132, %142] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i3>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i3>
    %146 = mux %151#0 [%trueResult_34, %145] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %147:2 = fork [2] %146 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %148 = extui %147#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %149 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %150]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %151:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %152 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %153 = constant %152 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %154:2 = fork [2] %153 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %155 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %156 = constant %155 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %157 = shli %136#1, %156 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %158 = xori %136#0, %157 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %159 = addi %158, %140#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %160 = addi %140#0, %154#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %161 = addi %143, %154#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %163 = cmpi ne, %162#1, %148 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %164:5 = fork [5] %163 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %164#4, %159 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %164#3, %160 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %164#2, %162#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %164#0, %147#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %164#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %165 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %166:2 = fork [2] %165 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %167 = trunci %166#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %168 = constant %169 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %169 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %170 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %171 = andi %167, %168 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %172:2 = fork [2] %171 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %173 = constant %170 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %174 = cmpi ugt, %172#1, %173 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %175:3 = fork [3] %174 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %175#1, %166#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %175#0, %172#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %175#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %176:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %177 = extui %176#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %178 = constant %184 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %179 = trunci %176#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %180 = constant %183#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %181:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %182 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %183:2 = fork [2] %182 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %184 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %185 = addi %177, %178 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %186 = andi %179, %180 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %187 = constant %183#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %188 = cmpi ult, %185, %187 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %189:5 = fork [5] %188 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %190 = constant %181#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %189#3, %190 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %191 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %189#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %189#4, %186 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %189#2, %181#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %189#0, %176#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %192 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %193:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %194 = extui %193#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %195:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %196 = subi %192, %194 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %197 = constant %195#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %198 = extui %197 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %199 = mux %208#2 [%198, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %208#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %201:2 = fork [2] %200 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %202 = mux %208#1 [%193#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %203 = mux %208#0 [%196, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i9>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i9>
    %206:2 = fork [2] %205 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %207 = extsi %206#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%195#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %208:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %209 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %210 = constant %209 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %211:8 = fork [8] %210 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %212 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %213 = constant %212 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %214 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %215 = constant %214 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %216:8 = fork [8] %215 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %217 = shrui %201#1, %216#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %218 = xori %201#0, %217 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %219 = addi %218, %211#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %221 = shrui %220#1, %216#6 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %222 = xori %220#0, %221 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %223 = addi %222, %211#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %225 = shrui %224#1, %216#5 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %226 = xori %224#0, %225 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %227 = addi %226, %211#5 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %229 = shrui %228#1, %216#4 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %230 = xori %228#0, %229 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %231 = addi %230, %211#4 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %232:2 = fork [2] %231 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %233 = shrui %232#1, %216#3 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %234 = xori %232#0, %233 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %235 = addi %234, %211#3 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %237 = shrui %236#1, %216#2 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %238 = xori %236#0, %237 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %239 = addi %238, %211#2 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %240:2 = fork [2] %239 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %241 = shrui %240#1, %216#1 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %242 = xori %240#0, %241 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %243 = addi %242, %211#1 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %245 = shrui %244#1, %216#0 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %246 = xori %244#0, %245 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %247 = addi %246, %211#0 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %248 = addi %199, %213 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %252 = cmpi ne, %251#1, %207 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %253:5 = fork [5] %252 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %253#4, %251#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %254 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %253#3, %255 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %256:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %257 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i3>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %253#1, %258 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %253#0, %206#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %259 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_80, %falseResult_81 = cond_br %253#2, %260 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %261 = mux %265#1 [%191, %256#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %262 = mux %265#2 [%trueResult_62, %256#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %263 = mux %265#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %264:2 = fork [2] %263 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %265:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %266:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %267 = constant %266#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %268 = cmpi ne, %264#1, %267 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %269:5 = fork [5] %268 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %269#1, %262 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %270 = constant %266#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %269#4, %270 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %271 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %269#0, %264#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %269#2, %266#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %269#3, %261 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %272 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer10"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer11"} : <i32>
    %274 = mux %286#1 [%trueResult_84, %273] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %275:2 = fork [2] %274 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %276 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer12"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer13"} : <i32>
    %278 = mux %286#2 [%271, %277] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %279 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer14"} : <i3>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer15"} : <i3>
    %281 = mux %286#0 [%trueResult_88, %280] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %282:2 = fork [2] %281 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %283 = extui %282#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %284 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer16"} : <>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer17"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %285]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %286:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %287 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %288 = constant %287 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %289 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %290 = constant %289 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %291 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %292 = constant %291 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %293 = shrui %275#1, %292 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %294 = xori %275#0, %293 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %295 = addi %294, %288 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %296 = addi %278, %290 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %297:2 = fork [2] %296 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %298 = cmpi ne, %297#1, %283 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %299:4 = fork [4] %298 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %299#3, %295 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %299#2, %297#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %299#0, %282#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %trueResult_102, %falseResult_103 = cond_br %299#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %300 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %300, %0#0 : <i32>, <>
  }
}

