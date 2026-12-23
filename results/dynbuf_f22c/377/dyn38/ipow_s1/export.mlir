module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer45"} : <i1>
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
    %10 = mux %22#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %22#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = mux %22#2 [%9, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %27 = andi %17, %26 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %30 = cmpi eq, %27, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %31 = muli %21#1, %13#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %34 = select %33[%21#0, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %35:3 = fork [3] %34 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %36 = muli %13#0, %13#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %40 = shrsi %16#1, %39 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %44 = trunci %43#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %47 = cmpi sgt, %43#3, %46 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %51 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %52 = andi %51, %50 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %55 = cmpi eq, %52, %54 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %56 = muli %35#2, %37#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %57 = select %55[%35#1, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %61 = muli %37#1, %37#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %66 = shrsi %43#2, %65 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %71 = cmpi sgt, %67#3, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %72 = buffer %48#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %73 = select %72[%60#2, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %74 = buffer %48#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %75 = select %74[%63#3, %37#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %76 = select %48#1[%67#2, %43#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %77 = andi %48#0, %71 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %80:4 = fork [4] %79 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %83 = andi %68, %82 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %86 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %87 = buffer %86, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %88 = cmpi eq, %87, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %89 = muli %60#1, %63#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %90 = select %88[%60#0, %89] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %93 = muli %63#0, %63#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %97 = shrsi %67#1, %96 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %101 = buffer %100#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %103 = trunci %102 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %104 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %107 = buffer %100#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %108 = cmpi sgt, %107, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %109 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %111 = buffer %80#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %112 = buffer %92#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %113 = select %111[%112, %110] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %114 = select %80#2[%94#3, %75] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %115 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %116 = select %80#1[%100#2, %115] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %117 = andi %80#0, %108 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %119 = andi %103, %104 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %120 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %121 = cmpi eq, %119, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %122 = muli %92#1, %94#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %123 = select %121[%92#0, %122] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %124 = muli %94#0, %94#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %127 = shrsi %100#1, %126 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %128:2 = fork [2] %127 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %131 = buffer %128#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %133 = cmpi sgt, %132, %130 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %134 = buffer %118#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %135 = buffer %134, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %136 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %137 = select %135[%136, %113] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %138 = buffer %118#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %139 = select %138[%124, %114] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %140 = select %118#1[%128#0, %116] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %141 = andi %118#0, %133 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %144:4 = fork [4] %143 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %145 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %144#3, %146 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %147 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %144#2, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %149 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %144#1, %149 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %150 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %144#0, %151 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %152 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %153 = mux %152 [%8, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %153, %0#1 : <i32>, <>
  }
}

