module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %38 = shrsi %15#1, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %43 = cmpi sgt, %39#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %48 = andi %40, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %51 = cmpi eq, %48, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %52 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %53 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %54 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %55 = buffer %54, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %56 = select %55[%53, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %58 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %62 = shrsi %39#2, %61 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %64 = trunci %63#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %67 = cmpi sgt, %63#3, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %68 = select %45#3[%57#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %69 = select %45#2[%59#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %70 = buffer %39#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %71 = select %45#1[%63#2, %70] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %72 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %73 = andi %45#0, %72 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %77 = andi %64, %76 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %80 = cmpi eq, %77, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %81 = muli %57#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %83 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %84 = select %83[%57#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %86 = muli %59#0, %59#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %90 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %91 = shrsi %90, %89 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %93 = trunci %92#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %94 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %97 = cmpi sgt, %92#3, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %98 = select %74#3[%85#2, %68] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %99 = select %74#2[%87#3, %69] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %100 = select %74#1[%92#2, %71] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %101 = andi %74#0, %97 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %103 = andi %93, %94 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %104 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %105 = cmpi eq, %103, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %106 = muli %85#1, %87#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %107 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %108 = buffer %107, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %109 = select %108[%85#0, %106] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %110 = muli %87#0, %87#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %113 = shrsi %92#1, %112 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %117 = cmpi sgt, %114#1, %116 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %118 = select %102#3[%109, %98] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %119 = select %102#2[%110, %99] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %120 = select %102#1[%114#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %121 = andi %102#0, %117 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %122#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %122#2, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %122#1, %118 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %123 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %122#0, %123 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %124 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %124, %0#1 : <i32>, <>
  }
}

