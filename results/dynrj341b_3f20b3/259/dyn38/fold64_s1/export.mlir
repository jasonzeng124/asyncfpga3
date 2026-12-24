module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %14:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %15 = extui %14#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %16 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %17 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %18 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %19:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %24 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i2>
    %25 = andi %24, %18 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %26 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %27 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i10>
    %28 = cmpi ult, %27, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %29:6 = fork [6] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %30 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %29#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %32 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %33 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %29#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %29#2, %19#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %34 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %35 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %35, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %36 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %37:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %38 = extui %37#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %39:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i9>
    %41 = subi %36, %40 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %42 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %44 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %46 = mux %61#2 [%43, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %61#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %50:5 = fork [5] %49 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %51 = mux %61#4 [%45, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %55 = mux %61#1 [%37#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %56 = mux %61#0 [%41, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i9>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %59 = buffer %58#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i9>
    %60 = extsi %59 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%39#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %73 = shli %54#1, %72#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %74 = xori %50#4, %73 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %75 = addi %54#0, %74 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %77 = buffer %50#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i64>
    %78 = buffer %76#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %79 = cmpi ult, %78, %77 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %80 = buffer %50#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %81 = shrui %80, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %82 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %83 = addi %82, %81 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %84 = buffer %76#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %85 = select %79[%83, %84] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %87 = shrui %50#1, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %88 = buffer %87, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %89 = xori %50#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %90:5 = fork [5] %89 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %91 = buffer %72#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %92 = shli %86#1, %91 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %93 = buffer %90#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %95 = xori %93, %94 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %96 = buffer %86#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %97 = addi %96, %95 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %99 = buffer %90#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %100 = buffer %98#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %101 = cmpi ult, %100, %99 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %102 = buffer %69#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %103 = buffer %90#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %104 = shrui %103, %102 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %105 = buffer %98#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %106 = addi %105, %104 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %107 = buffer %98#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i64>
    %108 = select %101[%106, %107] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %110 = shrui %90#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %111 = xori %90#0, %110 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %113:5 = fork [5] %112 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %114 = buffer %72#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %115 = shli %109#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %116 = xori %113#4, %115 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %117 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %118 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %119 = addi %117, %118 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %121 = buffer %113#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %122 = cmpi ult, %120#2, %121 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %123 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %124 = buffer %113#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %125 = shrui %124, %123 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %126 = addi %120#1, %125 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %127 = buffer %120#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i64>
    %128 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i1>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %130 = select %128[%129, %127] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %132 = buffer %66#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %133 = shrui %113#1, %132 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %134 = buffer %113#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %135 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i64>
    %136 = xori %134, %135 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %137:5 = fork [5] %136 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %138 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %139 = shli %131#1, %138 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %140 = xori %137#4, %139 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %141 = addi %131#0, %140 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i64>
    %143:3 = fork [3] %142 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %144 = buffer %137#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i64>
    %145 = cmpi ult, %143#2, %144 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %146 = buffer %69#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %147 = buffer %137#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i64>
    %148 = shrui %147, %146 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %149 = addi %143#1, %148 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %150 = select %145[%149, %143#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %151 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %152 = shrui %137#1, %151 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %153 = xori %137#0, %152 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %154 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %155 = addi %154, %63 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %158 = cmpi ne, %157#1, %60 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %160:6 = fork [6] %159 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %161 = buffer %157#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %160#5, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %162 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %160#4, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %160#3, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %163 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i64>
    %164:2 = fork [2] %163 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %165 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i2>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %160#1, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %167 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %160#0, %167 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %168 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_28, %falseResult_29 = cond_br %160#2, %168 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %169 = mux %174#1 [%31, %164#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %170 = mux %174#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %171 = mux %174#3 [%33, %164#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %172 = mux %174#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %173:2 = fork [2] %172 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %174:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %175:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %176 = constant %175#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %177 = cmpi ne, %173#1, %176 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %178:6 = fork [6] %177 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %178#1, %170 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %178#2, %171 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %179 = constant %175#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %178#5, %179 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %180 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %178#0, %173#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %178#3, %175#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %178#4, %169 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %181 = mux %194#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i64>
    %183:5 = fork [5] %182 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %184 = mux %194#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i64>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i64>
    %187:2 = fork [2] %186 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %188 = mux %194#3 [%180, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %189 = mux %194#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i2>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i2>
    %192:2 = fork [2] %191 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %193 = extui %192#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %194:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %195 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %196 = constant %195 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %197 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %198 = constant %197 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %199 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %200 = constant %199 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %201 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %202 = constant %201 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %203 = shli %187#1, %202 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %204 = buffer %183#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i64>
    %205 = xori %204, %203 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %206 = addi %187#0, %205 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i64>
    %208:3 = fork [3] %207 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %209 = buffer %183#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i64>
    %210 = cmpi ult, %208#2, %209 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %211 = shrui %183#2, %200 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i64>
    %213 = addi %208#1, %212 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %214 = select %210[%213, %208#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %215 = shrui %183#1, %198 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %216 = buffer %183#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i64>
    %217 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i64>
    %218 = xori %216, %217 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %219 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %221 = addi %220, %196 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %223 = cmpi ne, %222#1, %193 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %224:5 = fork [5] %223 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %224#4, %218 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %224#3, %214 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %224#2, %222#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %224#0, %192#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %225 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <>
    %trueResult_54, %falseResult_55 = cond_br %224#1, %225 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %226 = mux %index_57 [%13, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i64>
    %228:2 = fork [2] %227 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %229 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %230 = constant %229 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %231 = shrui %228#1, %230 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %232 = xori %228#0, %231 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %233 = trunci %232 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %233, %0#1 : <i32>, <>
  }
}

