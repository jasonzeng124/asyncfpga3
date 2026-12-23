module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer213"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer214"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %11 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %12 = mux %23#0 [%trueResult, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = buffer %14#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16 = trunci %15 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %18 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %19 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %21 = mux %18 [%10, %20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <>
    %result, %index = control_merge [%trueResult_2, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %28 = andi %16, %27 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %29 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %31 = cmpi eq, %28, %30 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %35 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %34#0, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %37 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %34#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %38 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %39 = buffer %34#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %39, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %40 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %44 = trunci %43#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %45 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %46 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %50 = andi %44, %49 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %51 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %52 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i2>
    %53 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i2>
    %54 = cmpi eq, %52, %53 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %57:3 = fork [3] %56 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %58 = buffer %43#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %57#0, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %59 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %57#1, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %61 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <>
    %62 = buffer %57#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %62, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %63 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %65 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i1>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i1>
    %67 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer210"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer211"} : <i32>
    %69 = mux %66 [%64, %68] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %71 = buffer %80#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i1>
    %72 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer212"} : <i32>
    %73 = mux %71 [%70, %72] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %76:8 = fork [8] %75 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %77 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <>
    %result_16, %index_17 = control_merge [%77, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %78 = buffer %index_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %96 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %98 = shrsi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %102 = buffer %101#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %103 = trunci %102 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %105 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %106 = addi %76#7, %105 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %107 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %108 = constant %107 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %109 = andi %103, %108 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %110 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %111 = constant %110 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %112 = cmpi eq, %109, %111 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i1>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %116 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %117 = constant %116 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %118 = shrsi %101#2, %117 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %122 = buffer %121#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %123 = trunci %122 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %124 = addi %76#6, %83 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %127 = andi %123, %126 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %130 = cmpi eq, %127, %129 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %131 = buffer %101#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %132 = buffer %115#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i1>
    %133 = select %132[%121#2, %131] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %134 = select %115#1[%124, %106] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %135 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i1>
    %137 = andi %115#2, %136 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %140:3 = fork [3] %139 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %141 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %142 = constant %141 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %143 = shrsi %121#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %147 = buffer %146#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %148 = trunci %147 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %149 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %150 = constant %149 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %151 = addi %76#5, %150 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %152 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %153 = constant %152 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %154 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i2>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i2>
    %156 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i2>
    %157 = andi %155, %156 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %159 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %160 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i2>
    %161 = cmpi eq, %160, %159 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %162 = buffer %140#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i1>
    %163 = select %162[%146#2, %133] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %164 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %166 = select %140#1[%151, %165] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %167 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i1>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i1>
    %169 = andi %140#0, %168 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %170 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i1>
    %171:3 = fork [3] %170 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %172 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %173 = constant %172 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %174 = shrsi %146#1, %173 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %177:3 = fork [3] %176 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %178 = buffer %177#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i32>
    %180 = trunci %179 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %181 = addi %76#4, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %182 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %183 = constant %182 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %184 = andi %180, %183 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %185 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %186 = constant %185 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %187 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i2>
    %188 = cmpi eq, %187, %186 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %189 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %191 = buffer %171#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i1>
    %192 = buffer %177#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %193 = select %191[%192, %190] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %194 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %196 = select %171#1[%181, %195] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %197 = buffer %171#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i1>
    %199 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer129"} : <i1>
    %200 = andi %198, %199 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer134"} : <i1>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer135"} : <i1>
    %203:3 = fork [3] %202 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %204 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %205 = constant %204 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %206 = buffer %177#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i32>
    %208 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer138"} : <i32>
    %209 = shrsi %207, %208 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %210:3 = fork [3] %209 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %211 = buffer %210#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer139"} : <i32>
    %212 = trunci %211 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %213 = addi %76#3, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %214 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %215 = constant %214 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %216 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer143"} : <i2>
    %217 = andi %216, %215 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %218 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %219 = constant %218 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %220 = cmpi eq, %217, %219 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %221 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer130"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i32>
    %223 = buffer %203#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer137"} : <i1>
    %224 = buffer %210#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer141"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer142"} : <i32>
    %226 = select %223[%225, %222] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %227 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i32>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <i32>
    %229 = select %203#1[%213, %228] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %230 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer136"} : <i1>
    %231 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer144"} : <i1>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i1>
    %233 = andi %230, %232 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %234:3 = fork [3] %233 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %235 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %236 = constant %235 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %237 = buffer %210#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer140"} : <i32>
    %238 = shrsi %237, %236 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i32>
    %241:3 = fork [3] %240 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %242 = trunci %241#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %243 = addi %76#2, %89 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %244 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %245 = constant %244 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %246 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer155"} : <i2>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer156"} : <i2>
    %248 = andi %247, %245 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %249 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %250 = constant %249 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %251 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer157"} : <i2>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer158"} : <i2>
    %253 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer159"} : <i2>
    %254 = cmpi eq, %252, %253 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %255 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i32>
    %257 = select %234#2[%241#2, %256] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %258 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <i32>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <i32>
    %260 = select %234#1[%243, %259] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %261 = buffer %234#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <i1>
    %262 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer160"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer161"} : <i1>
    %264 = andi %261, %263 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer166"} : <i1>
    %266:3 = fork [3] %265 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %267 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %268 = constant %267 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %269 = buffer %241#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer153"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer154"} : <i32>
    %271 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer170"} : <i32>
    %272 = shrsi %270, %271 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %273:3 = fork [3] %272 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %274 = buffer %273#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer171"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer172"} : <i32>
    %276 = trunci %275 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %277 = addi %76#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %278 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %279 = constant %278 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %280 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer176"} : <i2>
    %281 = andi %280, %279 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %282 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %283 = constant %282 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %284 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer177"} : <i2>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer178"} : <i2>
    %286 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer179"} : <i2>
    %287 = cmpi eq, %285, %286 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %288 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer162"} : <i32>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer163"} : <i32>
    %290 = buffer %266#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer169"} : <i1>
    %291 = buffer %273#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer174"} : <i32>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer175"} : <i32>
    %293 = select %290[%292, %289] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %294 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer164"} : <i32>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer165"} : <i32>
    %296 = buffer %266#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer167"} : <i1>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer168"} : <i1>
    %298 = select %297[%277, %295] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %299 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer180"} : <i1>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer181"} : <i1>
    %301 = andi %266#0, %300 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer186"} : <i1>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer187"} : <i1>
    %304:3 = fork [3] %303 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %305 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %306 = constant %305 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %307 = buffer %273#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer173"} : <i32>
    %308 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer190"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer191"} : <i32>
    %310 = shrsi %307, %309 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer192"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer193"} : <i32>
    %313:2 = fork [2] %312 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %314 = trunci %313#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %315 = addi %76#0, %93 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %316 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %317 = constant %316 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %318 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer194"} : <i2>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer195"} : <i2>
    %320 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer196"} : <i2>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer197"} : <i2>
    %322 = andi %319, %321 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %323 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %324 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer198"} : <i2>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer199"} : <i2>
    %326 = cmpi eq, %325, %323 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %327 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer182"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer183"} : <i32>
    %329 = select %304#2[%313#1, %328] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %330 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer184"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer185"} : <i32>
    %332 = select %304#1[%315, %331] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %333 = buffer %304#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer188"} : <i1>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer189"} : <i1>
    %335 = andi %334, %326 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer203"} : <i1>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer204"} : <i1>
    %338:3 = fork [3] %337 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %339 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer200"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %338#2, %339 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %340 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer201"} : <i32>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer202"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %338#1, %341 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %342 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <>
    %344 = buffer %338#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer205"} : <i1>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer206"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %345, %343 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %346 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %347 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer209"} : <i32>
    %348 = mux %355#0 [%346, %347] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %349 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %350 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer207"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer208"} : <i32>
    %352 = mux %355#1 [%349, %351] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %353 = buffer %index_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %355:2 = fork [2] %354 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %356 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %357 = constant %356 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %358 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i32>
    %360 = buffer %357, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i32>
    %361 = addi %359, %360 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %362 = buffer %361, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i32>
    %363 = buffer %362, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i32>
    %364 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i32>
    %365 = buffer %364, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i32>
    %366 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <>
    %367 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %368 = constant %367 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %369 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i32>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i32>
    %371 = buffer %368, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %372 = shrsi %370, %371 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %373 = buffer %365, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %374 = buffer %372, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %375 = buffer %373, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %376 = buffer %391#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i1>
    %377 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i32>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %379 = mux %376 [%378, %375] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %380 = buffer %374, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %381 = buffer %363, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i32>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %383 = mux %391#1 [%382, %380] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %385:2 = fork [2] %384 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %386 = buffer %366, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <>
    %388 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <>
    %result_26, %index_27 = control_merge [%388, %387]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %389 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i1>
    %390 = buffer %389, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i1>
    %391:2 = fork [2] %390 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %392 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %393 = constant %392 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %394 = buffer %379, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %395 = buffer %394, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %396 = addi %395, %393 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %397 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %398 = constant %397 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %399 = cmpi sgt, %385#1, %398 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %400:3 = fork [3] %399 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %401 = buffer %385#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %402 = buffer %401, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %403 = buffer %400#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %403, %402 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %404 = buffer %400#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i1>
    %405 = buffer %404, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %405, %396 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %406 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <>
    %407 = buffer %406, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <>
    %408 = buffer %400#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i1>
    %409 = buffer %408, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %409, %407 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %410 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer215"} : <i32>
    %411 = buffer %index_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer216"} : <i1>
    %412 = mux %411 [%410, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %412, %0#1 : <i32>, <>
  }
}

