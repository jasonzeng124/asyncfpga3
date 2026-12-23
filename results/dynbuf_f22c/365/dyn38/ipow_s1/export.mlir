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
    %9 = mux %21#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %21#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = mux %21#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %16, %25 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %29 = cmpi eq, %26, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %30 = buffer %11#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %31 = muli %20#1, %30 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = select %29[%20#0, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %34 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %39 = shrsi %15#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %41 = buffer %40#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %42 = trunci %41 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %45 = cmpi sgt, %40#3, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %49 = andi %42, %48 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %52 = cmpi eq, %49, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %53 = muli %33#2, %36#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %54 = select %52[%33#1, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %56 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %61 = shrsi %40#2, %60 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %63 = trunci %62#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %66 = cmpi sgt, %62#3, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %67 = select %46#3[%55#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %68 = select %46#2[%58#3, %36#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %69 = select %46#1[%62#2, %40#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %70 = andi %46#0, %66 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %74 = andi %63, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %77 = buffer %74, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %79 = cmpi eq, %78, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %80 = muli %55#1, %58#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %81 = select %79[%55#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %83 = muli %58#0, %58#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %87 = shrsi %62#1, %86 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %92 = cmpi sgt, %88#3, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %93 = select %71#3[%82#2, %67] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %94 = select %71#2[%84#3, %68] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %95 = select %71#1[%88#2, %69] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %96 = andi %71#0, %92 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %100 = andi %89, %99 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %103 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %104 = cmpi eq, %103, %102 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %105 = muli %82#1, %84#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %106 = select %104[%82#0, %105] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %108 = muli %84#0, %84#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %109:4 = fork [4] %108 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %112 = shrsi %88#1, %111 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %114 = buffer %113#0, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %115 = trunci %114 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %118 = cmpi sgt, %113#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %119 = select %97#3[%107#2, %93] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %120 = select %97#2[%109#3, %94] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %121 = select %97#1[%113#2, %95] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %122 = andi %97#0, %118 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %123:4 = fork [4] %122 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %126 = andi %115, %125 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %129 = cmpi eq, %126, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %130 = muli %107#1, %109#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %131 = select %129[%107#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %132:3 = fork [3] %131 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %133 = muli %109#0, %109#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %137 = shrsi %113#1, %136 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %138:4 = fork [4] %137 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %139 = buffer %138#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %141 = trunci %140 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %144 = cmpi sgt, %138#3, %143 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %145 = select %123#3[%132#2, %119] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %146 = select %123#2[%134#3, %120] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %147 = select %123#1[%138#2, %121] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %148 = andi %123#0, %144 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %149:4 = fork [4] %148 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %152 = andi %141, %151 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %155 = cmpi eq, %152, %154 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %156 = muli %132#1, %134#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %157 = select %155[%132#0, %156] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %159 = muli %134#0, %134#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %160:4 = fork [4] %159 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %163 = shrsi %138#1, %162 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %164:4 = fork [4] %163 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %165 = buffer %164#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %166 = buffer %165, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %167 = trunci %166 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %170 = cmpi sgt, %164#3, %169 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %171 = select %149#3[%158#2, %145] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %172 = select %149#2[%160#3, %146] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %173 = select %149#1[%164#2, %147] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %174 = andi %149#0, %170 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %178 = andi %167, %177 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %181 = cmpi eq, %178, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %182 = muli %158#1, %160#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %183 = select %181[%158#0, %182] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %184:3 = fork [3] %183 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %185 = muli %160#0, %160#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %186:4 = fork [4] %185 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %189 = shrsi %164#1, %188 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %190:4 = fork [4] %189 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %191 = buffer %190#0, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %192 = trunci %191 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %193 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %196 = cmpi sgt, %190#3, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %197 = select %175#3[%184#2, %171] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %198 = select %175#2[%186#3, %172] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %199 = select %175#1[%190#2, %173] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %200 = andi %175#0, %196 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %201:4 = fork [4] %200 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %202 = andi %192, %193 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %203 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %204 = cmpi eq, %202, %203 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %205 = muli %184#1, %186#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %206 = select %204[%184#0, %205] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %207 = muli %186#0, %186#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %210 = shrsi %190#1, %209 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %214 = cmpi sgt, %211#1, %213 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %215 = select %201#3[%206, %197] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %216 = select %201#2[%207, %198] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %217 = select %201#1[%211#0, %199] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %218 = andi %201#0, %214 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %219#3, %216 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %219#2, %217 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %219#1, %215 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %220 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %219#0, %221 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %222 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %222, %0#1 : <i32>, <>
  }
}

