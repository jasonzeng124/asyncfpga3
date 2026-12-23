module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %9 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %10 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %11 = mux %22#0 [%falseResult_3, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %14 = mux %22#1 [%6, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15:8 = fork [8] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %18 = mux %22#2 [%9, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19:9 = fork [9] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %20 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %result, %index = control_merge [%falseResult_1, %21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %39 = subi %11, %19#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %43 = addi %19#7, %42 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %45 = addi %15#7, %24 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %46 = cmpi slt, %40#3, %44#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %48 = subi %40#2, %44#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %49:3 = fork [3] %48 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %52 = addi %19#6, %51 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %56 = addi %15#6, %55 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %57 = cmpi slt, %49#2, %53#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %58 = select %47#3[%40#1, %49#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %59 = select %47#2[%44#1, %53#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %60 = select %47#1[%45, %56] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %61 = cmpi sge, %40#0, %44#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %62 = andi %61, %57 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %63 = ori %47#0, %62 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %64:5 = fork [5] %63 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %65 = subi %49#0, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %69 = addi %19#5, %68 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %71 = addi %15#5, %26 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %72 = cmpi slt, %66#2, %70#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %73 = select %64#4[%58, %66#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %74 = select %64#3[%59, %70#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %75 = select %64#2[%60, %71] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %78 = xori %64#1, %77 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %79 = andi %78, %72 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %80 = ori %64#0, %79 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i1>
    %82:5 = fork [5] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %83 = subi %66#0, %70#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %88 = addi %19#4, %87 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %92 = addi %15#4, %91 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %93 = cmpi slt, %85#2, %89#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %94 = select %82#4[%73, %85#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %95 = select %82#3[%74, %89#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %96 = select %82#2[%75, %92] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %99 = xori %82#1, %98 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %100 = andi %99, %93 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %101 = ori %82#0, %100 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %102:5 = fork [5] %101 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %103 = subi %85#0, %89#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %105 = addi %19#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %107 = addi %15#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %108 = cmpi slt, %104#2, %106#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %109 = select %102#4[%94, %104#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %110 = select %102#3[%95, %106#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %111 = select %102#2[%96, %107] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %114 = xori %102#1, %113 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %115 = andi %114, %108 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %116 = ori %102#0, %115 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %117:5 = fork [5] %116 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %118 = subi %104#0, %106#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %120 = addi %19#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %124 = addi %15#2, %123 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %125 = cmpi slt, %119#2, %121#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %126 = select %117#4[%109, %119#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %127 = select %117#3[%110, %121#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %128 = select %117#2[%111, %124] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %131 = xori %117#1, %130 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %132 = andi %131, %125 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %133 = ori %117#0, %132 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %135:5 = fork [5] %134 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %136 = subi %119#0, %121#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %138 = addi %19#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %140 = addi %15#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %141 = cmpi slt, %137#2, %139#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %142 = select %135#4[%126, %137#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %143 = select %135#3[%127, %139#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %144 = select %135#2[%128, %140] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %147 = xori %135#1, %146 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %148 = andi %147, %141 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %149 = ori %135#0, %148 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %151:5 = fork [5] %150 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %152 = subi %137#0, %139#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %154 = addi %19#0, %38 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %158 = addi %15#0, %157 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %159 = buffer %153#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %160 = cmpi slt, %159, %155#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %161 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %162 = select %151#4[%161, %153#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %163 = select %151#3[%143, %155#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %164 = select %151#2[%144, %158] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %167 = xori %151#1, %166 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %168 = andi %167, %160 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %169 = ori %151#0, %168 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %170:4 = fork [4] %169 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %170#3, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %170#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %170#1, %162 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %170#0, %163 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %171 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %171, %0#2 : <i32>, <>
  }
}

