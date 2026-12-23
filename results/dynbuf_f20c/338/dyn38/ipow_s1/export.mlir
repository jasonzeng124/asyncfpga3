module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %trueResult_6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %10 = mux %22#0 [%trueResult, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %22#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %14 = mux %13 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %18 = trunci %17#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %19 = mux %22#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %27 = andi %18, %26 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %30 = cmpi eq, %27, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %31 = muli %21#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %33 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %34 = select %33[%32, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %35:3 = fork [3] %34 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %36 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %40 = buffer %17#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %41 = shrsi %40, %39 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %43 = trunci %42#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %46 = cmpi sgt, %42#3, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %50 = andi %43, %49 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %53 = cmpi eq, %50, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %54 = muli %35#2, %37#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %55 = buffer %35#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %56 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %57 = select %56[%55, %54] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %59 = muli %37#1, %37#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %60:4 = fork [4] %59 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %63 = shrsi %42#2, %62 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %68 = cmpi sgt, %64#3, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = select %47#3[%58#2, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %70 = select %47#2[%60#3, %37#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %71 = select %47#1[%64#2, %42#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %72 = andi %47#0, %68 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %76 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %77 = andi %76, %75 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %80 = cmpi eq, %77, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %81 = muli %58#1, %60#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %83 = select %82[%58#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %85 = muli %60#0, %60#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %86:4 = fork [4] %85 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %89 = shrsi %64#1, %88 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %90:4 = fork [4] %89 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %91 = trunci %90#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %94 = cmpi sgt, %90#3, %93 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %95 = select %73#3[%84#2, %69] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %96 = select %73#2[%86#3, %70] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %97 = select %73#1[%90#2, %71] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %98 = andi %73#0, %94 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %103 = andi %91, %102 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %106 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %107 = buffer %106, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %108 = cmpi eq, %107, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %109 = muli %84#1, %86#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %110 = select %108[%84#0, %109] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %113 = muli %86#0, %86#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %115:4 = fork [4] %114 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %118 = shrsi %90#1, %117 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %119:4 = fork [4] %118 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %123 = cmpi sgt, %119#3, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %124 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %125 = buffer %100#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %126 = select %125[%112#2, %124] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %127 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %128 = buffer %100#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %129 = select %128[%115#3, %127] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %130 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %131 = select %100#1[%119#2, %130] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %132 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %133 = andi %100#0, %132 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %137 = andi %120, %136 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %140 = cmpi eq, %137, %139 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %141 = muli %112#1, %115#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %142 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %143 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %144 = select %143[%112#0, %141] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %145:3 = fork [3] %144 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %146 = muli %115#0, %115#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %150 = shrsi %119#1, %149 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %151:4 = fork [4] %150 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %152 = trunci %151#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %155 = buffer %151#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %156 = cmpi sgt, %155, %154 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %157 = buffer %134#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %158 = select %157[%145#2, %126] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %159 = select %134#2[%147#3, %129] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %160 = select %134#1[%151#2, %131] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %161 = andi %134#0, %156 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %162:4 = fork [4] %161 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %165 = andi %152, %164 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %168 = cmpi eq, %165, %167 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %169 = muli %145#1, %147#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %170 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %171 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %172 = select %171[%145#0, %169] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %173:3 = fork [3] %172 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %174 = muli %147#0, %147#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %178 = shrsi %151#1, %177 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %179:4 = fork [4] %178 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %183 = buffer %179#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %184 = cmpi sgt, %183, %182 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %185 = select %162#3[%173#2, %158] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %186 = select %162#2[%175#3, %159] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %187 = select %162#1[%179#2, %160] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %188 = andi %162#0, %184 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %190:4 = fork [4] %189 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %193 = andi %180, %192 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %196 = cmpi eq, %193, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %197 = muli %173#1, %175#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %198 = buffer %196, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %199 = select %198[%173#0, %197] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %200:3 = fork [3] %199 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %201 = muli %175#0, %175#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %202:4 = fork [4] %201 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %205 = shrsi %179#1, %204 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %206:4 = fork [4] %205 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %207 = trunci %206#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %208 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %211 = cmpi sgt, %206#3, %210 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %212 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %213 = buffer %200#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %214 = select %190#3[%213, %212] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %215 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %216 = select %190#2[%202#3, %215] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %217 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %218 = buffer %190#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %219 = select %218[%206#2, %217] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %220 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %221 = andi %190#0, %220 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %222 = buffer %221, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %223:4 = fork [4] %222 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %224 = andi %207, %208 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %225 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %226 = cmpi eq, %224, %225 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %227 = muli %200#1, %202#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %228 = buffer %200#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %229 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %230 = buffer %229, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %231 = select %230[%228, %227] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %232 = muli %202#0, %202#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %235 = shrsi %206#1, %234 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %239 = buffer %236#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %240 = cmpi sgt, %239, %238 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %241 = select %223#3[%231, %214] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %242 = select %223#2[%232, %216] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %243 = buffer %223#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %244 = select %243[%236#0, %219] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %245 = andi %223#0, %240 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %246:4 = fork [4] %245 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %246#3, %242 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %247 = buffer %246#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %247, %244 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %246#1, %241 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %248 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_12, %falseResult_13 = cond_br %246#0, %248 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %249 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %249, %0#1 : <i32>, <>
  }
}

