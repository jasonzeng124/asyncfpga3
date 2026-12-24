module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.083333332999999996 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %8 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %9 = cmpi ugt, %7#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %11:4 = fork [4] %10 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %11#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %11#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %11#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %12 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %11#3, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %13 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %16 = extui %15#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %17 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %18 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %19 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %20:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %25 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %26 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %27 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i10>
    %28 = cmpi ult, %27, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %30:6 = fork [6] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %31 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %30#4, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %32 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %30#1, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %34 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %30#3, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %35 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %36 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i2>
    %trueResult_12, %falseResult_13 = cond_br %30#5, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %30#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %30#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %37 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %38:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %39 = extui %38#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %40:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %41 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i9>
    %42 = subi %41, %39 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %43 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %45 = constant %40#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %47 = mux %62#2 [%44, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %49 = mux %62#3 [%48, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i64>
    %51:5 = fork [5] %50 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %52 = mux %62#4 [%46, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %55 = mux %62#1 [%38#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %56 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %57 = mux %62#0 [%56, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i9>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %60 = buffer %59#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i9>
    %61 = extsi %60 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%40#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %74 = shli %54#1, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %75 = xori %51#4, %74 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %76 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %77 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %78 = addi %76, %77 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %80 = buffer %51#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %81 = buffer %79#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %82 = cmpi ult, %81, %80 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %83 = buffer %51#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %84 = shrui %83, %70#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %85 = buffer %79#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %86 = addi %85, %84 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %87 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %89 = select %82[%88, %87] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %91 = shrui %51#1, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %92 = xori %51#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %94:5 = fork [5] %93 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %95 = buffer %73#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %96 = shli %90#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i64>
    %98 = xori %94#4, %97 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %99 = buffer %90#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %100 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %101 = addi %99, %100 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %103 = buffer %94#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %104 = buffer %102#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %105 = cmpi ult, %104, %103 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %106 = buffer %94#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %107 = shrui %106, %70#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %108 = buffer %102#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %109 = addi %108, %107 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %110 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %112 = select %105[%111, %110] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %114 = buffer %67#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %115 = shrui %94#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %116 = xori %94#0, %115 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %118:5 = fork [5] %117 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %119 = buffer %73#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %120 = buffer %113#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %121 = shli %120, %119 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %122 = xori %118#4, %121 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %123 = buffer %113#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i64>
    %125 = addi %123, %124 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %126:3 = fork [3] %125 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %127 = buffer %118#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %128 = buffer %126#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i64>
    %129 = cmpi ult, %128, %127 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %130 = buffer %118#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i64>
    %131 = shrui %130, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %132 = buffer %126#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i64>
    %133 = addi %132, %131 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %134 = buffer %126#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i64>
    %135 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %136 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i64>
    %137 = select %135[%136, %134] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %138:2 = fork [2] %137 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %139 = buffer %67#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %140 = shrui %118#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %141 = buffer %118#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i64>
    %142 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i64>
    %143 = xori %141, %142 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %144:5 = fork [5] %143 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %145 = buffer %73#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %146 = shli %138#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %147 = xori %144#4, %146 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %148 = buffer %138#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i64>
    %149 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i64>
    %150 = addi %148, %149 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i64>
    %152:3 = fork [3] %151 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %153 = buffer %144#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i64>
    %154 = cmpi ult, %152#2, %153 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %155 = buffer %144#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i64>
    %156 = shrui %155, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %157 = addi %152#1, %156 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i64>
    %159 = select %154[%158, %152#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %160 = buffer %67#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %161 = shrui %144#1, %160 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %162 = xori %144#0, %161 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %163 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %164 = addi %163, %64 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %167 = cmpi ne, %166#1, %61 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %169:6 = fork [6] %168 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %170 = buffer %166#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %169#5, %170 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %171 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %169#4, %171 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %172 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i64>
    %trueResult_22, %falseResult_23 = cond_br %169#3, %172 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %173 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i64>
    %174:2 = fork [2] %173 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %175 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i2>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %169#1, %176 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %177 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %169#0, %177 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %178 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_28, %falseResult_29 = cond_br %169#2, %178 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %179 = mux %184#1 [%32, %174#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %180 = mux %184#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %181 = mux %184#3 [%35, %174#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %182 = mux %184#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %183:2 = fork [2] %182 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %184:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %185:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %186 = constant %185#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %187 = cmpi ne, %183#1, %186 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i1>
    %189:6 = fork [6] %188 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %189#1, %180 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %189#2, %181 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %190 = constant %185#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %189#5, %190 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %191 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %189#0, %183#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %189#3, %185#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %189#4, %179 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %192 = mux %206#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i64>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i64>
    %195:5 = fork [5] %194 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %196 = buffer %206#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i1>
    %197 = mux %196 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i64>
    %199:2 = fork [2] %198 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %200 = mux %206#3 [%191, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %201 = mux %206#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i2>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i2>
    %204:2 = fork [2] %203 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %205 = extui %204#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %206:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %207 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %208 = constant %207 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %209 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %210 = constant %209 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %211 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %212 = constant %211 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %213 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %214 = constant %213 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %215 = buffer %199#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i64>
    %216 = shli %215, %214 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %217 = xori %195#4, %216 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %218 = buffer %199#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i64>
    %219 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i64>
    %220 = addi %218, %219 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i64>
    %222:3 = fork [3] %221 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %223 = buffer %195#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i64>
    %224 = cmpi ult, %222#2, %223 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %225 = buffer %195#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i64>
    %226 = shrui %225, %212 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %227 = addi %222#1, %226 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i64>
    %229 = select %224[%228, %222#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %230 = shrui %195#1, %210 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %231 = xori %195#0, %230 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %232 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i32>
    %234 = addi %233, %208 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %235:2 = fork [2] %234 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %236 = buffer %235#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i32>
    %237 = cmpi ne, %236, %205 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %238:5 = fork [5] %237 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %238#4, %231 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %239 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i64>
    %240 = buffer %238#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %240, %239 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %241 = buffer %235#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %238#2, %241 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %238#0, %204#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %242 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <>
    %trueResult_54, %falseResult_55 = cond_br %238#1, %242 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %243 = mux %index_57 [%13, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <i64>
    %245:2 = fork [2] %244 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %246 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %247 = constant %246 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %248 = shrui %245#1, %247 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %249 = xori %245#0, %248 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %250 = trunci %249 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %250, %0#1 : <i32>, <>
  }
}

