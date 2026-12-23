module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer135"} : <i1>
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
    %10 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %12 = mux %24#0 [%trueResult, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %24#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i32>
    %20 = mux %24#2 [%9, %19] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %29 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %31 = andi %30, %28 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %34 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %36 = cmpi eq, %35, %33 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %37 = muli %22#1, %14#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %38 = select %36[%22#0, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %41:3 = fork [3] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %42 = muli %14#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %48 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %50 = shrsi %49, %47 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %55 = cmpi sgt, %51#3, %54 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %61 = andi %52, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %64 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %66 = cmpi eq, %65, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %67 = muli %41#2, %45#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %68 = select %66[%41#1, %67] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %72 = muli %45#1, %45#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %76 = shrsi %51#2, %75 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %83 = cmpi sgt, %79#3, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %84 = buffer %58#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %85 = select %84[%71#2, %41#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %86 = buffer %58#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %87 = buffer %73#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %88 = select %86[%87, %45#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %89 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %91 = select %58#1[%79#2, %90] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %92 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %94 = andi %58#0, %93 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %95:4 = fork [4] %94 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %98 = andi %80, %97 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %101 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %102 = cmpi eq, %101, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %103 = buffer %73#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %104 = muli %71#1, %103 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %105 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %106 = select %105[%71#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %109 = muli %73#0, %73#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %113 = shrsi %79#1, %112 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %114:4 = fork [4] %113 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %115 = trunci %114#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %118 = cmpi sgt, %114#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %119 = buffer %95#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %120 = select %119[%108#2, %85] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %121 = buffer %95#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %122 = buffer %110#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %123 = select %121[%122, %88] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %124 = select %95#1[%114#2, %91] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %125 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %127 = andi %95#0, %126 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %133 = andi %115, %132 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %136 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %138 = cmpi eq, %137, %135 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %139 = buffer %110#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %140 = muli %108#1, %139 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %141 = select %138[%108#0, %140] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %145 = buffer %110#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %146 = buffer %110#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %147 = muli %145, %146 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %148:4 = fork [4] %147 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %151 = shrsi %114#1, %150 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %154:4 = fork [4] %153 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %155 = trunci %154#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %158 = cmpi sgt, %154#3, %157 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %159 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %161 = buffer %130#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %162 = select %161[%144#2, %160] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %163 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %165 = buffer %130#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %166 = buffer %148#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %167 = select %165[%166, %164] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %168 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %170 = select %130#1[%154#2, %169] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %171 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %173 = andi %130#0, %172 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %174:4 = fork [4] %173 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %177 = andi %155, %176 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %180 = cmpi eq, %177, %179 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %181 = muli %144#1, %148#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %182 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %183 = buffer %182, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %185 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %186 = select %184[%144#0, %185] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %187:3 = fork [3] %186 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %188 = muli %148#0, %148#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %190:4 = fork [4] %189 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %193 = shrsi %154#1, %192 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %194:4 = fork [4] %193 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %195 = trunci %194#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %198 = cmpi sgt, %194#3, %197 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %199 = buffer %174#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %200 = select %199[%187#2, %162] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %201 = buffer %174#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %202 = select %201[%190#3, %167] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %203 = select %174#1[%194#2, %170] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %204 = buffer %174#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %206 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %208 = andi %205, %207 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %209:4 = fork [4] %208 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %212 = andi %195, %211 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %216 = buffer %215, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %218 = cmpi eq, %217, %214 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %219 = buffer %187#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %220 = muli %219, %190#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %221 = select %218[%187#0, %220] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %224:3 = fork [3] %223 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %225 = muli %190#0, %190#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %228:4 = fork [4] %227 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %231 = buffer %194#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %233 = shrsi %232, %230 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %234:4 = fork [4] %233 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %235 = trunci %234#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %236 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %237 = constant %236 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %238 = cmpi sgt, %234#3, %237 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %239 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %241 = buffer %209#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %243 = select %242[%224#2, %240] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %244 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %246 = buffer %209#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %248 = select %247[%228#3, %245] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %249 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %251 = select %209#1[%234#2, %250] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %252 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i1>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %254 = andi %209#0, %253 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %257:4 = fork [4] %256 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %260 = andi %235, %259 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %261 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %262 = constant %261 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %263 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %264 = buffer %263, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %266 = cmpi eq, %265, %262 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %267 = muli %224#1, %228#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %268 = select %266[%224#0, %267] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %271:3 = fork [3] %270 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %272 = muli %228#0, %228#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %273:4 = fork [4] %272 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %274 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %275 = constant %274 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %276 = buffer %234#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %277 = shrsi %276, %275 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %280:4 = fork [4] %279 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %281 = trunci %280#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %282 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %285 = cmpi sgt, %280#3, %284 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %286 = buffer %257#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %287 = select %286[%271#2, %243] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %288 = buffer %257#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %289 = select %288[%273#3, %248] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %290 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %292 = buffer %257#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %293 = select %292[%280#2, %291] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %294 = andi %257#0, %285 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %297:4 = fork [4] %296 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %298 = andi %281, %282 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %299 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %300 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %301 = buffer %300, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %303 = cmpi eq, %302, %299 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %304 = buffer %273#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %305 = muli %271#1, %304 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %306 = select %303[%271#0, %305] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %307 = muli %273#0, %273#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %308 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %309 = constant %308 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %310 = shrsi %280#1, %309 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %311:2 = fork [2] %310 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %312 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %313 = constant %312 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %314 = cmpi sgt, %311#1, %313 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %315 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %317 = buffer %297#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %318 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i32>
    %320 = select %317[%319, %316] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %321 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %323 = buffer %297#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %324 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i32>
    %325 = select %323[%324, %322] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %326 = select %297#1[%311#0, %293] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %327 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i1>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i1>
    %329 = andi %297#0, %328 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i1>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i1>
    %332:4 = fork [4] %331 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %332#3, %325 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %333 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i32>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i32>
    %335 = buffer %332#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %335, %334 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %332#1, %320 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %336 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %332#0, %337 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %338 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer136"} : <i32>
    %339 = mux %index_15 [%338, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %340 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer137"} : <>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer138"} : <>
    %result_14, %index_15 = control_merge [%341, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %339, %0#1 : <i32>, <>
  }
}

