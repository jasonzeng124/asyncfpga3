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
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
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
    %27 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i10>
    %28 = cmpi ult, %27, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %29:6 = fork [6] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %30 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %29#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %32 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %33 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %29#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %34 = buffer %29#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %34, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %29#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %35 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %36:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %37 = extui %36#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %38:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = subi %35, %37 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %40 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %42 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %44 = mux %59#2 [%41, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %59#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %48:5 = fork [5] %47 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %49 = buffer %59#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %50 = mux %49 [%43, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %53 = mux %59#1 [%36#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %54 = mux %59#0 [%39, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i9>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %57 = buffer %56#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i9>
    %58 = extsi %57 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%38#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %59:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %71 = shli %52#1, %70#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %72 = xori %48#4, %71 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %73 = addi %52#0, %72 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %74:3 = fork [3] %73 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %75 = buffer %48#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %76 = buffer %74#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %77 = cmpi ult, %76, %75 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %78 = shrui %48#2, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %79 = buffer %74#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %80 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %82 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %83 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %85 = select %83[%84, %82] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %87 = shrui %48#1, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %88 = xori %48#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %89:5 = fork [5] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %90 = buffer %70#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %91 = shli %86#1, %90 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %92 = buffer %89#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %93 = xori %92, %91 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %94 = addi %86#0, %93 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %96 = buffer %89#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %97 = buffer %95#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %98 = cmpi ult, %97, %96 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %99 = shrui %89#2, %67#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %100 = buffer %95#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %102 = addi %100, %101 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %103 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %104 = select %98[%102, %103] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %106 = shrui %89#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %107 = xori %89#0, %106 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %108:5 = fork [5] %107 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %109 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %110 = shli %105#1, %109 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %111 = buffer %108#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %112 = xori %111, %110 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %113 = buffer %105#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %115 = addi %113, %114 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %116:3 = fork [3] %115 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %117 = buffer %108#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i64>
    %118 = cmpi ult, %116#2, %117 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %119 = buffer %67#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %120 = buffer %108#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %121 = shrui %120, %119 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %122 = addi %116#1, %121 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %123 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %124 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %125 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %126 = select %124[%125, %123] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %128 = shrui %108#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %129 = xori %108#0, %128 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %130:5 = fork [5] %129 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %131 = buffer %70#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %132 = shli %127#1, %131 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %133 = buffer %130#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i64>
    %134 = xori %133, %132 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %135 = addi %127#0, %134 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i64>
    %137:3 = fork [3] %136 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %138 = buffer %130#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %139 = cmpi ult, %137#2, %138 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %140 = shrui %130#2, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %142 = addi %137#1, %141 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %143 = select %139[%142, %137#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %144 = buffer %64#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %145 = buffer %130#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %146 = shrui %145, %144 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %147 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %148 = xori %147, %146 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %149 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %151 = addi %150, %61 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %153 = cmpi ne, %152#1, %58 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %155:6 = fork [6] %154 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %156 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %155#5, %156 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %155#4, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %157 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i64>
    %158 = buffer %155#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %158, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %159:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %160 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i2>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %155#1, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %162 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i9>
    %163 = buffer %155#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %163, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %164 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_28, %falseResult_29 = cond_br %155#2, %164 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %165 = mux %170#1 [%31, %159#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %166 = mux %170#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %167 = mux %170#3 [%33, %159#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %168 = mux %170#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %169:2 = fork [2] %168 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %170:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %171:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %172 = constant %171#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %173 = cmpi ne, %169#1, %172 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %174:6 = fork [6] %173 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %174#1, %166 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %174#2, %167 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %175 = constant %171#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %174#5, %175 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %176 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %174#0, %169#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %174#3, %171#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %174#4, %165 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %177 = mux %190#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i64>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i64>
    %180:5 = fork [5] %179 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %181 = buffer %190#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i1>
    %182 = mux %181 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i64>
    %184:2 = fork [2] %183 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %185 = mux %190#3 [%176, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = mux %190#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i2>
    %188:2 = fork [2] %187 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %189 = extui %188#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %190:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %191 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %192 = constant %191 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %193 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %194 = constant %193 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %195 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %196 = constant %195 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %197 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %198 = constant %197 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %199 = shli %184#1, %198 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %200 = xori %180#4, %199 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %201 = buffer %184#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i64>
    %202 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i64>
    %203 = addi %201, %202 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %204:3 = fork [3] %203 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %205 = buffer %180#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i64>
    %206 = cmpi ult, %204#2, %205 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %207 = buffer %180#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i64>
    %208 = shrui %207, %196 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %209 = addi %204#1, %208 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %210 = select %206[%209, %204#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %211 = shrui %180#1, %194 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %212 = xori %180#0, %211 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %213 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %215 = addi %214, %192 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %216:2 = fork [2] %215 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %217 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %218 = cmpi ne, %216#1, %217 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %219:5 = fork [5] %218 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %219#4, %212 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %220 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i64>
    %221 = buffer %219#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %221, %220 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %219#2, %216#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %222 = buffer %188#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i2>
    %trueResult_52, %falseResult_53 = cond_br %219#0, %222 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %223 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <>
    %trueResult_54, %falseResult_55 = cond_br %219#1, %223 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %224 = mux %index_57 [%13, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %225:2 = fork [2] %224 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %226 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %227 = constant %226 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %228 = shrui %225#1, %227 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %229 = xori %225#0, %228 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %230 = trunci %229 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %230, %0#1 : <i32>, <>
  }
}

