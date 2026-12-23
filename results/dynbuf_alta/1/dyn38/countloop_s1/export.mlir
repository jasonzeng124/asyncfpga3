module {
  handshake.func @countloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %19#1, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %21 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %19#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %19#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %19#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %19#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %23:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i3> to <i32>
    %25:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -8 : i32} : <>, <i32>
    %31 = subi %falseResult_15, %24 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %33 = addi %32#1, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %34 = shrui %33, %28#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = shli %34, %28#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %36 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %39 = mux %50#1 [%38#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40:9 = fork [9] %39 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %41 = mux %50#2 [%38#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %50#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43:9 = fork [9] %42 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %44 = mux %50#0 [%23#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %45 = mux %50#4 [%32#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %49 = mux %50#5 [%35, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%25#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %50:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 6 : i32} : <>, <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 4 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 2 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %67 = addi %41, %40#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68 = xori %67, %43#8 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %69 = addi %40#7, %62 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %70 = addi %68, %69 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %71 = xori %70, %43#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %72 = addi %40#6, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %73 = addi %71, %72 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %74 = xori %73, %43#6 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %75 = addi %40#5, %64 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %76 = addi %74, %75 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %77 = xori %76, %43#5 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %78 = addi %40#4, %58 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %79 = addi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %80 = xori %79, %43#4 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %81 = addi %40#3, %56 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %82 = addi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %83 = xori %82, %43#3 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %84 = addi %40#2, %54 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %86 = xori %85, %43#2 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %87 = addi %40#1, %66 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %88 = addi %86, %87 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %89 = xori %88, %43#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %90 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %92 = addi %91, %52 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %94 = cmpi ne, %93#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %95:7 = fork [7] %94 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %95#6, %93#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %96 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %95#5, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %98 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %95#4, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %100 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i3>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %95#0, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %95#3, %48#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %102 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %95#2, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %104 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_28, %falseResult_29 = cond_br %95#1, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 8 : i32} : <>, <i32>
    %108 = addi %falseResult_27, %107 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %109:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %110 = mux %116#1 [%22#0, %109#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %116#2 [%22#1, %108] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %116#3 [%22#2, %109#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %116#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %116#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %115:2 = fork [2] %114 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i3>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %116:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i1>
    %117:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <>
    %118 = constant %117#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i3} : <>, <i3>
    %119 = cmpi ne, %115#1, %118 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %120:7 = fork [7] %119 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %120#1, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %120#2, %112 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %121 = constant %117#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %120#6, %121 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %122 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %120#3, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %120#0, %115#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink14"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %120#4, %117#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %120#5, %110 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %123 = mux %138#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i32>
    %127 = mux %138#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %138#3 [%122, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %138#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %133 = mux %138#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i3>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i3>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i3>
    %137 = extui %136#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %138:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i1>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %140 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %142 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %144 = addi %143, %126#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %145 = xori %144, %132#1 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %146 = addi %126#0, %141#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %147 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %149 = addi %148, %141#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %151 = cmpi ne, %150#1, %137 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %152:6 = fork [6] %151 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %152#5, %146 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %152#4, %145 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %152#3, %150#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %152#2, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %152#0, %136#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink19"} : <i3>
    %153 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_58, %falseResult_59 = cond_br %152#1, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %155 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %155, %0#1 : <i32>, <>
  }
}

