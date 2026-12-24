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
    %76 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %77 = buffer %76, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %78 = select %77[%53#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %79:3 = fork [3] %78 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %80 = muli %55#0, %55#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %84 = shrsi %59#1, %83 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %86 = trunci %85#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %89 = cmpi sgt, %85#3, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %90 = select %68#3[%79#2, %64] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %91 = select %68#2[%81#3, %65] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %92 = select %68#1[%85#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %93 = andi %68#0, %89 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %97 = andi %86, %96 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %100 = cmpi eq, %97, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %101 = muli %79#1, %81#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %103 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %104 = select %103[%79#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %106 = muli %81#0, %81#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %110 = shrsi %85#1, %109 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %112 = trunci %111#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %115 = cmpi sgt, %111#3, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %116 = select %94#3[%105#2, %90] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %117 = select %94#2[%107#3, %91] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %118 = select %94#1[%111#2, %92] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %119 = andi %94#0, %115 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %123 = andi %112, %122 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %126 = cmpi eq, %123, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %127 = muli %105#1, %107#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %129 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %130 = select %129[%105#0, %127] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %131:3 = fork [3] %130 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %132 = muli %107#0, %107#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %133:4 = fork [4] %132 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %136 = shrsi %111#1, %135 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %137:4 = fork [4] %136 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %138 = trunci %137#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %141 = cmpi sgt, %137#3, %140 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %142 = select %120#3[%131#2, %116] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %143 = select %120#2[%133#3, %117] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %144 = select %120#1[%137#2, %118] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %145 = andi %120#0, %141 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %149 = andi %138, %148 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %152 = cmpi eq, %149, %151 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %153 = muli %131#1, %133#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %154 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %156 = select %155[%131#0, %153] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %157:3 = fork [3] %156 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %158 = muli %133#0, %133#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %162 = shrsi %137#1, %161 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %167 = cmpi sgt, %163#3, %166 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %168 = select %146#3[%157#2, %142] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %169 = select %146#2[%159#3, %143] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %170 = select %146#1[%163#2, %144] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %171 = andi %146#0, %167 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %172:4 = fork [4] %171 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %175 = andi %164, %174 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %178 = cmpi eq, %175, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %179 = muli %157#1, %159#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %180 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %181 = buffer %180, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %182 = select %181[%157#0, %179] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %183:3 = fork [3] %182 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %184 = muli %159#0, %159#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %185:4 = fork [4] %184 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %188 = shrsi %163#1, %187 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %189:4 = fork [4] %188 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %190 = trunci %189#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %191 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %194 = cmpi sgt, %189#3, %193 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %195 = select %172#3[%183#2, %168] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %196 = select %172#2[%185#3, %169] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %197 = select %172#1[%189#2, %170] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %198 = andi %172#0, %194 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %199:4 = fork [4] %198 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %200 = andi %190, %191 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %201 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %202 = cmpi eq, %200, %201 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %203 = muli %183#1, %185#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %204 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %205 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %206 = select %205[%183#0, %203] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %207 = muli %185#0, %185#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %210 = shrsi %189#1, %209 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %214 = cmpi sgt, %211#1, %213 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %215 = select %199#3[%206, %195] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %216 = select %199#2[%207, %196] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %217 = select %199#1[%211#0, %197] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %218 = andi %199#0, %214 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %219#3, %216 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %219#2, %217 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %219#1, %215 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %220 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %219#0, %220 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %221 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %221, %0#1 : <i32>, <>
  }
}

