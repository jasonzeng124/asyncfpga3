module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-02 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %20#0 [%5#1, %falseResult_69] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = mux %20#1 [%7, %falseResult_73] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %16 = mux %20#2 [%5#0, %falseResult_75] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %23 = addi %15#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = shrsi %23, %22 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = cmpi eq, %26, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %29 = buffer %25#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %28#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %30 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %28#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %28#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %31 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %32 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %32, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %33 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %28#0, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %34:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %40 = muli %35#2, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %41 = buffer %34#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %42 = cmpi slt, %40, %41 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %44 = buffer %35#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %45 = addi %44, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %47 = addi %46, %37 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %48 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %49 = select %43#1[%45, %48] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %52 = select %43#0[%falseResult_11, %47] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %55 = cmpi sgt, %51#1, %54#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %56#3, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %57 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_16, %falseResult_17 = cond_br %56#2, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %58 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %56#1, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %56#0, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %59:2 = fork [2] %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %60 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %62 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %66 = addi %61#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %67 = shrsi %66, %65 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %69 = muli %68#1, %68#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %70 = buffer %59#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %71 = cmpi eq, %69, %70 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %72:5 = fork [5] %71 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %73 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %72#4, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %74 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_24, %falseResult_25 = cond_br %72#3, %74 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %75 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %72#2, %75 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %76 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %72#1, %76 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %77 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %78 = buffer %72#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %78, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %79 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %81:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %82 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %83 = constant %82 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %85 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %86 = muli %81#2, %81#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %87 = cmpi slt, %86, %80#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %89 = buffer %81#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %90 = addi %89, %85 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %91 = buffer %81#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %92 = addi %91, %83 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %93 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %94 = select %88#1[%90, %93] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %96 = select %88#0[%falseResult_31, %92] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %99 = buffer %95#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %100 = cmpi sgt, %99, %98#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %101#3, %98#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %102 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <>
    %103 = buffer %101#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %103, %102 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %104 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %101#1, %104 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %105 = buffer %95#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %101#0, %105 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %106 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %108 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %110 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %114 = addi %109#1, %111#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %115 = shrsi %114, %113 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %117 = muli %116#1, %116#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %118 = cmpi eq, %117, %107#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %119:5 = fork [5] %118 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %120 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %119#4, %120 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %121 = buffer %119#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %121, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %119#2, %107#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %122 = buffer %109#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %119#1, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %123 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %124 = buffer %119#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %124, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %125:2 = fork [2] %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %126 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %127:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %128 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %129 = constant %128 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %130 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %131 = constant %130 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %132 = muli %127#2, %127#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %133 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %134 = cmpi slt, %132, %133 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %136 = buffer %127#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %137 = addi %136, %131 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %138 = buffer %127#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %139 = addi %138, %129 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %140 = buffer %135#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i1>
    %141 = select %140[%137, %126] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %144 = select %135#0[%falseResult_49, %139] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %147 = cmpi sgt, %143#1, %146#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %148:4 = fork [4] %147 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %148#3, %146#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %149 = buffer %148#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %149, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %150 = buffer %125#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %148#1, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %148#0, %143#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %151 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer55"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %153:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %154 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %156 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %157 = constant %156 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %158 = buffer %153#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <i32>
    %159 = addi %158, %155#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %160 = shrsi %159, %157 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %162 = muli %161#1, %161#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %163 = cmpi eq, %162, %152#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %164:5 = fork [5] %163 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %165 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <i32>
    %166 = buffer %164#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %166, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %164#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %164#2, %152#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %167 = buffer %153#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %164#1, %167 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %168 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i32>
    %169 = buffer %164#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_66, %falseResult_67 = cond_br %169, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %170 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer64"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %172:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %173 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer63"} : <>
    %174 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %175 = constant %174 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %176 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %177 = constant %176 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %178 = muli %172#2, %172#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %179 = cmpi slt, %178, %171#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %181 = buffer %172#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i32>
    %182 = addi %181, %177 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %183 = buffer %172#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer67"} : <i32>
    %184 = addi %183, %175 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %185 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer66"} : <i32>
    %186 = select %180#1[%182, %185] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %187:2 = fork [2] %186 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %188 = select %180#0[%falseResult_67, %184] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i32>
    %190:2 = fork [2] %189 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %191 = buffer %187#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <i32>
    %192 = cmpi sgt, %191, %190#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %193:4 = fork [4] %192 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %193#3, %190#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %193#2, %173 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %194 = buffer %187#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %193#1, %194 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %195 = buffer %171#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %193#0, %195 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %196 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %196, %0#1 : <i32>, <>
  }
}

