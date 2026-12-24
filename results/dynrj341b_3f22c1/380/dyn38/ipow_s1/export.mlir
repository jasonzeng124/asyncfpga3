module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %10 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %11 = mux %9 [%trueResult, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %23#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %15 = buffer %14#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = trunci %16 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = buffer %23#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %19 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %20 = mux %18 [%8, %19] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %22 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <>
    %result, %index = control_merge [%trueResult_4, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %28 = andi %17, %27 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %31 = cmpi eq, %28, %30 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %32 = muli %21#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %33 = select %31[%21#0, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %35 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %39 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %41 = shrsi %40, %38 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %43 = buffer %42#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %44 = trunci %43 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %47 = cmpi sgt, %42#3, %46 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %53 = andi %44, %52 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %56 = cmpi eq, %53, %55 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %57 = muli %34#2, %36#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %58 = select %56[%34#1, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %62 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %67 = shrsi %42#2, %66 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %71 = buffer %70#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %72 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %73 = trunci %72 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %76 = cmpi sgt, %70#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %77 = buffer %50#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %78 = select %77[%61#2, %34#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %79 = select %50#2[%64#3, %36#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %80 = buffer %42#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %81 = select %50#1[%70#2, %80] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %82 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %83 = andi %50#0, %82 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %87 = andi %73, %86 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %90 = cmpi eq, %87, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %91 = muli %61#1, %64#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %92 = select %90[%61#0, %91] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %93:3 = fork [3] %92 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %94 = muli %64#0, %64#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %95:4 = fork [4] %94 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %98 = shrsi %70#1, %97 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %102 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %103 = trunci %102 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %104 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %107 = cmpi sgt, %101#3, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %108 = select %84#3[%93#2, %78] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %109 = select %84#2[%95#3, %79] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %110 = select %84#1[%101#2, %81] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %111 = andi %84#0, %107 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %113 = andi %103, %104 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %114 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %115 = cmpi eq, %113, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %116 = muli %93#1, %95#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %117 = select %115[%93#0, %116] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %118 = muli %95#0, %95#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %121 = shrsi %101#1, %120 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %125 = cmpi sgt, %122#1, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %126 = select %112#3[%117, %108] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %127 = select %112#2[%118, %109] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %128 = select %112#1[%122#0, %110] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %129 = andi %112#0, %125 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %131 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %132 = buffer %130#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %132, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %130#2, %128 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %133 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %135 = buffer %130#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %136, %134 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %137 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_12, %falseResult_13 = cond_br %130#0, %137 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %138 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %138, %0#1 : <i32>, <>
  }
}

