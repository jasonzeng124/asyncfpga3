module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer97"} : <i1>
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
    %10 = mux %25#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %25#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %14 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %15 = mux %13 [%trueResult_0, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = buffer %25#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %20 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %22 = mux %19 [%9, %21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %24 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <>
    %result, %index = control_merge [%trueResult_4, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %30 = andi %17, %29 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %33 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %34 = cmpi eq, %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %35 = buffer %12#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %36 = muli %23#1, %35 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %37 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %38 = select %34[%37, %36] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %41 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %45 = shrsi %16#1, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %49 = trunci %48#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %52 = cmpi sgt, %48#3, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %56 = buffer %49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %57 = andi %56, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %60 = cmpi eq, %57, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %61 = buffer %42#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %62 = muli %40#2, %61 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %63 = select %60[%40#1, %62] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %65 = muli %42#1, %42#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %70 = shrsi %48#2, %69 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %75 = cmpi sgt, %71#3, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %76 = buffer %53#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %77 = buffer %64#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %79 = select %76[%78, %40#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %80 = buffer %53#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %81 = select %80[%67#3, %42#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %82 = select %53#1[%71#2, %48#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %83 = andi %53#0, %75 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %85:4 = fork [4] %84 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %88 = andi %72, %87 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %91 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %93 = cmpi eq, %92, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %94 = buffer %64#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %95 = muli %94, %67#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %96 = select %93[%64#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %100 = muli %67#0, %67#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %104 = shrsi %71#1, %103 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %106:4 = fork [4] %105 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %110 = cmpi sgt, %106#3, %109 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %111 = buffer %85#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %112 = select %111[%99#2, %79] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %113 = buffer %85#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %114 = select %113[%101#3, %81] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %115 = select %85#1[%106#2, %82] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %116 = andi %85#0, %110 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %117:4 = fork [4] %116 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %120 = andi %107, %119 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %123 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %124 = cmpi eq, %123, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %125 = buffer %101#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %126 = muli %99#1, %125 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %127 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %129 = select %128[%99#0, %126] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %130:3 = fork [3] %129 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %131 = muli %101#0, %101#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %137 = shrsi %106#1, %136 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %138:4 = fork [4] %137 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %142 = buffer %138#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %143 = cmpi sgt, %142, %141 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %144 = buffer %117#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %145 = select %144[%130#2, %112] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %146 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %147 = buffer %117#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %148 = select %147[%134#3, %146] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %149 = select %117#1[%138#2, %115] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %150 = buffer %117#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %152 = andi %151, %143 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %158 = andi %139, %157 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %161 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %162 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %163 = cmpi eq, %162, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %164 = muli %130#1, %134#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %165 = select %163[%130#0, %164] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %168:3 = fork [3] %167 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %169 = muli %134#0, %134#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %170:4 = fork [4] %169 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %173 = shrsi %138#1, %172 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %176 = trunci %175#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %179 = cmpi sgt, %175#3, %178 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %180 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %182 = buffer %155#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %183 = buffer %182, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %184 = buffer %168#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %185 = select %183[%184, %181] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %186 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %187 = select %155#2[%170#3, %186] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %188 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %190 = buffer %155#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %191 = select %190[%175#2, %189] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %192 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %193 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %195 = andi %192, %194 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %196:4 = fork [4] %195 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %199 = andi %176, %198 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %202 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %203 = buffer %202, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %205 = cmpi eq, %204, %201 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %206 = buffer %170#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %207 = muli %168#1, %206 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %208 = select %205[%168#0, %207] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %210:3 = fork [3] %209 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %211 = muli %170#0, %170#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %213:4 = fork [4] %212 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %216 = shrsi %175#1, %215 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %223 = cmpi sgt, %219#3, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %224 = buffer %196#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %225 = select %224[%210#2, %185] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %226 = buffer %187, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %227 = select %196#2[%213#3, %226] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %228 = select %196#1[%219#2, %191] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %229 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %230 = andi %196#0, %229 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %231:4 = fork [4] %230 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %234 = buffer %220, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %235 = andi %234, %233 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %236 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %237 = constant %236 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %238 = cmpi eq, %235, %237 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %239 = muli %210#1, %213#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %240 = select %238[%210#0, %239] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %243:3 = fork [3] %242 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %244 = muli %213#0, %213#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %245 = buffer %244, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %246:4 = fork [4] %245 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %249 = buffer %219#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %250 = shrsi %249, %248 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %252:4 = fork [4] %251 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %253 = buffer %252#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %254 = buffer %253, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %256 = trunci %255 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %257 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %260 = cmpi sgt, %252#3, %259 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %261 = buffer %231#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %262 = buffer %261, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %263 = select %262[%243#2, %225] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %264 = select %231#2[%246#3, %227] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %265 = select %231#1[%252#2, %228] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %266 = andi %231#0, %260 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %268:4 = fork [4] %267 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %269 = andi %256, %257 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %270 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %271 = cmpi eq, %269, %270 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %272 = muli %243#1, %246#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %273 = select %271[%243#0, %272] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %274 = muli %246#0, %246#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %277 = shrsi %252#1, %276 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %279:2 = fork [2] %278 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %282 = cmpi sgt, %279#1, %281 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %283 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %284 = buffer %268#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %285 = select %284[%273, %283] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %286 = select %268#2[%274, %264] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %287 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %289 = buffer %268#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %290 = select %289[%279#0, %288] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %291 = andi %268#0, %282 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %292:4 = fork [4] %291 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %293 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %295 = buffer %292#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %295, %294 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %296 = buffer %292#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %297, %290 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %298 = buffer %292#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %298, %285 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %299 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_12, %falseResult_13 = cond_br %292#0, %299 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %300 = mux %index_15 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %300, %0#1 : <i32>, <>
  }
}

