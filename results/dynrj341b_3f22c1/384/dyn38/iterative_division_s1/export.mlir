module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer126"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer127"} : <i1>
    %7:4 = fork [4] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %9 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %10 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %23 = cmpi sgt, %12#3, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24 = subi %20#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %25 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i1>
    %26 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i32>
    %27 = select %25[%12#1, %26] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %33 = cmpi sgt, %15#3, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %34 = subi %20#0, %15#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %35 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i1>
    %36 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i32>
    %37 = select %35[%15#1, %36] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %41 = cmpi slt, %30#1, %40#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i1>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <i1>
    %44:6 = fork [6] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %45 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %44#0, %45 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %46 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %47 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %44#5, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %44#4, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %44#3, %18#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %44#2, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %44#1, %40#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %48 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer124"} : <i32>
    %49 = mux %63#0 [%falseResult_15, %48] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %63#1 [%46, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %53:8 = fork [8] %52 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %54 = mux %63#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i32>
    %56 = mux %63#3 [%falseResult_11, %55] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer125"} : <i32>
    %58 = mux %63#4 [%falseResult_17, %57] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %60:18 = fork [18] %59 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %61 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer123"} : <>
    %result, %index = control_merge [%falseResult_13, %62]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %63:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %65 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %66 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %67 = constant %66 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %74 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %75 = constant %74 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %76 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %77 = constant %76 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %80 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %81 = subi %80, %60#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %85 = addi %53#7, %65 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %86 = buffer %60#16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %87 = cmpi slt, %84#3, %86 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %90:3 = fork [3] %89 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %91 = buffer %60#15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %92 = subi %84#2, %91 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %96 = addi %53#6, %67 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %97 = buffer %60#14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %98 = cmpi slt, %95#2, %97 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %99 = buffer %95#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %100 = select %90#2[%84#1, %99] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %101 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %103 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %105 = select %90#1[%102, %104] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %106 = buffer %60#13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %107 = cmpi sge, %84#0, %106 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %108 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %109 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %110 = andi %109, %108 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %112 = ori %90#0, %111 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %114:4 = fork [4] %113 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %115 = buffer %60#12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %116 = subi %95#0, %115 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %118 = addi %53#5, %69 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %119 = buffer %60#11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %120 = buffer %117#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %122 = cmpi slt, %121, %119 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %123 = buffer %117#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %124 = select %114#3[%100, %123] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %125 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %126 = select %114#2[%105, %125] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %127 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %128 = constant %127 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %129 = xori %114#1, %128 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %130 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %132 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %134 = andi %133, %131 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %135 = buffer %114#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %136 = ori %135, %134 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %139:4 = fork [4] %138 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %140 = buffer %60#10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %141 = buffer %117#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %143 = subi %142, %140 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %145:3 = fork [3] %144 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %146 = addi %53#4, %71 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %147 = buffer %60#9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %148 = cmpi slt, %145#2, %147 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %149 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %151 = buffer %145#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i32>
    %152 = select %139#3[%150, %151] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %153 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %155 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %157 = select %139#2[%154, %156] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %158 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %159 = constant %158 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %160 = xori %139#1, %159 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %161 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i1>
    %163 = andi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %164 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %165 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %167 = ori %164, %166 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %168:4 = fork [4] %167 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %169 = buffer %60#8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %170 = subi %145#0, %169 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %173:3 = fork [3] %172 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %174 = addi %53#3, %73 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %175 = buffer %60#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %176 = cmpi slt, %173#2, %175 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %177 = select %168#3[%152, %173#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %178 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i32>
    %179 = select %168#2[%157, %178] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %180 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %181 = constant %180 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %182 = xori %168#1, %181 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %183 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %185 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %187 = andi %186, %184 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %188 = buffer %168#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %190 = ori %189, %187 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i1>
    %193:4 = fork [4] %192 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %194 = buffer %60#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %195 = buffer %173#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %196 = subi %195, %194 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i32>
    %198:3 = fork [3] %197 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %199 = addi %53#2, %75 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %200 = buffer %60#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %201 = cmpi slt, %198#2, %200 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %202 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %204 = select %193#3[%203, %198#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %205 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i32>
    %207 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %209 = select %193#2[%206, %208] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %210 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %211 = constant %210 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %212 = xori %193#1, %211 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %213 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i1>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i1>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i1>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i1>
    %217 = andi %216, %214 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %218 = buffer %193#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %219 = ori %218, %217 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i1>
    %222:4 = fork [4] %221 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %223 = buffer %60#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %224 = subi %198#0, %223 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %227:3 = fork [3] %226 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %228 = addi %53#1, %77 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %229 = buffer %60#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %230 = cmpi slt, %227#2, %229 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %231 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i32>
    %233 = buffer %227#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i32>
    %234 = select %222#3[%232, %233] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %235 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i32>
    %236 = select %222#2[%209, %235] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %237 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %238 = constant %237 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %239 = xori %222#1, %238 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %240 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i1>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i1>
    %242 = andi %239, %241 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %243 = buffer %222#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i1>
    %244 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i1>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i1>
    %246 = ori %243, %245 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %247:4 = fork [4] %246 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %248 = buffer %60#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %249 = subi %227#0, %248 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i32>
    %252:2 = fork [2] %251 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %253 = addi %53#0, %79 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %254 = buffer %60#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %255 = cmpi slt, %252#1, %254 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %256 = select %247#3[%234, %252#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %257 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i32>
    %259 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i32>
    %260 = select %247#2[%258, %259] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %261 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %262 = constant %261 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %263 = xori %247#1, %262 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %264 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer109"} : <i1>
    %265 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer114"} : <i1>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer115"} : <i1>
    %267 = andi %266, %264 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %268 = buffer %247#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i1>
    %269 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer116"} : <i1>
    %270 = ori %268, %269 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer117"} : <i1>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer118"} : <i1>
    %273:6 = fork [6] %272 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %274 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer112"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer113"} : <i32>
    %276 = buffer %273#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer120"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %276, %275 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %277 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %279 = buffer %273#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %279, %278 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %280 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %273#3, %280 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %281 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_24, %falseResult_25 = cond_br %273#2, %281 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %282 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer110"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer111"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %273#1, %283 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %284 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %273#0, %284 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %285 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i32>
    %286 = mux %296#0 [%285, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i32>
    %289:2 = fork [2] %288 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %290 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i32>
    %291 = mux %296#1 [%290, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %292 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i32>
    %293 = mux %296#2 [%292, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %294 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <>
    %result_30, %index_31 = control_merge [%295, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %296:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %297 = buffer %291, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i32>
    %298 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer153"} : <i32>
    %299 = xori %297, %298 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %300 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %301 = constant %300 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %302 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer154"} : <i32>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer155"} : <i32>
    %304 = cmpi slt, %303, %301 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %305 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %306 = constant %305 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %307 = subi %306, %289#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %308 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer156"} : <i1>
    %309 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer157"} : <i32>
    %310 = select %308[%309, %289#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %311 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer128"} : <i32>
    %312 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer158"} : <i32>
    %313 = buffer %index_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer159"} : <i1>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer160"} : <i1>
    %315 = mux %314 [%311, %312] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %315, %0#1 : <i32>, <>
  }
}

