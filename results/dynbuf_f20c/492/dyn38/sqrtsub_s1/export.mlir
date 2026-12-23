module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = mux %19#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %19#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %19#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18:9 = fork [9] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %36 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %38 = subi %37, %18#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %42 = addi %18#7, %41 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %44 = addi %14#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %45 = cmpi slt, %39#3, %43#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %47 = subi %39#2, %43#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %51 = addi %18#6, %50 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %55 = addi %14#6, %54 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %56 = cmpi slt, %48#2, %52#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %57 = select %46#3[%39#1, %48#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %58 = select %46#2[%43#1, %52#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %59 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %60 = select %59[%44, %55] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %61 = cmpi sge, %39#0, %43#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %62 = andi %61, %56 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %63 = ori %46#0, %62 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %64:5 = fork [5] %63 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %65 = subi %48#0, %52#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %69 = addi %18#5, %68 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %71 = addi %14#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %72 = cmpi slt, %66#2, %70#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %73 = select %64#4[%57, %66#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %74 = select %64#3[%58, %70#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %75 = buffer %64#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %76 = select %75[%60, %71] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %79 = xori %64#1, %78 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %80 = andi %79, %72 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %81 = ori %64#0, %80 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %82:5 = fork [5] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %83 = subi %66#0, %70#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %87 = addi %18#4, %86 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %91 = addi %14#4, %90 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %92 = cmpi slt, %84#2, %88#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %93 = select %82#4[%73, %84#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %94 = select %82#3[%74, %88#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %95 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %96 = select %95[%76, %91] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %99 = xori %82#1, %98 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %100 = andi %99, %92 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %101 = ori %82#0, %100 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %103:5 = fork [5] %102 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %104 = subi %84#0, %88#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %107 = addi %18#3, %25 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %110 = addi %14#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %111 = cmpi slt, %106#2, %109#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %112 = select %103#4[%93, %106#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %113 = select %103#3[%94, %109#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %114 = select %103#2[%96, %110] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %117 = xori %103#1, %116 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %118 = andi %117, %111 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %119 = ori %103#0, %118 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %120:5 = fork [5] %119 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %121 = subi %106#0, %109#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %123 = addi %18#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %124 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %128 = addi %14#2, %127 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %129 = cmpi slt, %122#2, %125#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %130 = select %120#4[%112, %122#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %131 = select %120#3[%113, %125#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %132 = select %120#2[%114, %128] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %135 = xori %120#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %136 = andi %135, %129 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %137 = ori %120#0, %136 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %138:5 = fork [5] %137 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %139 = subi %122#0, %125#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %141 = addi %18#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %142 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %143:3 = fork [3] %142 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %144 = addi %14#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %145 = cmpi slt, %140#2, %143#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %146 = select %138#4[%130, %140#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %147 = select %138#3[%131, %143#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %148 = select %138#2[%132, %144] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %151 = xori %138#1, %150 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %152 = andi %151, %145 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %153 = ori %138#0, %152 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %154:5 = fork [5] %153 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %155 = subi %140#0, %143#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %157 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %158 = buffer %157, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %162 = addi %14#0, %161 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %163 = cmpi slt, %156#1, %159#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %164 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %165 = select %154#4[%164, %156#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %166 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %167 = select %154#3[%166, %159#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %168 = select %154#2[%148, %162] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %171 = xori %154#1, %170 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %172 = andi %171, %163 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %173 = ori %154#0, %172 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %174:4 = fork [4] %173 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %174#3, %168 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %175 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %174#2, %175 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %174#1, %165 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %174#0, %167 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %176 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <>
    %result_14, %index_15 = control_merge [%trueResult_0, %177]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %176, %0#2 : <i32>, <>
  }
}

