module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i1>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %28 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %29 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %27#5, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#4, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %27#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %27#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %31 = mux %41#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %41#1 [%29, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %34:8 = fork [8] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = mux %41#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %41#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %41#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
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
    %58 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %60 = subi %59, %40#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %62 = addi %34#7, %43 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %63 = buffer %61#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %64 = cmpi slt, %63, %40#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %66 = subi %61#2, %40#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %68 = addi %34#6, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %69 = cmpi slt, %67#2, %40#14 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %70 = select %65#2[%61#1, %67#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %71 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %72 = select %65#1[%62, %71] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %73 = cmpi sge, %61#0, %40#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %74 = andi %73, %69 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %75 = ori %65#0, %74 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %78 = subi %67#0, %40#12 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %81 = addi %34#5, %47 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %82 = buffer %40#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %83 = cmpi slt, %80#2, %82 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %84 = select %77#3[%70, %80#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %85 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %86 = select %77#2[%72, %85] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %88 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %89 = xori %77#1, %88 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %90 = andi %89, %83 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %91 = ori %77#0, %90 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %93 = buffer %40#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %94 = subi %80#0, %93 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %96 = buffer %34#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %97 = addi %96, %49 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %98 = buffer %40#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %99 = cmpi slt, %95#2, %98 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %100 = select %92#3[%84, %95#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %101 = select %92#2[%86, %97] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %104 = xori %92#1, %103 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %105 = andi %104, %99 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %106 = ori %92#0, %105 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %107:4 = fork [4] %106 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %108 = buffer %40#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %109 = subi %95#0, %108 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %112 = buffer %34#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %113 = addi %112, %51 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %114 = buffer %40#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %115 = cmpi slt, %111#2, %114 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %116 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %117 = buffer %107#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %118 = select %117[%116, %111#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %119 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %120 = buffer %107#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %121 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %122 = select %120[%119, %121] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %123 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %124 = constant %123 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %125 = buffer %107#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %126 = xori %125, %124 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %127 = andi %126, %115 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %128 = buffer %107#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %129 = ori %128, %127 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %131 = buffer %40#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %132 = subi %111#0, %131 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %133:3 = fork [3] %132 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %134 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %135 = addi %134, %53 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %136 = buffer %40#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %137 = cmpi slt, %133#2, %136 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %138 = select %130#3[%118, %133#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %139 = select %130#2[%122, %135] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %140 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %141 = constant %140 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %142 = xori %130#1, %141 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %143 = andi %142, %137 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %144 = ori %130#0, %143 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %147 = buffer %40#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %148 = subi %133#0, %147 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %150 = buffer %34#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %151 = addi %150, %55 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %152 = buffer %40#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %153 = buffer %149#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %154 = cmpi slt, %153, %152 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %155 = buffer %149#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %156 = select %146#3[%138, %155] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %157 = select %146#2[%139, %151] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %158 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %159 = constant %158 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %160 = xori %146#1, %159 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %161 = andi %160, %154 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %162 = ori %146#0, %161 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %163:4 = fork [4] %162 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %164 = buffer %40#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %165 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %166 = subi %165, %164 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %168 = addi %34#0, %57 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %169 = buffer %40#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %170 = cmpi slt, %167#1, %169 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %171 = select %163#3[%156, %167#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %172 = buffer %168, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %173 = select %163#2[%157, %172] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %174 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %175 = constant %174 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %176 = xori %163#1, %175 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %177 = andi %176, %170 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %178 = ori %163#0, %177 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %180:6 = fork [6] %179 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %181 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %180#5, %181 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %182 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %180#4, %183 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %184 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %180#3, %185 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %186 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <>
    %trueResult_24, %falseResult_25 = cond_br %180#2, %186 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %187 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %180#1, %187 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %188 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %180#0, %188 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %189 = mux %193#0 [%30, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %190:2 = fork [2] %189 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %191 = mux %193#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = mux %193#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %193:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %194 = xori %191, %192 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %195 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %196 = constant %195 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %197 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %198 = cmpi slt, %197, %196 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %199 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %200 = constant %199 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %201 = subi %200, %190#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %202 = select %198[%201, %190#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %203 = mux %index_33 [%7, %202] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %203, %0#1 : <i32>, <>
  }
}

