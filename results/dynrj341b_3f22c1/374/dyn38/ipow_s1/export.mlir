module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer69"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer70"} : <i1>
    %7:4 = fork [4] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %9 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer71"} : <i1>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %11 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %7#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %12 = mux %27#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %27#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %21 = mux %27#2 [%11, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %25 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <>
    %result, %index = control_merge [%trueResult_4, %26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %32 = andi %20, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %35 = cmpi eq, %32, %34 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %36 = buffer %24#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %37 = muli %36, %15#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %38 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %40 = select %39[%24#0, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %43 = muli %15#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %48 = shrsi %19#1, %47 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %53 = cmpi sgt, %49#3, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %56:4 = fork [4] %55 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %59 = andi %50, %58 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %62 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %64 = cmpi eq, %63, %61 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %65 = buffer %45#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %66 = muli %42#2, %65 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %67 = select %64[%42#1, %66] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %71 = muli %45#1, %45#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %76 = shrsi %49#2, %75 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %83 = cmpi sgt, %79#3, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %84 = select %56#3[%70#2, %42#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %85 = select %56#2[%73#3, %45#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %86 = buffer %49#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %88 = select %56#1[%79#2, %87] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %89 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %91 = andi %56#0, %90 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %95 = andi %80, %94 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %100 = cmpi eq, %99, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %101 = muli %70#1, %73#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %102 = select %100[%70#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %106 = muli %73#0, %73#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %109:4 = fork [4] %108 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %112 = shrsi %79#1, %111 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %114 = trunci %113#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %115 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %118 = cmpi sgt, %113#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %119 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %121 = buffer %92#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %123 = select %122[%105#2, %120] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %124 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %126 = buffer %92#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %128 = select %127[%109#3, %125] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %129 = select %92#1[%113#2, %88] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %130 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %132 = andi %92#0, %131 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %135:4 = fork [4] %134 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %136 = andi %114, %115 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %137 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %138 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %139 = buffer %138, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %141 = cmpi eq, %140, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %142 = muli %105#1, %109#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %143 = select %141[%105#0, %142] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %144 = muli %109#0, %109#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %147 = buffer %113#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %149 = shrsi %148, %146 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %153 = cmpi sgt, %150#1, %152 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %154 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %156 = select %135#3[%155, %123] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %157 = select %135#2[%144, %128] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %158 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %160 = select %135#1[%150#0, %159] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %161 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %163 = andi %135#0, %162 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %164:4 = fork [4] %163 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %165 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %167 = buffer %164#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %168, %166 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %169 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %171 = buffer %164#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %172, %170 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %173 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %175 = buffer %164#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %176, %174 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %177 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %164#0, %177 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %178 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %179 = mux %178 [%10, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %179, %0#1 : <i32>, <>
  }
}

