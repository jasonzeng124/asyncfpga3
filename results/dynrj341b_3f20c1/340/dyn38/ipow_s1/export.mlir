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
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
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
    %30 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %31 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %32 = select %31[%30, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %34 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %38 = buffer %15#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %39 = shrsi %38, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %41 = trunci %40#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %44 = cmpi sgt, %40#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %48 = buffer %41, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %49 = andi %48, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %52 = cmpi eq, %49, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %53 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %54 = select %52[%33#1, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %57 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %58 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %62 = shrsi %40#2, %61 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %64 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %65 = trunci %64 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %68 = cmpi sgt, %63#3, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = select %45#3[%56#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %70 = select %45#2[%59#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %71 = select %45#1[%63#2, %40#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %72 = andi %45#0, %68 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %76 = andi %65, %75 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %79 = cmpi eq, %76, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %80 = muli %56#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %81 = select %79[%56#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %82 = buffer %81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %84 = muli %59#0, %59#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %88 = shrsi %63#1, %87 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %89:4 = fork [4] %88 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %90 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %91 = trunci %90 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %94 = cmpi sgt, %89#3, %93 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %95 = select %73#3[%83#2, %69] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %96 = select %73#2[%85#3, %70] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %97 = select %73#1[%89#2, %71] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %98 = andi %73#0, %94 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %102 = andi %91, %101 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %105 = cmpi eq, %102, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %106 = muli %83#1, %85#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %107 = select %105[%83#0, %106] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %108:3 = fork [3] %107 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %109 = muli %85#0, %85#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %113 = shrsi %89#1, %112 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %114:4 = fork [4] %113 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %115 = trunci %114#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %118 = cmpi sgt, %114#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %119 = select %99#3[%108#2, %95] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %120 = select %99#2[%110#3, %96] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %121 = select %99#1[%114#2, %97] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %122 = andi %99#0, %118 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %127 = andi %115, %126 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %130 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %131 = cmpi eq, %130, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %132 = muli %108#1, %110#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %133 = select %131[%108#0, %132] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %136 = muli %110#0, %110#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %137 = buffer %136, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %138:4 = fork [4] %137 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %141 = shrsi %114#1, %140 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %142:4 = fork [4] %141 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %143 = trunci %142#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %146 = cmpi sgt, %142#3, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %147 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %148 = select %124#3[%135#2, %147] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %149 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %150 = select %124#2[%138#3, %149] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %151 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %152 = select %124#1[%142#2, %151] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %153 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %154 = andi %124#0, %153 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %158 = andi %143, %157 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %161 = cmpi eq, %158, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %162 = muli %135#1, %138#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %163 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %164 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %165 = select %164[%135#0, %162] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %166:3 = fork [3] %165 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %167 = muli %138#0, %138#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %168:4 = fork [4] %167 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %171 = shrsi %142#1, %170 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %172:4 = fork [4] %171 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %173 = trunci %172#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %176 = cmpi sgt, %172#3, %175 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %177 = select %155#3[%166#2, %148] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %178 = select %155#2[%168#3, %150] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %179 = select %155#1[%172#2, %152] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %180 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %181 = andi %155#0, %180 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %182:4 = fork [4] %181 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %185 = andi %173, %184 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %188 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %189 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %190 = cmpi eq, %189, %187 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %191 = muli %166#1, %168#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %192 = select %190[%166#0, %191] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %193:3 = fork [3] %192 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %194 = muli %168#0, %168#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %195:4 = fork [4] %194 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %198 = buffer %172#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %199 = shrsi %198, %197 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %200:4 = fork [4] %199 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %201 = buffer %200#0, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %202 = trunci %201 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %203 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %206 = cmpi sgt, %200#3, %205 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %207 = select %182#3[%193#2, %177] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %208 = select %182#2[%195#3, %178] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %209 = select %182#1[%200#2, %179] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %210 = andi %182#0, %206 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %211:4 = fork [4] %210 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %212 = andi %202, %203 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %213 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %214 = cmpi eq, %212, %213 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %215 = muli %193#1, %195#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %216 = select %214[%193#0, %215] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %217 = muli %195#0, %195#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %218 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %219 = constant %218 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %220 = shrsi %200#1, %219 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %224 = cmpi sgt, %221#1, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %225 = select %211#3[%216, %207] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %226 = select %211#2[%217, %208] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %227 = select %211#1[%221#0, %209] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %228 = andi %211#0, %224 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %229:4 = fork [4] %228 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %229#3, %226 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %229#2, %227 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %229#1, %225 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %230 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %229#0, %230 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %231 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %231, %0#1 : <i32>, <>
  }
}

