module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.250000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %43 = cmpi sgt, %39#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %48 = andi %40, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %51 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %52 = cmpi eq, %51, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %53 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %54 = select %52[%33#1, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %57 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %58 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %62 = shrsi %39#2, %61 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %64 = trunci %63#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %67 = cmpi sgt, %63#3, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %68 = select %45#3[%56#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %69 = select %45#2[%59#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %70 = buffer %39#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %71 = select %45#1[%63#2, %70] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %72 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %73 = andi %45#0, %72 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %77 = andi %64, %76 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %80 = cmpi eq, %77, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %81 = muli %56#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %83 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %84 = select %83[%56#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %86 = muli %59#0, %59#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %90 = shrsi %63#1, %89 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %91 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %93 = trunci %92#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %96 = cmpi sgt, %92#3, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %97 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %98 = buffer %74#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %99 = buffer %85#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %100 = select %98[%99, %97] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %101 = select %74#2[%87#3, %69] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %102 = select %74#1[%92#2, %71] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %103 = andi %74#0, %96 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %105:4 = fork [4] %104 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %108 = andi %93, %107 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %111 = cmpi eq, %108, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %112 = muli %85#1, %87#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %113 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %115 = select %114[%85#0, %112] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %118 = muli %87#0, %87#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %123 = shrsi %92#1, %122 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %128 = cmpi sgt, %124#3, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %129 = select %105#3[%117#2, %100] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %130 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %131 = select %105#2[%120#3, %130] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %132 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %133 = select %105#1[%124#2, %132] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %134 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %135 = andi %105#0, %134 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %139 = andi %125, %138 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %142 = cmpi eq, %139, %141 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %143 = muli %117#1, %120#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %144 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %146 = select %145[%117#0, %143] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %148 = muli %120#0, %120#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %149:4 = fork [4] %148 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %152 = shrsi %124#1, %151 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %153 = buffer %152, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %154:4 = fork [4] %153 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %155 = trunci %154#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %158 = cmpi sgt, %154#3, %157 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %159 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %160 = buffer %136#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %161 = select %160[%147#2, %159] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %162 = select %136#2[%149#3, %131] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %163 = select %136#1[%154#2, %133] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %164 = andi %136#0, %158 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %166:4 = fork [4] %165 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %169 = andi %155, %168 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %172 = cmpi eq, %169, %171 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %173 = muli %147#1, %149#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %175 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %176 = select %175[%147#0, %173] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %178:3 = fork [3] %177 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %179 = muli %149#0, %149#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %180 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %181:4 = fork [4] %180 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %184 = shrsi %154#1, %183 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %186:4 = fork [4] %185 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %190 = cmpi sgt, %186#3, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %191 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %192 = buffer %166#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %193 = select %192[%178#2, %191] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %194 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %195 = select %166#2[%181#3, %194] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %196 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %197 = select %166#1[%186#2, %196] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %198 = andi %166#0, %190 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %200:4 = fork [4] %199 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %203 = andi %187, %202 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %206 = cmpi eq, %203, %205 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %207 = muli %178#1, %181#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %208 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %209 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %210 = select %209[%178#0, %207] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %211:3 = fork [3] %210 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %212 = muli %181#0, %181#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %213:4 = fork [4] %212 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %216 = shrsi %186#1, %215 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %217 = buffer %216, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %218:4 = fork [4] %217 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %219 = trunci %218#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %220 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %223 = cmpi sgt, %218#3, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %224 = select %200#3[%211#2, %193] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %225 = buffer %195, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %226 = select %200#2[%213#3, %225] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %227 = buffer %197, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %228 = select %200#1[%218#2, %227] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %229 = andi %200#0, %223 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %231:4 = fork [4] %230 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %232 = andi %219, %220 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %233 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %234 = cmpi eq, %232, %233 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %235 = muli %211#1, %213#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %236 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %237 = buffer %236, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %238 = select %237[%211#0, %235] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %239 = muli %213#0, %213#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %242 = shrsi %218#1, %241 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %246 = cmpi sgt, %243#1, %245 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %247 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %248 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %249 = select %231#3[%248, %247] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %250 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %251 = select %231#2[%239, %250] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %252 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %253 = select %231#1[%243#0, %252] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %254 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %255 = andi %231#0, %254 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %256:4 = fork [4] %255 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %256#3, %251 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %256#2, %253 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %256#1, %249 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %257 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %256#0, %257 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %258 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %258, %0#1 : <i32>, <>
  }
}

