module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %8 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %10 = mux %21#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %21#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = mux %21#2 [%9, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %17, %25 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %29 = cmpi eq, %26, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %30 = muli %20#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %31 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %32 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %33 = select %32[%31, %30] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %35 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %39 = shrsi %16#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %41 = trunci %40#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %44 = cmpi sgt, %40#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %49 = andi %41, %48 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %52 = cmpi eq, %49, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %53 = muli %34#2, %36#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %55 = select %54[%34#1, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %58 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %59 = buffer %58, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %60:4 = fork [4] %59 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %63 = shrsi %40#2, %62 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %68 = cmpi sgt, %64#3, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %70 = select %46#3[%57#2, %69] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %71 = buffer %36#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %72 = select %46#2[%60#3, %71] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %73 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %74 = select %46#1[%64#2, %73] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %75 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %76 = andi %46#0, %75 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %80 = andi %65, %79 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %83 = cmpi eq, %80, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %84 = muli %57#1, %60#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %86 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %87 = select %86[%57#0, %84] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %88:3 = fork [3] %87 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %89 = muli %60#0, %60#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %90:4 = fork [4] %89 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %93 = shrsi %64#1, %92 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %95 = trunci %94#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %96 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %99 = cmpi sgt, %94#3, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %100 = select %77#3[%88#2, %70] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %101 = select %77#2[%90#3, %72] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %102 = select %77#1[%94#2, %74] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %103 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %104 = andi %77#0, %103 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %106:4 = fork [4] %105 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %107 = andi %95, %96 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %108 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %109 = cmpi eq, %107, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %110 = muli %88#1, %90#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %112 = buffer %111, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %113 = select %112[%88#0, %110] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %114 = muli %90#0, %90#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %117 = shrsi %94#1, %116 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %121 = cmpi sgt, %118#1, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %122 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %123 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %124 = select %106#3[%123, %122] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %125 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %126 = select %106#2[%114, %125] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %127 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %128 = select %106#1[%118#0, %127] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %129 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %130 = andi %106#0, %129 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %131:4 = fork [4] %130 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %131#3, %126 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %131#2, %128 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %131#1, %124 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %132 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %131#0, %132 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %133 = mux %index_15 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %133, %0#1 : <i32>, <>
  }
}

