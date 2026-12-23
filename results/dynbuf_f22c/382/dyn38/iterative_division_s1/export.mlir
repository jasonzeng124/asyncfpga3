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
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %29 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %30 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %28#5, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %28#4, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %28#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %28#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %28#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %32 = mux %42#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %42#1 [%30, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %35:8 = fork [8] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = mux %42#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %falseResult_23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %38 = mux %42#3 [%falseResult_11, %37] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %42#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %41:18 = fork [18] %40 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %42:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %59 = subi %32, %41#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %60:4 = fork [4] %59 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %61 = addi %35#7, %44 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %62 = cmpi slt, %60#3, %41#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %64 = subi %60#2, %41#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %66 = addi %35#6, %46 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %67 = cmpi slt, %65#2, %41#14 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %68 = select %63#2[%60#1, %65#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %69 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %70 = select %69[%61, %66] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %71 = cmpi sge, %60#0, %41#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %72 = andi %71, %67 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %73 = ori %63#0, %72 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %74:4 = fork [4] %73 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %75 = buffer %65#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %76 = subi %75, %41#12 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %77:3 = fork [3] %76 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %78 = addi %35#5, %48 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %79 = cmpi slt, %77#2, %41#11 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %80 = select %74#3[%68, %77#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %81 = buffer %74#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %82 = select %81[%70, %78] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %83 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %84 = constant %83 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %85 = buffer %74#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %86 = xori %85, %84 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %87 = andi %86, %79 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %88 = buffer %74#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %89 = ori %88, %87 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %92 = subi %77#0, %41#10 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %96 = addi %35#4, %50 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %97 = buffer %41#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %98 = cmpi slt, %95#2, %97 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %99 = select %91#3[%80, %95#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %100 = select %91#2[%82, %96] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %101 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %102 = constant %101 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %103 = xori %91#1, %102 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %105 = andi %104, %98 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %106 = buffer %91#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %107 = ori %106, %105 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %109 = buffer %41#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %110 = buffer %109, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %111 = subi %95#0, %110 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %113 = addi %35#3, %52 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %114 = buffer %41#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %115 = cmpi slt, %112#2, %114 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %116 = buffer %112#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %117 = select %108#3[%99, %116] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %118 = select %108#2[%100, %113] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %119 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %120 = constant %119 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %121 = xori %108#1, %120 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %122 = andi %121, %115 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %123 = buffer %108#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %125 = ori %124, %122 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %127:4 = fork [4] %126 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %128 = buffer %41#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %129 = buffer %112#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %130 = subi %129, %128 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %132 = buffer %35#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %133 = addi %132, %54 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %134 = buffer %41#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %135 = cmpi slt, %131#2, %134 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %136 = buffer %127#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %137 = select %136[%117, %131#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %138 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %139 = buffer %127#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %140 = select %139[%138, %133] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %141 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %142 = constant %141 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %143 = xori %127#1, %142 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %144 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %145 = buffer %143, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %146 = andi %145, %144 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %147 = buffer %127#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %148 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %149 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %150 = ori %148, %149 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %153 = buffer %41#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %154 = subi %131#0, %153 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %155:3 = fork [3] %154 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %156 = addi %35#1, %56 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %157 = buffer %41#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %158 = cmpi slt, %155#2, %157 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %159 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %160 = select %152#3[%159, %155#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %161 = buffer %152#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %162 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %163 = select %161[%140, %162] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %164 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %165 = constant %164 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %166 = xori %152#1, %165 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %167 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %168 = andi %166, %167 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %169 = ori %152#0, %168 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %171:4 = fork [4] %170 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %172 = buffer %41#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %173 = subi %155#0, %172 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %175 = buffer %35#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %176 = addi %175, %58 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %177 = buffer %41#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %178 = cmpi slt, %174#1, %177 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %179 = buffer %174#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %180 = select %171#3[%160, %179] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %181 = select %171#2[%163, %176] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %182 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %183 = constant %182 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %184 = xori %171#1, %183 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %185 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %186 = andi %184, %185 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %187 = buffer %171#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %188 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %189 = ori %187, %188 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %190 = buffer %189, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %192:6 = fork [6] %191 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %193 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %194 = buffer %192#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %194, %193 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %195 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %192#4, %196 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %197 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %192#3, %198 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %199 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_24, %falseResult_25 = cond_br %192#2, %200 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %201 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %192#1, %202 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %203 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %192#0, %204 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %205 = mux %209#0 [%31, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %206:2 = fork [2] %205 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %207 = mux %209#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %208 = mux %209#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %209:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %210 = xori %207, %208 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %211 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %212 = constant %211 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %213 = cmpi slt, %210, %212 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %214 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %215 = constant %214 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %216 = subi %215, %206#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %217 = select %213[%216, %206#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i32>
    %219 = mux %index_33 [%7, %218] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %219, %0#1 : <i32>, <>
  }
}

