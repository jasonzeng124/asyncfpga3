module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer138"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer139"} : <i1>
    %7:4 = fork [4] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %9 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer140"} : <i1>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %11 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %7#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %12 = mux %28#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %28#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %21 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %23 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i32>
    %25 = mux %22 [%11, %24] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %27 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <>
    %result, %index = control_merge [%trueResult_4, %27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %28:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %33 = andi %20, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %36 = cmpi eq, %33, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %37 = buffer %26#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %38 = muli %37, %15#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %39 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %41 = select %40[%26#0, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %45 = muli %15#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %50 = shrsi %19#1, %49 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %57 = cmpi sgt, %53#3, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %60:4 = fork [4] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %63 = andi %54, %62 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %66 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %68 = cmpi eq, %67, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %69 = buffer %47#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %70 = muli %44#2, %69 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %71 = select %68[%44#1, %70] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %74:3 = fork [3] %73 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %75 = muli %47#1, %47#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %81 = shrsi %53#2, %80 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %82:4 = fork [4] %81 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %83 = trunci %82#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %86 = cmpi sgt, %82#3, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %87 = buffer %60#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %88 = select %87[%74#2, %44#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %89 = buffer %60#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %90 = select %89[%78#3, %47#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %91 = buffer %53#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %92 = buffer %82#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %93 = select %60#1[%92, %91] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %94 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %96 = andi %60#0, %95 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %98:4 = fork [4] %97 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %101 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %103 = andi %102, %100 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %106 = cmpi eq, %103, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %107 = muli %74#1, %78#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %108 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %110 = select %109[%74#0, %107] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %113 = muli %78#0, %78#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %115:4 = fork [4] %114 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %118 = shrsi %82#1, %117 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %121:4 = fork [4] %120 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %122 = trunci %121#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %125 = cmpi sgt, %121#3, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %126 = buffer %98#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %127 = select %126[%112#2, %88] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %128 = select %98#2[%115#3, %90] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %129 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %130 = select %98#1[%121#2, %129] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %131 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %132 = andi %98#0, %131 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %135:4 = fork [4] %134 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %138 = andi %122, %137 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %141 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %143 = cmpi eq, %142, %140 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %144 = buffer %115#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %145 = muli %112#1, %144 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %146 = select %143[%112#0, %145] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %150 = muli %115#0, %115#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %153:4 = fork [4] %152 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %156 = shrsi %121#1, %155 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %160 = trunci %159#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %163 = cmpi sgt, %159#3, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %164 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %166 = buffer %135#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %167 = select %166[%149#2, %165] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %168 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %170 = select %135#2[%153#3, %169] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %171 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %172 = select %135#1[%159#2, %171] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %173 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %174 = andi %135#0, %173 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %177:4 = fork [4] %176 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %180 = andi %160, %179 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %183 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %185 = cmpi eq, %184, %182 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %186 = muli %149#1, %153#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %187 = select %185[%149#0, %186] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %190:3 = fork [3] %189 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %191 = muli %153#0, %153#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %193:4 = fork [4] %192 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %196 = shrsi %159#1, %195 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %197:4 = fork [4] %196 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %198 = trunci %197#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %201 = cmpi sgt, %197#3, %200 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %202 = buffer %177#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %203 = select %202[%190#2, %167] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %204 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %206 = select %177#2[%193#3, %205] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %207 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %209 = buffer %197#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %211 = select %177#1[%210, %208] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %212 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %214 = andi %177#0, %213 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %215:4 = fork [4] %214 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %218 = andi %198, %217 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %221 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %222 = buffer %221, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %224 = cmpi eq, %223, %220 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %225 = muli %190#1, %193#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %226 = select %224[%190#0, %225] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %229:3 = fork [3] %228 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %230 = muli %193#0, %193#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %233:4 = fork [4] %232 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %236 = shrsi %197#1, %235 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %239:4 = fork [4] %238 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %240 = trunci %239#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %243 = cmpi sgt, %239#3, %242 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %244 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %246 = buffer %215#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %248 = select %247[%229#2, %245] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %249 = select %215#2[%233#3, %206] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %250 = select %215#1[%239#2, %211] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %251 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %253 = andi %215#0, %252 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %256:4 = fork [4] %255 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %259 = andi %240, %258 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %262 = cmpi eq, %259, %261 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %263 = buffer %233#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %264 = muli %229#1, %263 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %265 = buffer %262, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %266 = buffer %265, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %268 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %269 = select %267[%229#0, %268] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %270:3 = fork [3] %269 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %271 = muli %233#0, %233#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %272:4 = fork [4] %271 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %275 = shrsi %239#1, %274 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %278:4 = fork [4] %277 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %279 = trunci %278#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %280 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %283 = cmpi sgt, %278#3, %282 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %284 = buffer %256#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %285 = select %284[%270#2, %248] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %286 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %288 = select %256#2[%272#3, %287] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %289 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %291 = buffer %278#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %292 = select %256#1[%291, %290] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %293 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %295 = andi %256#0, %294 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %296:4 = fork [4] %295 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %297 = andi %279, %280 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %298 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %299 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %300 = buffer %299, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %302 = cmpi eq, %301, %298 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %303 = buffer %270#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %304 = buffer %272#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %306 = muli %303, %305 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %307 = select %302[%270#0, %306] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %308 = buffer %272#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i32>
    %309 = buffer %272#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i32>
    %310 = muli %308, %309 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %311 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %312 = constant %311 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %313 = shrsi %278#1, %312 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %314:2 = fork [2] %313 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %315 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %316 = constant %315 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %317 = cmpi sgt, %314#1, %316 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %318 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %320 = buffer %296#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %322 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i32>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i32>
    %324 = select %321[%323, %319] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %325 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %326 = select %296#2[%310, %325] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %327 = select %296#1[%314#0, %292] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %328 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i1>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i1>
    %330 = andi %296#0, %329 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i1>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i1>
    %333:4 = fork [4] %332 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %334 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i32>
    %336 = buffer %333#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %336, %335 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %337 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i32>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i32>
    %339 = buffer %333#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i1>
    %340 = buffer %339, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %340, %338 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %341 = buffer %333#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %341, %324 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %342 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %333#0, %342 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %343 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer141"} : <i1>
    %344 = mux %343 [%10, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %344, %0#1 : <i32>, <>
  }
}

