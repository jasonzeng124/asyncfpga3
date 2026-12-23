module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.083333332999999996 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %29 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %30 = cmpi eq, %29, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %31 = muli %20#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %33 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %34 = select %33[%32, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %36:3 = fork [3] %35 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %37 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %38 = buffer %37, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %42 = shrsi %16#1, %41 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %44 = trunci %43#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %47 = cmpi sgt, %43#3, %46 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %52 = andi %44, %51 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %55 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %56 = cmpi eq, %55, %54 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %57 = muli %36#2, %39#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %58 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %59 = select %58[%36#1, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %61 = muli %39#1, %39#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %65 = shrsi %43#2, %64 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %70 = cmpi sgt, %66#3, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %71 = buffer %60#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %72 = select %49#3[%71, %36#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %73 = select %49#2[%62#3, %39#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %74 = buffer %43#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %75 = select %49#1[%66#2, %74] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %76 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %77 = andi %49#0, %76 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %82 = andi %67, %81 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %85 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %86 = cmpi eq, %85, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %87 = muli %60#1, %62#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %88 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %89 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %90 = select %89[%88, %87] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %91:3 = fork [3] %90 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %92 = muli %62#0, %62#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %96 = shrsi %66#1, %95 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %98 = trunci %97#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %101 = cmpi sgt, %97#3, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %102 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %103 = buffer %91#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %104 = select %79#3[%103, %102] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %105 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %106 = select %79#2[%93#3, %105] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %107 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %108 = select %79#1[%97#2, %107] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %109 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %110 = andi %79#0, %109 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %115 = andi %98, %114 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %118 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %119 = cmpi eq, %118, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %120 = muli %91#1, %93#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %121 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %122 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %123 = select %122[%121, %120] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %126 = muli %93#0, %93#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %127 = buffer %126, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %131 = shrsi %97#1, %130 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %132:4 = fork [4] %131 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %133 = trunci %132#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %136 = cmpi sgt, %132#3, %135 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %137 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %138 = select %112#3[%125#2, %137] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %139 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %140 = select %112#2[%128#3, %139] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %141 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %142 = select %112#1[%132#2, %141] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %143 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %144 = andi %112#0, %143 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %149 = andi %133, %148 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %153 = cmpi eq, %152, %151 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %154 = muli %125#1, %128#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %155 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %156 = select %155[%125#0, %154] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %157:3 = fork [3] %156 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %158 = muli %128#0, %128#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %162 = shrsi %132#1, %161 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %167 = cmpi sgt, %163#3, %166 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %168 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %169 = buffer %157#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %170 = select %146#3[%169, %168] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %171 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %172 = select %146#2[%159#3, %171] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %173 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %174 = select %146#1[%163#2, %173] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %175 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %176 = andi %146#0, %175 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %178:4 = fork [4] %177 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %181 = andi %164, %180 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %184 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %185 = cmpi eq, %184, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %186 = muli %157#1, %159#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %187 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %188 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %189 = select %188[%187, %186] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %190:3 = fork [3] %189 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %191 = muli %159#0, %159#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %192:4 = fork [4] %191 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %195 = shrsi %163#1, %194 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %196:4 = fork [4] %195 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %197 = trunci %196#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %200 = cmpi sgt, %196#3, %199 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %201 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %202 = buffer %190#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %203 = select %178#3[%202, %201] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %204 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %205 = select %178#2[%192#3, %204] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %206 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %207 = select %178#1[%196#2, %206] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %208 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %209 = andi %178#0, %208 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %211:4 = fork [4] %210 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %214 = andi %197, %213 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %217 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %218 = cmpi eq, %217, %216 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %219 = muli %190#1, %192#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %220 = buffer %190#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %221 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %222 = buffer %221, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %223 = select %222[%220, %219] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %225:3 = fork [3] %224 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %226 = muli %192#0, %192#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %227 = buffer %226, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %228:4 = fork [4] %227 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %231 = shrsi %196#1, %230 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %232:4 = fork [4] %231 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %233 = trunci %232#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %234 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %237 = cmpi sgt, %232#3, %236 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %238 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %239 = select %211#3[%225#2, %238] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %240 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %241 = select %211#2[%228#3, %240] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %242 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %243 = select %211#1[%232#2, %242] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %244 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %245 = andi %211#0, %244 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %247:4 = fork [4] %246 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %248 = andi %233, %234 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %249 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %250 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %251 = buffer %250, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %252 = cmpi eq, %251, %249 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %253 = muli %225#1, %228#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %254 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %255 = select %254[%225#0, %253] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %256 = muli %228#0, %228#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %259 = shrsi %232#1, %258 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %260:2 = fork [2] %259 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %261 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %262 = constant %261 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %263 = cmpi sgt, %260#1, %262 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %264 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %265 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %266 = select %247#3[%265, %264] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %267 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %268 = select %247#2[%256, %267] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %269 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %270 = select %247#1[%260#0, %269] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %271 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %272 = andi %247#0, %271 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %274:4 = fork [4] %273 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %275 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %274#3, %275 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %276 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %274#2, %276 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %277 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %274#1, %277 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %278 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %274#0, %278 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %279 = mux %index_15 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %279, %0#1 : <i32>, <>
  }
}

