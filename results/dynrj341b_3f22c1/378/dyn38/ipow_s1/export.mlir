module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer42"} : <i1>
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
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %21#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = mux %21#2 [%9, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %16, %25 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %29 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %31 = cmpi eq, %30, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %32 = muli %20#1, %13#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %33 = select %31[%20#0, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %35 = muli %13#0, %13#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %39 = shrsi %15#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %43 = trunci %42#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %46 = cmpi sgt, %42#3, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %50 = andi %43, %49 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %53 = buffer %50, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %54 = cmpi eq, %53, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %55 = muli %34#2, %36#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %56 = select %54[%34#1, %55] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %60 = muli %36#1, %36#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %65 = shrsi %42#2, %64 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %70 = cmpi sgt, %66#3, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %71 = buffer %47#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %72 = select %71[%59#2, %34#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %73 = buffer %47#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %74 = select %73[%62#3, %36#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %75 = select %47#1[%66#2, %42#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %76 = andi %47#0, %70 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %77 = buffer %76, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %82 = andi %67, %81 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %85 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %86 = cmpi eq, %85, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %87 = muli %59#1, %62#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %88 = select %86[%59#0, %87] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %92 = muli %62#0, %62#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %93 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %97 = shrsi %66#1, %96 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %101 = buffer %100#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %103 = trunci %102 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %104 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %107 = cmpi sgt, %100#3, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %108 = buffer %79#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %109 = select %108[%91#2, %72] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %110 = buffer %79#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %111 = select %110[%94#3, %74] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %112 = buffer %75, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %113 = select %79#1[%100#2, %112] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %114 = andi %79#0, %107 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %116:4 = fork [4] %115 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %117 = andi %103, %104 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %118 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %119 = cmpi eq, %117, %118 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %120 = muli %91#1, %94#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %121 = buffer %119, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %122 = select %121[%91#0, %120] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %123 = muli %94#0, %94#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %126 = shrsi %100#1, %125 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %130 = buffer %127#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %131 = cmpi sgt, %130, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %132 = select %116#3[%122, %109] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %133 = select %116#2[%123, %111] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %134 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %135 = select %116#1[%127#0, %134] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %136 = buffer %131, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %137 = andi %116#0, %136 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %140:4 = fork [4] %139 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %141 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %140#3, %142 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %143 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %140#2, %144 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %145 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %140#1, %146 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %147 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %140#0, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %149 = mux %index_15 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %149, %0#1 : <i32>, <>
  }
}

