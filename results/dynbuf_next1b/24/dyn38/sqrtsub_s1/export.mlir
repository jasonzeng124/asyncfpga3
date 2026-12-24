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
    %10 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %12 = mux %23#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = mux %23#1 [%6, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:8 = fork [8] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %19 = mux %23#2 [%9, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %20:9 = fork [9] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %21 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %result, %index = control_merge [%falseResult_1, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %40 = subi %12, %20#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %44 = addi %20#7, %43 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %46 = addi %16#7, %25 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %47 = cmpi slt, %41#3, %45#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %49 = subi %41#2, %45#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %53 = addi %20#6, %52 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %57 = addi %16#6, %56 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %58 = cmpi slt, %50#2, %54#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %59 = select %48#3[%41#1, %50#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %60 = select %48#2[%45#1, %54#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %61 = select %48#1[%46, %57] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %62 = cmpi sge, %41#0, %45#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %63 = andi %62, %58 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %64 = ori %48#0, %63 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %65:5 = fork [5] %64 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %66 = subi %50#0, %54#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %70 = addi %20#5, %69 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %72 = addi %16#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %73 = cmpi slt, %67#2, %71#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %74 = select %65#4[%59, %67#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %75 = select %65#3[%60, %71#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %76 = select %65#2[%61, %72] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %79 = xori %65#1, %78 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %80 = andi %79, %73 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %81 = ori %65#0, %80 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %82:5 = fork [5] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %83 = subi %67#0, %71#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %87 = addi %20#4, %86 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %91 = addi %16#4, %90 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %92 = cmpi slt, %84#2, %88#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %93 = select %82#4[%74, %84#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %94 = select %82#3[%75, %88#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %95 = select %82#2[%76, %91] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %98 = xori %82#1, %97 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %99 = andi %98, %92 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %100 = ori %82#0, %99 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %101:5 = fork [5] %100 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %102 = subi %84#0, %88#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %104 = addi %20#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %106 = addi %16#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %107 = cmpi slt, %103#2, %105#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %108 = select %101#4[%93, %103#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %109 = select %101#3[%94, %105#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %110 = select %101#2[%95, %106] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %113 = xori %101#1, %112 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %114 = andi %113, %107 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %115 = ori %101#0, %114 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %116:5 = fork [5] %115 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %117 = subi %103#0, %105#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %119 = addi %20#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %120:3 = fork [3] %119 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %123 = addi %16#2, %122 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %124 = cmpi slt, %118#2, %120#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %125 = select %116#4[%108, %118#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %126 = select %116#3[%109, %120#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %127 = select %116#2[%110, %123] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %130 = xori %116#1, %129 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %131 = andi %130, %124 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %132 = ori %116#0, %131 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %133:5 = fork [5] %132 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %134 = subi %118#0, %120#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %136 = addi %20#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %138 = addi %16#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %139 = cmpi slt, %135#2, %137#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %140 = select %133#4[%125, %135#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %141 = select %133#3[%126, %137#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %142 = select %133#2[%127, %138] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %145 = xori %133#1, %144 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %146 = andi %145, %139 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %147 = ori %133#0, %146 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i1>
    %149:5 = fork [5] %148 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %150 = subi %135#0, %137#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %152 = addi %20#0, %39 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %156 = addi %16#0, %155 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %157 = cmpi slt, %151#1, %153#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %158 = select %149#4[%140, %151#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %159 = select %149#3[%141, %153#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %160 = select %149#2[%142, %156] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %163 = xori %149#1, %162 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %164 = andi %163, %157 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %165 = ori %149#0, %164 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %166:4 = fork [4] %165 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %166#3, %160 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %166#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %166#1, %158 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %166#0, %159 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %167 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %167, %0#2 : <i32>, <>
  }
}

