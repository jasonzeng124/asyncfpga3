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
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %24 = andi %15, %23 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %27 = cmpi eq, %24, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %28 = muli %18#1, %11#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %29 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %30 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %31 = select %30[%29, %28] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %33 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %37 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %38 = shrsi %37, %36 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %43 = cmpi sgt, %39#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %47 = andi %40, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %50 = cmpi eq, %47, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %51 = muli %32#2, %34#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %52 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %53 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %54 = select %53[%52, %51] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %56 = muli %34#1, %34#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %60 = shrsi %39#2, %59 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %65 = cmpi sgt, %61#3, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %66 = select %44#3[%55#2, %32#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %67 = select %44#2[%57#3, %34#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %68 = select %44#1[%61#2, %39#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %69 = andi %44#0, %65 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %73 = andi %62, %72 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %76 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %77 = buffer %76, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %78 = cmpi eq, %77, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %79 = muli %55#1, %57#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %80 = select %78[%55#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %82 = muli %57#0, %57#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %86 = shrsi %61#1, %85 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %89 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %92 = cmpi sgt, %87#3, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %93 = select %70#3[%81#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %94 = select %70#2[%83#3, %67] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %95 = select %70#1[%87#2, %68] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %96 = andi %70#0, %92 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %98 = andi %88, %89 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %99 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %100 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %102 = cmpi eq, %101, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %103 = muli %81#1, %83#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %104 = select %102[%81#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %105 = muli %83#0, %83#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %108 = shrsi %87#1, %107 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %112 = cmpi sgt, %109#1, %111 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %113 = select %97#3[%104, %93] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %114 = select %97#2[%105, %94] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %115 = select %97#1[%109#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %116 = andi %97#0, %112 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %119 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %118#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %120 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %118#2, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %121 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %118#1, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %122 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %118#0, %122 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %123 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %123, %0#1 : <i32>, <>
  }
}

