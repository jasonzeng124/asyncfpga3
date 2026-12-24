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
    %9 = mux %18#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %18#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = mux %18#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %17 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %result, %index = control_merge [%trueResult_4, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %23 = andi %14, %22 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %26 = cmpi eq, %23, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %27 = muli %16#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %28 = select %26[%16#0, %27] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %32 = muli %10#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %38 = shrsi %13#1, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %41 = trunci %40#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %44 = cmpi sgt, %40#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %48 = andi %41, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %51 = cmpi eq, %48, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %52 = muli %31#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %53 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %54 = select %53[%31#1, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %56 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %60 = shrsi %40#2, %59 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %65 = cmpi sgt, %61#3, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %66 = select %45#3[%55#2, %31#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %67 = select %45#2[%57#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %68 = select %45#1[%61#2, %40#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %69 = andi %45#0, %65 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %73 = andi %62, %72 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %76 = cmpi eq, %73, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %77 = muli %55#1, %57#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %79 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %80 = select %79[%55#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %82 = muli %57#0, %57#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %86 = shrsi %61#1, %85 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %91 = cmpi sgt, %87#3, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %92 = select %70#3[%81#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %93 = select %70#2[%83#3, %67] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %94 = select %70#1[%87#2, %68] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %95 = andi %70#0, %91 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %96:4 = fork [4] %95 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %99 = andi %88, %98 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %102 = cmpi eq, %99, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %103 = muli %81#1, %83#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %105 = buffer %104, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %106 = select %105[%81#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %108 = muli %83#0, %83#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %109:4 = fork [4] %108 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %112 = shrsi %87#1, %111 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %114 = trunci %113#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %117 = cmpi sgt, %113#3, %116 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %118 = select %96#3[%107#2, %92] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %119 = select %96#2[%109#3, %93] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %120 = select %96#1[%113#2, %94] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %121 = andi %96#0, %117 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %125 = andi %114, %124 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %128 = cmpi eq, %125, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %129 = muli %107#1, %109#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %130 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %131 = buffer %130, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %132 = select %131[%107#0, %129] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %133:3 = fork [3] %132 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %134 = muli %109#0, %109#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %135:4 = fork [4] %134 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %138 = shrsi %113#1, %137 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %139:4 = fork [4] %138 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %140 = trunci %139#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %143 = cmpi sgt, %139#3, %142 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %144 = select %122#3[%133#2, %118] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %145 = select %122#2[%135#3, %119] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %146 = select %122#1[%139#2, %120] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %147 = andi %122#0, %143 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %148:4 = fork [4] %147 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %151 = andi %140, %150 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %154 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %155 = cmpi eq, %154, %153 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %156 = muli %133#1, %135#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %157 = select %155[%133#0, %156] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %159 = muli %135#0, %135#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %160:4 = fork [4] %159 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %163 = shrsi %139#1, %162 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %164:4 = fork [4] %163 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %168 = cmpi sgt, %164#3, %167 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %169 = select %148#3[%158#2, %144] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %170 = select %148#2[%160#3, %145] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %171 = select %148#1[%164#2, %146] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %172 = andi %148#0, %168 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %173:4 = fork [4] %172 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %176 = andi %165, %175 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %179 = cmpi eq, %176, %178 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %180 = muli %158#1, %160#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %181 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %182 = buffer %181, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %184 = select %183[%158#0, %180] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %186 = muli %160#0, %160#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %187:4 = fork [4] %186 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %190 = shrsi %164#1, %189 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %191:4 = fork [4] %190 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %192 = trunci %191#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %193 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %196 = cmpi sgt, %191#3, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %197 = select %173#3[%185#2, %169] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %198 = select %173#2[%187#3, %170] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %199 = select %173#1[%191#2, %171] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %200 = andi %173#0, %196 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %201:4 = fork [4] %200 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %202 = andi %192, %193 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %203 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %204 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %205 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %206 = cmpi eq, %205, %203 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %207 = muli %185#1, %187#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %208 = select %206[%185#0, %207] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %209 = muli %187#0, %187#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %212 = shrsi %191#1, %211 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %213:2 = fork [2] %212 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %216 = cmpi sgt, %213#1, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %217 = select %201#3[%208, %197] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %218 = select %201#2[%209, %198] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %219 = select %201#1[%213#0, %199] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %220 = andi %201#0, %216 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %221:4 = fork [4] %220 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %221#3, %218 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %221#2, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %221#1, %217 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %222 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %trueResult_12, %falseResult_13 = cond_br %221#0, %222 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %223 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %223, %0#1 : <i32>, <>
  }
}

