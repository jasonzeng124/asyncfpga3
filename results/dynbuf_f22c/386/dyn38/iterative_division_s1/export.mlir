module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %30 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %31 = mux %46#0 [%falseResult_15, %30] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %34 = mux %46#1 [%28, %33] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %35:8 = fork [8] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %38 = mux %46#2 [%falseResult_9, %37] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %46#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %41 = mux %46#4 [%falseResult_17, %40] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %43:18 = fork [18] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %44 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %result, %index = control_merge [%falseResult_13, %45]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %46:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %61 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %62 = constant %61 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %63 = subi %31, %43#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %65:4 = fork [4] %64 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %66 = addi %35#7, %48 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %67 = cmpi slt, %65#3, %43#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %68:3 = fork [3] %67 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %69 = subi %65#2, %43#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %71 = addi %35#6, %50 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %72 = cmpi slt, %70#2, %43#14 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %73 = select %68#2[%65#1, %70#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %74 = select %68#1[%66, %71] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %75 = cmpi sge, %65#0, %43#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %76 = andi %75, %72 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %77 = ori %68#0, %76 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %78:4 = fork [4] %77 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %79 = subi %70#0, %43#12 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %81 = addi %35#5, %52 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %82 = cmpi slt, %80#2, %43#11 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %83 = select %78#3[%73, %80#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %84 = select %78#2[%74, %81] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %87 = xori %78#1, %86 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %88 = andi %87, %82 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %89 = ori %78#0, %88 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %91 = subi %80#0, %43#10 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %93 = addi %35#4, %54 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %94 = cmpi slt, %92#2, %43#9 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %95 = select %90#3[%83, %92#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %96 = select %90#2[%84, %93] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %99 = xori %90#1, %98 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %100 = andi %99, %94 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %101 = ori %90#0, %100 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %103 = subi %92#0, %43#8 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %105 = addi %35#3, %56 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %106 = cmpi slt, %104#2, %43#7 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %107 = select %102#3[%95, %104#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %108 = select %102#2[%96, %105] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %109 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %110 = constant %109 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %111 = xori %102#1, %110 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %112 = andi %111, %106 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %113 = ori %102#0, %112 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i1>
    %115:4 = fork [4] %114 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %116 = subi %104#0, %43#6 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %119 = addi %35#2, %58 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %120 = cmpi slt, %118#2, %43#5 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %121 = select %115#3[%107, %118#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %122 = select %115#2[%108, %119] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %123 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %124 = constant %123 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %125 = xori %115#1, %124 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %126 = andi %125, %120 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %127 = ori %115#0, %126 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %128:4 = fork [4] %127 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %129 = subi %118#0, %43#4 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %131 = addi %35#1, %60 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %132 = cmpi slt, %130#2, %43#3 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %133 = select %128#3[%121, %130#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %134 = select %128#2[%122, %131] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %135 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %136 = constant %135 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %137 = xori %128#1, %136 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %138 = andi %137, %132 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %139 = ori %128#0, %138 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %141:4 = fork [4] %140 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %142 = subi %130#0, %43#2 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %144 = addi %35#0, %62 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %145 = cmpi slt, %143#1, %43#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %146 = select %141#3[%133, %143#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %147 = select %141#2[%134, %144] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %148 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %149 = constant %148 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %150 = xori %141#1, %149 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %151 = andi %150, %145 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %152 = ori %141#0, %151 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %153:6 = fork [6] %152 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %153#5, %147 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %153#4, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %154 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %156 = buffer %153#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %156, %155 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %153#2, %result {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %153#1, %146 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %153#0, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %157 = mux %161#0 [%29, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %158:2 = fork [2] %157 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %159 = mux %161#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = mux %161#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %161:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %162 = xori %159, %160 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %163 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %164 = constant %163 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %165 = cmpi slt, %162, %164 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %166 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %167 = constant %166 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %168 = subi %167, %158#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %169 = select %165[%168, %158#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %170 = mux %index_33 [%7, %169] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %170, %0#1 : <i32>, <>
  }
}

