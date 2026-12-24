module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %8:4 = fork [4] %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9:4 = fork [4] %falseResult_5 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %11 = constant %10#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %15 = cmpi sgt, %8#3, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %16 = subi %12#1, %8#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %17 = select %15[%8#1, %16] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %21 = cmpi sgt, %9#3, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %22 = subi %12#0, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %23 = select %21[%9#1, %22] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %25 = cmpi slt, %18#1, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %27 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %28 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#5, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#4, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %26#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %26#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %30 = mux %41#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %41#1 [%28, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %34:8 = fork [8] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = mux %41#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %41#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %41#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %40:18 = fork [18] %39 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %41:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %58 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %60 = subi %59, %40#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %62 = addi %34#7, %43 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %63 = cmpi slt, %61#3, %40#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %65 = subi %61#2, %40#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %67 = addi %34#6, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %68 = cmpi slt, %66#2, %40#14 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %69 = select %64#2[%61#1, %66#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %70 = select %64#1[%62, %67] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %71 = cmpi sge, %61#0, %40#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %72 = andi %71, %68 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %73 = ori %64#0, %72 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %75 = subi %66#0, %40#12 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %76:3 = fork [3] %75 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %77 = addi %34#5, %47 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %78 = cmpi slt, %76#2, %40#11 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %79 = select %74#3[%69, %76#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %80 = select %74#2[%70, %77] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %83 = xori %74#1, %82 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %84 = andi %83, %78 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %85 = ori %74#0, %84 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %86:4 = fork [4] %85 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %87 = subi %76#0, %40#10 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %89 = addi %34#4, %49 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %90 = cmpi slt, %88#2, %40#9 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %91 = select %86#3[%79, %88#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %92 = select %86#2[%80, %89] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %93 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %94 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %95 = xori %86#1, %94 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %96 = andi %95, %90 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %97 = ori %86#0, %96 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %98:4 = fork [4] %97 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %99 = subi %88#0, %40#8 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %101 = addi %34#3, %51 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %102 = cmpi slt, %100#2, %40#7 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %103 = select %98#3[%91, %100#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %104 = select %98#2[%92, %101] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %107 = xori %98#1, %106 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %108 = andi %107, %102 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %109 = ori %98#0, %108 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %111 = subi %100#0, %40#6 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %113 = addi %34#2, %53 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %114 = cmpi slt, %112#2, %40#5 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %115 = select %110#3[%103, %112#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %116 = select %110#2[%104, %113] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %117 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %118 = constant %117 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %119 = xori %110#1, %118 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %120 = andi %119, %114 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %121 = ori %110#0, %120 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %123 = subi %112#0, %40#4 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %125 = addi %34#1, %55 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %126 = cmpi slt, %124#2, %40#3 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %127 = select %122#3[%115, %124#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %128 = select %122#2[%116, %125] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %129 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %130 = constant %129 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %131 = xori %122#1, %130 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %132 = andi %131, %126 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %133 = ori %122#0, %132 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %134:4 = fork [4] %133 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %135 = subi %124#0, %40#2 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %137 = addi %34#0, %57 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %138 = cmpi slt, %136#1, %40#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %139 = select %134#3[%127, %136#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %140 = select %134#2[%128, %137] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %141 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %142 = constant %141 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %143 = xori %134#1, %142 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %144 = andi %143, %138 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %145 = ori %134#0, %144 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %146:6 = fork [6] %145 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %146#5, %140 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %147 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %146#4, %148 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %149 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %146#3, %150 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %151 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_24, %falseResult_25 = cond_br %146#2, %151 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %146#1, %139 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %146#0, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %152 = mux %156#0 [%29, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %153:2 = fork [2] %152 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %154 = mux %156#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %156#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %156:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %157 = xori %154, %155 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %159 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %160 = cmpi slt, %157, %159 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %161 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %162 = constant %161 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %163 = subi %162, %153#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %164 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i1>
    %165 = select %164[%163, %153#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %167 = mux %index_33 [%7, %166] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %167, %0#1 : <i32>, <>
  }
}

