module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.250000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %39 = shrsi %16#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %41 = trunci %40#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %44 = cmpi sgt, %40#3, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %49 = andi %41, %48 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %52 = cmpi eq, %49, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %53 = muli %34#2, %36#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %55 = select %54[%34#1, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %57 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %61 = shrsi %40#2, %60 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %63 = trunci %62#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %66 = cmpi sgt, %62#3, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %67 = buffer %56#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %68 = select %46#3[%67, %34#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %69 = select %46#2[%58#3, %36#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %70 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %71 = select %46#1[%62#2, %70] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %72 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %73 = andi %46#0, %72 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %77 = andi %63, %76 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %80 = cmpi eq, %77, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %81 = muli %56#1, %58#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %82 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %83 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %84 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %85 = select %84[%82, %81] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %87 = muli %58#0, %58#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %91 = shrsi %62#1, %90 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %93 = trunci %92#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %96 = cmpi sgt, %92#3, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %97 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %98 = buffer %74#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %99 = select %98[%86#2, %97] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %100 = select %74#2[%88#3, %69] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %101 = select %74#1[%92#2, %71] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %102 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %103 = andi %74#0, %102 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %105:4 = fork [4] %104 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %108 = andi %93, %107 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %111 = cmpi eq, %108, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %112 = muli %86#1, %88#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %113 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %115 = select %114[%86#0, %112] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %118 = muli %88#0, %88#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %123 = shrsi %92#1, %122 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %128 = cmpi sgt, %124#3, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %129 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %130 = select %105#3[%117#2, %129] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %131 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %132 = select %105#2[%120#3, %131] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %133 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %134 = select %105#1[%124#2, %133] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %135 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %136 = andi %105#0, %135 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %137:4 = fork [4] %136 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %140 = andi %125, %139 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %143 = cmpi eq, %140, %142 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %144 = muli %117#1, %120#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %145 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %146 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %147 = select %146[%117#0, %144] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %148:3 = fork [3] %147 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %149 = muli %120#0, %120#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %150:4 = fork [4] %149 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %153 = shrsi %124#1, %152 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %154:4 = fork [4] %153 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %155 = trunci %154#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %158 = cmpi sgt, %154#3, %157 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %159 = select %137#3[%148#2, %130] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %160 = select %137#2[%150#3, %132] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %161 = select %137#1[%154#2, %134] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %162 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %163 = andi %137#0, %162 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %165:4 = fork [4] %164 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %168 = andi %155, %167 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %171 = cmpi eq, %168, %170 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %172 = muli %148#1, %150#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %173 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %174 = buffer %173, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %175 = select %174[%148#0, %172] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %176:3 = fork [3] %175 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %177 = muli %150#0, %150#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %178:4 = fork [4] %177 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %181 = shrsi %154#1, %180 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %182:4 = fork [4] %181 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %183 = trunci %182#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %186 = cmpi sgt, %182#3, %185 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %187 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %188 = buffer %176#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %189 = select %165#3[%188, %187] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %190 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %191 = select %165#2[%178#3, %190] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %192 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %193 = select %165#1[%182#2, %192] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %194 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %195 = andi %165#0, %194 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %196:4 = fork [4] %195 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %199 = andi %183, %198 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %202 = cmpi eq, %199, %201 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %203 = muli %176#1, %178#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %204 = buffer %176#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %205 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %206 = buffer %205, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %207 = select %206[%204, %203] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %208:3 = fork [3] %207 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %209 = muli %178#0, %178#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %210:4 = fork [4] %209 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %213 = shrsi %182#1, %212 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %214:4 = fork [4] %213 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %215 = trunci %214#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %216 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %219 = cmpi sgt, %214#3, %218 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %220 = select %196#3[%208#2, %189] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %221 = select %196#2[%210#3, %191] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %222 = select %196#1[%214#2, %193] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %223 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %224 = andi %196#0, %223 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %226:4 = fork [4] %225 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %227 = andi %215, %216 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %228 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %229 = cmpi eq, %227, %228 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %230 = muli %208#1, %210#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %231 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %232 = buffer %231, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %233 = select %232[%208#0, %230] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %234 = muli %210#0, %210#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %237 = shrsi %214#1, %236 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %241 = cmpi sgt, %238#1, %240 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %242 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %243 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %244 = select %226#3[%243, %242] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %245 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %246 = select %226#2[%234, %245] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %247 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %248 = select %226#1[%238#0, %247] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %249 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %250 = andi %226#0, %249 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %251:4 = fork [4] %250 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %251#3, %246 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %251#2, %248 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %251#1, %244 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %252 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %251#0, %252 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %253 = mux %index_15 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %253, %0#1 : <i32>, <>
  }
}

