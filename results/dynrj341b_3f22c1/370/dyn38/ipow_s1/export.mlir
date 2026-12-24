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
    %9 = mux %25#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %25#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %15 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %17 = mux %14 [%trueResult_0, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %19 = trunci %18#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %20 = mux %25#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %24 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <>
    %result, %index = control_merge [%trueResult_4, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %30 = andi %19, %29 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %33 = cmpi eq, %30, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %34 = muli %23#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %35 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %37 = select %36[%23#0, %34] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %38:3 = fork [3] %37 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %39 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %43 = shrsi %18#1, %42 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %45 = trunci %44#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %48 = cmpi sgt, %44#3, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %54 = andi %45, %53 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %57 = cmpi eq, %54, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %58 = muli %38#2, %40#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %59 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %60 = select %59[%38#1, %58] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %63 = muli %40#1, %40#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %68 = shrsi %44#2, %67 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %70 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %71 = buffer %70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %72 = trunci %71 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %75 = cmpi sgt, %69#3, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %76 = select %51#3[%62#2, %38#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %77 = select %51#2[%65#3, %40#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %78 = buffer %44#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %79 = select %51#1[%69#2, %78] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %80 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %82 = andi %51#0, %81 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %86 = andi %72, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %89 = cmpi eq, %86, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %90 = muli %62#1, %65#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %91 = select %89[%62#0, %90] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %95 = muli %65#0, %65#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %100 = shrsi %69#1, %99 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %107 = cmpi sgt, %103#3, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %108 = select %83#3[%94#2, %76] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %109 = select %83#2[%97#3, %77] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %110 = select %83#1[%103#2, %79] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %111 = andi %83#0, %107 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %115 = andi %104, %114 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %118 = cmpi eq, %115, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %119 = muli %94#1, %97#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %120 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %122 = select %121[%94#0, %119] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %123:3 = fork [3] %122 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %124 = muli %97#0, %97#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %125:4 = fork [4] %124 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %128 = shrsi %103#1, %127 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %129:4 = fork [4] %128 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %130 = trunci %129#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %133 = cmpi sgt, %129#3, %132 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %134 = select %112#3[%123#2, %108] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %135 = select %112#2[%125#3, %109] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %136 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %138 = buffer %112#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %140 = select %139[%129#2, %137] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %141 = andi %112#0, %133 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %143:4 = fork [4] %142 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %146 = andi %130, %145 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %149 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %150 = cmpi eq, %149, %148 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %151 = muli %123#1, %125#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %152 = buffer %123#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %154 = buffer %153, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %155 = select %154[%152, %151] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %156:3 = fork [3] %155 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %157 = muli %125#0, %125#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %162 = shrsi %129#1, %161 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %167 = cmpi sgt, %163#3, %166 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %168 = select %143#3[%156#2, %134] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %169 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %170 = buffer %143#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %171 = select %170[%159#3, %169] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %172 = buffer %143#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %173 = select %172[%163#2, %140] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %174 = buffer %167, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %176 = andi %143#0, %175 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %178:4 = fork [4] %177 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %181 = andi %164, %180 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %184 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %186 = cmpi eq, %185, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %187 = buffer %156#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %189 = muli %188, %159#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %190 = buffer %156#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %191 = select %186[%190, %189] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %193:3 = fork [3] %192 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %194 = muli %159#0, %159#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %195:4 = fork [4] %194 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %198 = shrsi %163#1, %197 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %199:4 = fork [4] %198 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %200 = trunci %199#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %203 = cmpi sgt, %199#3, %202 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %204 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %206 = select %178#3[%193#2, %205] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %207 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %208 = select %178#2[%195#3, %207] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %209 = select %178#1[%199#2, %173] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %210 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %212 = andi %178#0, %211 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %213:4 = fork [4] %212 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %216 = andi %200, %215 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %219 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %220 = buffer %219, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %222 = cmpi eq, %221, %218 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %223 = muli %193#1, %195#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %224 = buffer %222, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %225 = select %224[%193#0, %223] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %228:3 = fork [3] %227 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %229 = muli %195#0, %195#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %230:4 = fork [4] %229 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %233 = shrsi %199#1, %232 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %236:4 = fork [4] %235 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %237 = buffer %236#0, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %238 = trunci %237 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %239 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %242 = cmpi sgt, %236#3, %241 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %243 = select %213#3[%228#2, %206] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %244 = select %213#2[%230#3, %208] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %245 = select %213#1[%236#2, %209] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %246 = andi %213#0, %242 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %247:4 = fork [4] %246 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %248 = andi %238, %239 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %249 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %250 = cmpi eq, %248, %249 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %251 = buffer %230#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %252 = muli %228#1, %251 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %253 = select %250[%228#0, %252] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %254 = muli %230#0, %230#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %257 = shrsi %236#1, %256 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %258:2 = fork [2] %257 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %259 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %260 = constant %259 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %261 = cmpi sgt, %258#1, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %262 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %263 = select %247#3[%253, %262] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %264 = select %247#2[%254, %244] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %265 = select %247#1[%258#0, %245] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %266 = andi %247#0, %261 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %267:4 = fork [4] %266 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %267#3, %264 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %268 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %270 = buffer %267#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %270, %269 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %267#1, %263 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %271 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_12, %falseResult_13 = cond_br %267#0, %271 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %272 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %272, %0#1 : <i32>, <>
  }
}

