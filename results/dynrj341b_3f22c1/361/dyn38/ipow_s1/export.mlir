module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %21#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %21#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = mux %21#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %20 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <>
    %result, %index = control_merge [%trueResult_4, %20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %17, %25 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %29 = cmpi eq, %26, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %30 = buffer %19#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %32 = muli %31, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %33 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %35 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %36 = select %35[%34, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37:3 = fork [3] %36 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %38 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %42 = shrsi %16#1, %41 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %44 = trunci %43#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %47 = cmpi sgt, %43#3, %46 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %48 = buffer %47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %52 = andi %44, %51 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %55 = cmpi eq, %52, %54 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %56 = muli %37#2, %39#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %57 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %59 = select %58[%37#1, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %61 = muli %39#1, %39#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %65 = shrsi %43#2, %64 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %67 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %68 = buffer %67, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %69 = trunci %68 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %72 = buffer %66#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %73 = cmpi sgt, %72, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %74 = select %49#3[%60#2, %37#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %75 = select %49#2[%62#3, %39#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %76 = buffer %43#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %77 = select %49#1[%66#2, %76] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %78 = andi %49#0, %73 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %82 = andi %69, %81 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %85 = cmpi eq, %82, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %86 = muli %60#1, %62#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %87 = select %85[%60#0, %86] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %90 = muli %62#0, %62#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %95 = shrsi %66#1, %94 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %98:4 = fork [4] %97 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %102 = buffer %98#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %103 = cmpi sgt, %102, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %104 = select %79#3[%89#2, %74] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %105 = buffer %79#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %106 = select %105[%92#3, %75] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %107 = select %79#1[%98#2, %77] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %108 = buffer %79#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %109 = andi %108, %103 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %113 = andi %99, %112 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %116 = cmpi eq, %113, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %117 = buffer %92#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %118 = muli %89#1, %117 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %119 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %121 = select %120[%89#0, %118] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %122:3 = fork [3] %121 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %123 = muli %92#0, %92#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %127 = shrsi %98#1, %126 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %129 = buffer %128#0, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %130 = trunci %129 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %133 = cmpi sgt, %128#3, %132 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %134 = select %110#3[%122#2, %104] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %135 = select %110#2[%124#3, %106] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %136 = select %110#1[%128#2, %107] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %137 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %138 = andi %110#0, %137 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %139:4 = fork [4] %138 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %142 = andi %130, %141 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %145 = cmpi eq, %142, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %146 = muli %122#1, %124#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %147 = select %145[%122#0, %146] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %148:3 = fork [3] %147 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %149 = muli %124#0, %124#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %150:4 = fork [4] %149 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %153 = shrsi %128#1, %152 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %154:4 = fork [4] %153 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %155 = buffer %154#0, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %156 = trunci %155 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %159 = buffer %154#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %160 = cmpi sgt, %159, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %161 = select %139#3[%148#2, %134] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %162 = select %139#2[%150#3, %135] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %163 = select %139#1[%154#2, %136] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %164 = andi %139#0, %160 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %165:4 = fork [4] %164 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %168 = andi %156, %167 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %171 = cmpi eq, %168, %170 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %172 = muli %148#1, %150#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %173 = select %171[%148#0, %172] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %174:3 = fork [3] %173 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %175 = muli %150#0, %150#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %176:4 = fork [4] %175 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %179 = buffer %154#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %181 = shrsi %180, %178 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %182:4 = fork [4] %181 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %183 = trunci %182#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %186 = cmpi sgt, %182#3, %185 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %187 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %188 = select %165#3[%174#2, %187] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %189 = select %165#2[%176#3, %162] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %190 = select %165#1[%182#2, %163] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %191 = andi %165#0, %186 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %192:4 = fork [4] %191 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %195 = andi %183, %194 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %198 = cmpi eq, %195, %197 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %199 = muli %174#1, %176#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %200 = buffer %198, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %201 = select %200[%174#0, %199] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %202:3 = fork [3] %201 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %203 = muli %176#0, %176#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %204:4 = fork [4] %203 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %207 = shrsi %182#1, %206 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %208:4 = fork [4] %207 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %209 = buffer %208#0, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %210 = trunci %209 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %211 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %214 = cmpi sgt, %208#3, %213 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %215 = select %192#3[%202#2, %188] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %216 = select %192#2[%204#3, %189] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %217 = select %192#1[%208#2, %190] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %218 = andi %192#0, %214 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %220 = andi %210, %211 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %221 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %222 = cmpi eq, %220, %221 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %223 = muli %202#1, %204#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %224 = select %222[%202#0, %223] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %225 = muli %204#0, %204#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %228 = shrsi %208#1, %227 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %229:2 = fork [2] %228 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %230 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %231 = constant %230 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %232 = cmpi sgt, %229#1, %231 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %233 = select %219#3[%224, %215] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %234 = select %219#2[%225, %216] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %235 = select %219#1[%229#0, %217] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %236 = andi %219#0, %232 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %237:4 = fork [4] %236 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %237#3, %234 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %237#2, %235 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %237#1, %233 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %238 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_12, %falseResult_13 = cond_br %237#0, %238 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %239 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %239, %0#1 : <i32>, <>
  }
}

