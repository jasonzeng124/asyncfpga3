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
    %9 = mux %19#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %19#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %16 = mux %19#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %25 = andi %24, %23 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %28 = cmpi eq, %25, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = muli %18#1, %11#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %31 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %32 = select %31[%30, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %34 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %38 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %39 = shrsi %38, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %41 = trunci %40#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %44 = cmpi sgt, %40#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %48 = andi %41, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %51 = cmpi eq, %48, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %52 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %53 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %54 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %55 = select %54[%53, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %57 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %61 = shrsi %40#2, %60 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %63 = trunci %62#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %66 = cmpi sgt, %62#3, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %67 = select %45#3[%56#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %68 = select %45#2[%58#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %69 = select %45#1[%62#2, %40#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %70 = andi %45#0, %66 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %74 = andi %63, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %77 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %78 = buffer %77, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %79 = cmpi eq, %78, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %80 = muli %56#1, %58#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %81 = select %79[%56#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %83 = muli %58#0, %58#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %87 = shrsi %62#1, %86 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %90 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %93 = cmpi sgt, %88#3, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %94 = select %71#3[%82#2, %67] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %95 = select %71#2[%84#3, %68] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %96 = select %71#1[%88#2, %69] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %97 = andi %71#0, %93 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %100 = andi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %101 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %102 = cmpi eq, %100, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %103 = muli %82#1, %84#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %104 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %105 = select %104[%82#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %106 = muli %84#0, %84#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %109 = shrsi %88#1, %108 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %114 = cmpi sgt, %111#1, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %115 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %116 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %117 = select %99#3[%116, %115] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %118 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %119 = select %99#2[%106, %118] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %120 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %121 = select %99#1[%111#0, %120] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %122 = andi %99#0, %114 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %123:4 = fork [4] %122 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %123#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %123#2, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %123#1, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %124 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %123#0, %124 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %125 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %125, %0#1 : <i32>, <>
  }
}

