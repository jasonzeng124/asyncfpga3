module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %31 = select %28[%30, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %33 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %37 = shrsi %15#1, %36 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %39 = trunci %38#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %42 = cmpi sgt, %38#3, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %46 = andi %39, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %49 = cmpi eq, %46, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %50 = muli %32#2, %34#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %51 = buffer %49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %52 = select %51[%32#1, %50] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %54 = muli %34#1, %34#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %58 = shrsi %38#2, %57 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %63 = cmpi sgt, %59#3, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %64 = select %43#3[%53#2, %32#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %65 = select %43#2[%55#3, %34#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %66 = select %43#1[%59#2, %38#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %67 = andi %43#0, %63 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %68:4 = fork [4] %67 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %71 = andi %60, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %74 = cmpi eq, %71, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %75 = muli %53#1, %55#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %76 = buffer %74, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %77 = select %76[%53#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %79 = muli %55#0, %55#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %80:4 = fork [4] %79 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %83 = shrsi %59#1, %82 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %85 = trunci %84#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %88 = cmpi sgt, %84#3, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %89 = select %68#3[%78#2, %64] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %90 = select %68#2[%80#3, %65] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %91 = select %68#1[%84#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %92 = andi %68#0, %88 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %96 = andi %85, %95 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %99 = cmpi eq, %96, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %100 = muli %78#1, %80#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %101 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %102 = select %101[%78#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %104 = muli %80#0, %80#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %105:4 = fork [4] %104 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %108 = shrsi %84#1, %107 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %109:4 = fork [4] %108 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %110 = trunci %109#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %113 = cmpi sgt, %109#3, %112 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %114 = select %93#3[%103#2, %89] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %115 = select %93#2[%105#3, %90] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %116 = select %93#1[%109#2, %91] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %117 = andi %93#0, %113 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %121 = andi %110, %120 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %124 = cmpi eq, %121, %123 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %125 = muli %103#1, %105#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %126 = buffer %124, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %127 = select %126[%103#0, %125] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %128:3 = fork [3] %127 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %129 = muli %105#0, %105#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %133 = shrsi %109#1, %132 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %135 = trunci %134#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %138 = cmpi sgt, %134#3, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %139 = select %118#3[%128#2, %114] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %140 = select %118#2[%130#3, %115] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %141 = select %118#1[%134#2, %116] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %142 = andi %118#0, %138 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %143:4 = fork [4] %142 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %146 = andi %135, %145 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %149 = cmpi eq, %146, %148 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %150 = muli %128#1, %130#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %151 = buffer %149, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %152 = select %151[%128#0, %150] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %153:3 = fork [3] %152 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %154 = muli %130#0, %130#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %158 = shrsi %134#1, %157 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %160 = trunci %159#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %163 = cmpi sgt, %159#3, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %164 = select %143#3[%153#2, %139] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %165 = select %143#2[%155#3, %140] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %166 = select %143#1[%159#2, %141] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %167 = andi %143#0, %163 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %168:4 = fork [4] %167 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %171 = andi %160, %170 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %174 = cmpi eq, %171, %173 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %175 = muli %153#1, %155#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %176 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %177 = select %176[%153#0, %175] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %178:3 = fork [3] %177 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %179 = muli %155#0, %155#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %180:4 = fork [4] %179 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %183 = shrsi %159#1, %182 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %184:4 = fork [4] %183 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %185 = trunci %184#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %186 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %189 = cmpi sgt, %184#3, %188 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %190 = select %168#3[%178#2, %164] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %191 = select %168#2[%180#3, %165] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %192 = select %168#1[%184#2, %166] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %193 = andi %168#0, %189 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %194:4 = fork [4] %193 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %195 = andi %185, %186 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %196 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %197 = cmpi eq, %195, %196 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %198 = muli %178#1, %180#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %199 = buffer %197, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %200 = select %199[%178#0, %198] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %201 = muli %180#0, %180#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %204 = shrsi %184#1, %203 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %208 = cmpi sgt, %205#1, %207 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %209 = select %194#3[%200, %190] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %210 = select %194#2[%201, %191] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %211 = select %194#1[%205#0, %192] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %212 = andi %194#0, %208 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %213:4 = fork [4] %212 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %213#3, %210 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %213#2, %211 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %213#1, %209 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %214 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %213#0, %214 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %215 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %215, %0#1 : <i32>, <>
  }
}

