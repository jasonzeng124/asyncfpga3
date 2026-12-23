module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %37 = mux %49#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %40 = mux %49#2 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %42:9 = fork [9] %41 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %43 = mux %49#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %44 = mux %49#3 [%31#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %48 = mux %49#4 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%24#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %49:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %66:9 = fork [9] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %67 = shli %39#1, %66#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %68 = xori %39#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %69 = addi %68, %42#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %71 = addi %42#7, %61 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %72 = shli %70#1, %66#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %73 = xori %70#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %74 = addi %73, %71 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %76 = addi %42#6, %59 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %77 = shli %75#1, %66#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %78 = xori %75#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %79 = addi %78, %76 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %81 = addi %42#5, %63 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %82 = shli %80#1, %66#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %83 = xori %80#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %84 = addi %83, %81 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %86 = addi %42#4, %57 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %87 = shli %85#1, %66#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %88 = xori %85#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %89 = addi %88, %86 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %91 = addi %42#3, %55 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %92 = shli %90#1, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %93 = xori %90#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %94 = addi %93, %91 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %96 = addi %42#2, %53 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %97 = shli %95#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %98 = xori %95#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %99 = addi %98, %96 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %101 = addi %42#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %102 = shli %100#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %103 = xori %100#0, %102 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %104 = addi %103, %101 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %105 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %106 = addi %105, %51 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %108 = cmpi ne, %107#1, %47#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %109:6 = fork [6] %108 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %110 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %109#5, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %109#4, %107#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %111 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i3>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %109#0, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %109#3, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %113 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %109#2, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %115 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_24, %falseResult_25 = cond_br %109#1, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %117 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %118 = addi %falseResult_23, %117 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %119:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %120 = mux %125#1 [%21#0, %119#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %121 = mux %125#2 [%trueResult_6, %119#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %125#3 [%21#1, %118] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %125#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %124:2 = fork [2] %123 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %125:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %126:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %127 = constant %126#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %128 = cmpi ne, %124#1, %127 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %129:6 = fork [6] %128 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %129#1, %121 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %129#2, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %130 = constant %126#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %129#5, %130 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %131 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %129#0, %124#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %129#3, %126#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %129#4, %120 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %132 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %133 = mux %148#1 [%trueResult_28, %132] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %136 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %137 = mux %148#2 [%trueResult_30, %136] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %140 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %141 = mux %148#3 [%131, %140] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i3>
    %143 = mux %148#0 [%trueResult_34, %142] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i3>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %146 = extui %145#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %147 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %147]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %148:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %149 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %150 = constant %149 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %152 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %153 = constant %152 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %154 = shli %135#1, %153 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %155 = xori %135#0, %154 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %156 = addi %155, %139#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %157 = addi %139#0, %151#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %158 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %159 = addi %158, %151#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %161 = cmpi ne, %160#1, %146 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %162:5 = fork [5] %161 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %162#4, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %162#3, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %162#2, %160#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %162#0, %145#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %162#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %163 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %164:2 = fork [2] %163 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %166 = constant %167 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %167 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %168 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %169 = andi %165, %166 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %170:2 = fork [2] %169 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %171 = constant %168 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %172 = cmpi ugt, %170#1, %171 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %173:3 = fork [3] %172 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %173#1, %164#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %173#0, %170#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %173#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %174:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %175 = extui %174#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %176 = constant %182 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %177 = trunci %174#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %178 = constant %181#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %179:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %180 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %181:2 = fork [2] %180 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %182 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %183 = addi %175, %176 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %184 = andi %177, %178 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %185 = constant %181#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %186 = cmpi ult, %183, %185 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %187:5 = fork [5] %186 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %188 = constant %179#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %187#3, %188 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %189 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %187#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %187#4, %184 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %187#2, %179#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %187#0, %174#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %190 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %191:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %192 = extui %191#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %193:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %194 = subi %190, %192 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %195 = constant %193#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %196 = extui %195 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %197 = mux %208#2 [%196, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = mux %208#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %202 = mux %208#1 [%191#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %203 = mux %208#0 [%194, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i9>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i9>
    %206:2 = fork [2] %205 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %207 = extsi %206#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%193#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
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
    %248 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %250 = addi %249, %213 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %252 = cmpi ne, %251#1, %207 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %253:5 = fork [5] %252 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %253#4, %251#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %253#3, %247 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %254:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %255 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i3>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %253#1, %256 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %253#0, %206#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %257 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_80, %falseResult_81 = cond_br %253#2, %257 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %258 = mux %262#1 [%189, %254#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %259 = mux %262#2 [%trueResult_62, %254#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %260 = mux %262#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %261:2 = fork [2] %260 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %262:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %263:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %264 = constant %263#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %265 = cmpi ne, %261#1, %264 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %266:5 = fork [5] %265 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %266#1, %259 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %267 = constant %263#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %266#4, %267 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %268 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %266#0, %261#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %266#2, %263#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %266#3, %258 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %269 = mux %279#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer29"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer30"} : <i32>
    %272:2 = fork [2] %271 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %273 = mux %279#2 [%268, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %274 = mux %279#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer33"} : <i3>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer34"} : <i3>
    %277:2 = fork [2] %276 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %278 = extui %277#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %279:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %280 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %281 = constant %280 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %282 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %283 = constant %282 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %284 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %285 = constant %284 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %286 = shrui %272#1, %285 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %287 = xori %272#0, %286 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %288 = addi %287, %281 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %289 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer31"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer32"} : <i32>
    %291 = addi %290, %283 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %293 = cmpi ne, %292#1, %278 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %294:4 = fork [4] %293 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %294#3, %288 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %294#2, %292#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %294#0, %277#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %295 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer35"} : <>
    %trueResult_102, %falseResult_103 = cond_br %294#1, %295 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %296 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %296, %0#0 : <i32>, <>
  }
}

