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
    %53 = buffer %51, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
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
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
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
    %102 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %103 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %105 = cmpi eq, %104, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %106 = muli %81#1, %83#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %107 = select %105[%81#0, %106] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %108:3 = fork [3] %107 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %109 = muli %83#0, %83#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %113 = shrsi %87#1, %112 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %114:4 = fork [4] %113 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %115 = trunci %114#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %118 = cmpi sgt, %114#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %119 = select %96#3[%108#2, %92] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %120 = select %96#2[%110#3, %93] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %121 = select %96#1[%114#2, %94] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %122 = andi %96#0, %118 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %123:4 = fork [4] %122 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %126 = andi %115, %125 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %129 = cmpi eq, %126, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %130 = muli %108#1, %110#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %131 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %132 = buffer %131, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %134 = select %133[%108#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %136 = muli %110#0, %110#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %137:4 = fork [4] %136 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %140 = shrsi %114#1, %139 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %141:4 = fork [4] %140 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %142 = buffer %141#0, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %143 = trunci %142 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %146 = cmpi sgt, %141#3, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %147 = select %123#3[%135#2, %119] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %148 = select %123#2[%137#3, %120] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %149 = select %123#1[%141#2, %121] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %150 = andi %123#0, %146 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %151:4 = fork [4] %150 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %154 = andi %143, %153 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %157 = cmpi eq, %154, %156 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %158 = muli %135#1, %137#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %159 = select %157[%135#0, %158] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %160:3 = fork [3] %159 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %161 = muli %137#0, %137#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %162:4 = fork [4] %161 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %165 = shrsi %141#1, %164 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %166:4 = fork [4] %165 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %167 = trunci %166#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %170 = cmpi sgt, %166#3, %169 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %171 = select %151#3[%160#2, %147] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %172 = select %151#2[%162#3, %148] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %173 = select %151#1[%166#2, %149] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %174 = andi %151#0, %170 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %178 = andi %167, %177 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %181 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %182 = cmpi eq, %181, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %183 = muli %160#1, %162#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %184 = select %182[%160#0, %183] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %186 = muli %162#0, %162#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %187:4 = fork [4] %186 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %190 = shrsi %166#1, %189 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %191:4 = fork [4] %190 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %192 = trunci %191#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %193 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %196 = cmpi sgt, %191#3, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %197 = select %175#3[%185#2, %171] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %198 = select %175#2[%187#3, %172] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %199 = select %175#1[%191#2, %173] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %200 = andi %175#0, %196 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %201:4 = fork [4] %200 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %202 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %203 = buffer %202, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %204 = andi %203, %193 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %205 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %206 = cmpi eq, %204, %205 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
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

