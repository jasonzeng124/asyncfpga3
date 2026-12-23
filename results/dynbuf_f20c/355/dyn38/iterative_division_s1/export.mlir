module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %9:4 = fork [4] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %18 = cmpi sgt, %9#3, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = subi %15#1, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %20 = select %18[%9#1, %19] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %25 = cmpi sgt, %11#3, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %26 = subi %15#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %27 = select %25[%11#1, %26] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %30 = cmpi slt, %22#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %31:6 = fork [6] %30 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %32 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %31#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %33 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %34 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %31#5, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %31#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %31#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %31#1, %29#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %35 = mux %46#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %46#1 [%33, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %39:8 = fork [8] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = mux %46#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %46#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %46#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %45:18 = fork [18] %44 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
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
    %63 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %65 = subi %64, %45#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %68 = addi %39#7, %48 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %69 = buffer %45#16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %70 = cmpi slt, %67#3, %69 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %72:3 = fork [3] %71 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %73 = buffer %45#15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %74 = subi %67#2, %73 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %76 = addi %39#6, %50 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %77 = buffer %45#14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %78 = buffer %75#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %79 = cmpi slt, %78, %77 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %80 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %81 = select %72#2[%67#1, %80] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %82 = buffer %72#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %83 = select %82[%68, %76] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %84 = buffer %45#13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %85 = cmpi sge, %67#0, %84 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %87 = andi %86, %79 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %88 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %89 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %90 = ori %88, %89 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %92 = buffer %45#12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %93 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %94 = subi %93, %92 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %97 = addi %39#5, %52 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %98 = buffer %45#11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %99 = cmpi slt, %96#2, %98 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %100 = select %91#3[%81, %96#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %101 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %102 = buffer %91#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %103 = select %102[%101, %97] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %104 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %105 = constant %104 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %106 = xori %91#1, %105 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %107 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %108 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %109 = andi %108, %107 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %110 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %111 = ori %110, %109 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %113 = buffer %45#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %114 = subi %96#0, %113 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %117 = addi %39#4, %54 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %118 = buffer %45#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %119 = cmpi slt, %116#2, %118 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %120 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %121 = buffer %112#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %122 = buffer %116#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %123 = select %121[%120, %122] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %124 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %125 = buffer %112#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %126 = select %125[%124, %117] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %127 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %128 = constant %127 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %129 = buffer %112#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %130 = xori %129, %128 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %131 = andi %130, %119 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %132 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %134 = ori %132, %133 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %135:4 = fork [4] %134 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %136 = buffer %45#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %137 = subi %116#0, %136 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %140 = addi %39#3, %56 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %141 = buffer %45#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %142 = cmpi slt, %139#2, %141 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %143 = select %135#3[%123, %139#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %144 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %145 = buffer %135#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %146 = select %145[%144, %140] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %147 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %148 = constant %147 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %149 = xori %135#1, %148 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %150 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i1>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %152 = andi %151, %150 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %153 = buffer %135#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %154 = ori %153, %152 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %156:4 = fork [4] %155 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %157 = buffer %45#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %158 = subi %139#0, %157 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %161 = addi %39#2, %58 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %162 = buffer %45#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %163 = cmpi slt, %160#2, %162 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %164 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %165 = select %156#3[%164, %160#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %166 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %167 = buffer %156#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %168 = select %167[%166, %161] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %169 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %170 = constant %169 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %171 = xori %156#1, %170 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %172 = andi %171, %163 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %173 = buffer %156#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i1>
    %175 = ori %173, %174 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %176:4 = fork [4] %175 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %177 = buffer %45#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %178 = subi %160#0, %177 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i32>
    %180:3 = fork [3] %179 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %181 = addi %39#1, %60 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %182 = buffer %45#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %183 = cmpi slt, %180#2, %182 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %184 = select %176#3[%165, %180#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %185 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %186 = select %176#2[%185, %181] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %187 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %188 = constant %187 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %189 = xori %176#1, %188 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %190 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %191 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %192 = andi %191, %190 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %193 = buffer %176#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i1>
    %194 = ori %193, %192 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %195:4 = fork [4] %194 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %196 = buffer %45#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %197 = subi %180#0, %196 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %200 = addi %39#0, %62 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %201 = buffer %45#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %202 = cmpi slt, %199#1, %201 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %203 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %204 = buffer %195#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %205 = buffer %199#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i32>
    %206 = select %204[%203, %205] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %207 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %208 = buffer %195#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %209 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i32>
    %210 = select %208[%207, %209] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %211 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %212 = constant %211 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %213 = buffer %195#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i1>
    %214 = xori %213, %212 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %215 = andi %214, %202 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %216 = buffer %195#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i1>
    %217 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i1>
    %218 = ori %216, %217 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %219:6 = fork [6] %218 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %219#5, %210 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %220 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %219#4, %221 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %222 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %219#3, %223 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %224 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <>
    %trueResult_24, %falseResult_25 = cond_br %219#2, %224 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %219#1, %206 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %225 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %219#0, %225 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %226 = mux %231#0 [%34, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %229 = mux %231#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = mux %231#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %231:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %232 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %233 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %234 = xori %232, %233 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %235 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %236 = constant %235 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %237 = cmpi slt, %234, %236 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %238 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %239 = constant %238 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %240 = subi %239, %228#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %241 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i1>
    %242 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %243 = select %241[%242, %228#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %244 = mux %index_33 [%7, %243] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %244, %0#1 : <i32>, <>
  }
}

