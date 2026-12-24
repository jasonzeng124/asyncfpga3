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
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %103 = select %102[%78#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %104:3 = fork [3] %103 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %105 = muli %80#0, %80#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %106:4 = fork [4] %105 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %109 = shrsi %84#1, %108 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %111 = trunci %110#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %114 = cmpi sgt, %110#3, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %115 = select %93#3[%104#2, %89] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %116 = select %93#2[%106#3, %90] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %117 = select %93#1[%110#2, %91] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %118 = andi %93#0, %114 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %119:4 = fork [4] %118 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %122 = andi %111, %121 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %125 = cmpi eq, %122, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %126 = muli %104#1, %106#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %129 = select %128[%104#0, %126] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %130:3 = fork [3] %129 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %131 = muli %106#0, %106#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %132:4 = fork [4] %131 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %135 = shrsi %110#1, %134 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %137 = trunci %136#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %140 = cmpi sgt, %136#3, %139 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %141 = select %119#3[%130#2, %115] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %142 = select %119#2[%132#3, %116] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %143 = select %119#1[%136#2, %117] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %144 = andi %119#0, %140 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %145:4 = fork [4] %144 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %148 = andi %137, %147 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %151 = cmpi eq, %148, %150 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %152 = muli %130#1, %132#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %154 = buffer %153, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %155 = select %154[%130#0, %152] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %156:3 = fork [3] %155 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %157 = muli %132#0, %132#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %158:4 = fork [4] %157 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %161 = shrsi %136#1, %160 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %162:4 = fork [4] %161 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %166 = cmpi sgt, %162#3, %165 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %167 = select %145#3[%156#2, %141] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %168 = select %145#2[%158#3, %142] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %169 = select %145#1[%162#2, %143] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %170 = andi %145#0, %166 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %171:4 = fork [4] %170 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %174 = andi %163, %173 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %177 = cmpi eq, %174, %176 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %178 = muli %156#1, %158#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %179 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %180 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %181 = select %180[%156#0, %178] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %182:3 = fork [3] %181 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %183 = muli %158#0, %158#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %184:4 = fork [4] %183 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %187 = shrsi %162#1, %186 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %188:4 = fork [4] %187 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %189 = buffer %188#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %190 = buffer %189, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %191 = trunci %190 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %192 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %195 = cmpi sgt, %188#3, %194 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %196 = select %171#3[%182#2, %167] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %197 = select %171#2[%184#3, %168] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %198 = select %171#1[%188#2, %169] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %199 = andi %171#0, %195 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %200:4 = fork [4] %199 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %201 = andi %191, %192 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %202 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %203 = cmpi eq, %201, %202 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %204 = muli %182#1, %184#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %205 = select %203[%182#0, %204] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %206 = muli %184#0, %184#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %209 = shrsi %188#1, %208 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %210:2 = fork [2] %209 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %213 = cmpi sgt, %210#1, %212 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %214 = select %200#3[%205, %196] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %215 = select %200#2[%206, %197] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %216 = select %200#1[%210#0, %198] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %217 = andi %200#0, %213 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %218:4 = fork [4] %217 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %218#3, %215 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %218#2, %216 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %218#1, %214 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %219 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %218#0, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %220 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %220, %0#1 : <i32>, <>
  }
}

