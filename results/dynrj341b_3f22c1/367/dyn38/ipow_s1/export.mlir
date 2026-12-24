module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer108"} : <i1>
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
    %10 = mux %24#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %14 = mux %24#1 [%trueResult_0, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %18 = mux %24#2 [%9, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %29 = andi %16, %28 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %32 = cmpi eq, %29, %31 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %33 = buffer %11#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %34 = muli %21#1, %33 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %35 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %36 = select %35[%21#0, %34] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %38:3 = fork [3] %37 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %39 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %41 = buffer %11#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %42 = muli %40, %41 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %47 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %48 = shrsi %47, %46 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %53 = cmpi sgt, %49#3, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %57 = andi %50, %56 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %60 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %61 = cmpi eq, %60, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %62 = muli %38#2, %44#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %63 = buffer %38#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %64 = select %61[%63, %62] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %66 = muli %44#1, %44#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %72 = shrsi %49#2, %71 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %74 = trunci %73#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %77 = cmpi sgt, %73#3, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %78 = buffer %54#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %79 = buffer %65#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %80 = select %78[%79, %38#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %81 = buffer %54#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %83 = select %82[%69#3, %44#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %84 = select %54#1[%73#2, %49#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %85 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %87 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %89 = andi %86, %88 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %93 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %94 = andi %93, %92 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %97 = cmpi eq, %94, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %98 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %99 = muli %98, %69#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %100 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %102 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %104 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %105 = select %103[%101, %104] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %107 = muli %69#0, %69#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %109:4 = fork [4] %108 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %112 = shrsi %73#1, %111 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %115:4 = fork [4] %114 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %119 = cmpi sgt, %115#3, %118 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %120 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %122 = buffer %90#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %123 = buffer %106#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %124 = select %122[%123, %121] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %125 = buffer %90#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %126 = select %125[%109#3, %83] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %127 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %129 = buffer %90#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %130 = select %129[%115#2, %128] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %131 = andi %90#0, %119 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %133:4 = fork [4] %132 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %136 = andi %116, %135 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %139 = cmpi eq, %136, %138 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %140 = buffer %106#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %141 = muli %140, %109#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %142 = buffer %106#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %143 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %145 = select %144[%142, %141] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %148 = muli %109#0, %109#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %149:4 = fork [4] %148 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %152 = shrsi %115#1, %151 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %156 = trunci %155#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %159 = cmpi sgt, %155#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %160 = select %133#3[%147#2, %124] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %161 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %163 = buffer %133#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %164 = buffer %149#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %165 = select %163[%164, %162] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %166 = select %133#1[%155#2, %130] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %167 = buffer %133#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %168 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %169 = andi %167, %168 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %170:4 = fork [4] %169 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %173 = andi %156, %172 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %176 = cmpi eq, %173, %175 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %177 = buffer %149#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %178 = muli %147#1, %177 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %179 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %180 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %181 = select %180[%147#0, %178] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %182:3 = fork [3] %181 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %183 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %184 = buffer %149#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %185 = muli %183, %184 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %186:4 = fork [4] %185 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %189 = shrsi %155#1, %188 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %192:4 = fork [4] %191 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %193 = trunci %192#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %196 = cmpi sgt, %192#3, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %197 = select %170#3[%182#2, %160] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %198 = buffer %186#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %199 = select %170#2[%198, %165] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %200 = select %170#1[%192#2, %166] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %201 = buffer %196, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %202 = andi %170#0, %201 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %203:4 = fork [4] %202 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %206 = buffer %193, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %207 = andi %206, %205 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %210 = cmpi eq, %207, %209 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %211 = buffer %182#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %212 = buffer %186#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %213 = muli %211, %212 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %214 = select %210[%182#0, %213] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %215:3 = fork [3] %214 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %216 = muli %186#0, %186#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %218:4 = fork [4] %217 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %221 = shrsi %192#1, %220 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %224:4 = fork [4] %223 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %225 = buffer %224#0, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %226 = trunci %225 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %229 = cmpi sgt, %224#3, %228 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %230 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %231 = buffer %215#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %232 = select %203#3[%231, %230] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %233 = select %203#2[%218#3, %199] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %234 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %236 = buffer %203#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %237 = select %236[%224#2, %235] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %238 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %239 = andi %203#0, %238 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %242:4 = fork [4] %241 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %245 = andi %226, %244 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %248 = cmpi eq, %245, %247 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %249 = buffer %215#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %250 = muli %249, %218#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %251 = buffer %215#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %252 = select %248[%251, %250] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %255:3 = fork [3] %254 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %256 = buffer %218#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %257 = buffer %218#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %258 = muli %256, %257 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %259:4 = fork [4] %258 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %262 = shrsi %224#1, %261 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %263:4 = fork [4] %262 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %264 = trunci %263#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %265 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %268 = cmpi sgt, %263#3, %267 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %269 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %271 = select %242#3[%255#2, %270] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %272 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %274 = select %242#2[%259#3, %273] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %275 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %277 = select %242#1[%263#2, %276] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %278 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %280 = andi %242#0, %279 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %281:4 = fork [4] %280 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %282 = andi %264, %265 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %283 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %284 = cmpi eq, %282, %283 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %285 = muli %255#1, %259#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %286 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %287 = buffer %286, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %289 = select %288[%255#0, %285] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %290 = muli %259#0, %259#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %291 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %292 = constant %291 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %293 = shrsi %263#1, %292 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %294:2 = fork [2] %293 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %297 = buffer %294#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %299 = cmpi sgt, %298, %296 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %300 = select %281#3[%289, %271] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %301 = select %281#2[%290, %274] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %302 = select %281#1[%294#0, %277] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %303 = andi %281#0, %299 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %304:4 = fork [4] %303 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %305 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %307 = buffer %304#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %307, %306 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %304#2, %302 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %308 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %304#1, %308 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %309 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_12, %falseResult_13 = cond_br %304#0, %310 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %311 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer109"} : <i1>
    %312 = mux %311 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %312, %0#1 : <i32>, <>
  }
}

