module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %20#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %20#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = mux %20#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %25 = andi %16, %24 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %28 = cmpi eq, %25, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = muli %19#1, %11#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %31 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %32 = select %31[%30, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %34 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %38 = shrsi %15#1, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %39 = buffer %38, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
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
    %52 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %53 = buffer %51, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %54 = select %53[%33#1, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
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
    %66 = select %45#3[%55#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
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
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %79 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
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
    %104 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %105 = select %104[%81#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %107 = muli %83#0, %83#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %111 = shrsi %87#1, %110 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %113 = trunci %112#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %116 = cmpi sgt, %112#3, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %117 = select %96#3[%106#2, %92] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %118 = select %96#2[%108#3, %93] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %119 = select %96#1[%112#2, %94] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %120 = andi %96#0, %116 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %125 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %126 = andi %125, %124 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %129 = cmpi eq, %126, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %130 = muli %106#1, %108#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %131 = select %129[%106#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %133:3 = fork [3] %132 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %134 = muli %108#0, %108#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %135 = buffer %134, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %139 = shrsi %112#1, %138 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %141:4 = fork [4] %140 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %142 = trunci %141#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %145 = cmpi sgt, %141#3, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %146 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %147 = select %122#3[%133#2, %146] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %148 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %149 = select %122#2[%136#3, %148] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %150 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %151 = select %122#1[%141#2, %150] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %152 = andi %122#0, %145 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %153:4 = fork [4] %152 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %156 = andi %142, %155 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %159 = buffer %156, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %160 = cmpi eq, %159, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %161 = muli %133#1, %136#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %162 = select %160[%133#0, %161] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %163:3 = fork [3] %162 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %164 = muli %136#0, %136#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %165:4 = fork [4] %164 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %168 = shrsi %141#1, %167 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %169:4 = fork [4] %168 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %170 = buffer %169#0, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %171 = trunci %170 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %174 = cmpi sgt, %169#3, %173 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %175 = select %153#3[%163#2, %147] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %176 = select %153#2[%165#3, %149] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %177 = select %153#1[%169#2, %151] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %178 = andi %153#0, %174 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %179:4 = fork [4] %178 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %182 = andi %171, %181 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %185 = cmpi eq, %182, %184 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %186 = muli %163#1, %165#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %187 = select %185[%163#0, %186] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %188:3 = fork [3] %187 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %189 = muli %165#0, %165#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %190:4 = fork [4] %189 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %193 = shrsi %169#1, %192 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %194:4 = fork [4] %193 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %195 = trunci %194#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %196 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %199 = cmpi sgt, %194#3, %198 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %200 = select %179#3[%188#2, %175] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %201 = select %179#2[%190#3, %176] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %202 = select %179#1[%194#2, %177] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %203 = andi %179#0, %199 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %204:4 = fork [4] %203 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %205 = buffer %195, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %206 = andi %205, %196 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %207 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %208 = cmpi eq, %206, %207 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %209 = muli %188#1, %190#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %210 = select %208[%188#0, %209] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %211 = muli %190#0, %190#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %214 = shrsi %194#1, %213 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %215:2 = fork [2] %214 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %218 = cmpi sgt, %215#1, %217 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %219 = select %204#3[%210, %200] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %220 = select %204#2[%211, %201] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %221 = select %204#1[%215#0, %202] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %222 = andi %204#0, %218 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %223:4 = fork [4] %222 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %223#3, %220 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %223#2, %221 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %223#1, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %224 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %223#0, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %225 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %225, %0#1 : <i32>, <>
  }
}

