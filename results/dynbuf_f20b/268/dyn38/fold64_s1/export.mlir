module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %trueResult, %falseResult = cond_br %11#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %11#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %11#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %12 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %11#3, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %13 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %16 = extui %15#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %17 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %18 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %19 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %20:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %25 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %26 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %27 = cmpi ult, %24, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %29:6 = fork [6] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %30 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %29#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %32 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %33 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %29#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %29#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %29#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %34 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %35:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %36 = extui %35#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %37:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %38 = subi %34, %36 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %39 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %41 = constant %37#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %43 = mux %57#2 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %45 = mux %57#3 [%44, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %47:5 = fork [5] %46 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %48 = mux %57#4 [%42, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %51 = mux %57#1 [%35#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %52 = mux %57#0 [%38, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i9>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i9>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %56 = extsi %55#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%37#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %57:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %69 = shli %50#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %70 = xori %47#4, %69 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %71 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %72 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %73 = addi %71, %72 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %74:3 = fork [3] %73 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %75 = buffer %47#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %76 = cmpi ult, %74#2, %75 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %77 = buffer %47#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %78 = shrui %77, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %79 = addi %74#1, %78 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %80 = select %76[%79, %74#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %83 = shrui %47#1, %62#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %84 = xori %47#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %86:5 = fork [5] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %87 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %88 = shli %82#1, %87 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %89 = xori %86#4, %88 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %90 = addi %82#0, %89 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %93 = buffer %86#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %94 = cmpi ult, %92#2, %93 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %95 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %96 = shrui %86#2, %95 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %97 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %98 = addi %92#1, %97 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %99 = select %94[%98, %92#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %100 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %101 = shrui %86#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %102 = xori %86#0, %101 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %103 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %104 = addi %103, %59 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %107 = cmpi ne, %106#1, %56 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %109:6 = fork [6] %108 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %110 = buffer %106#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %109#5, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %111 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %109#4, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %109#3, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %112:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %113 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %109#1, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %115 = buffer %55#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %109#0, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %116 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_28, %falseResult_29 = cond_br %109#2, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %117 = mux %121#1 [%31, %112#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %118 = mux %121#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %119 = mux %121#3 [%33, %112#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %120 = mux %121#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %121:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %122 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %123 = constant %122 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %124 = cmpi ne, %120, %123 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %125:4 = fork [4] %124 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %125#0, %118 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %125#1, %119 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %125#2, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %125#3, %117 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %126 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i64>
    %127:3 = fork [3] %126 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %128 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i64>
    %129:2 = fork [2] %128 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %131 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %132 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %133 = constant %132 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %134 = shli %129#1, %133 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %135 = xori %127#2, %134 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %136 = addi %129#0, %135 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i64>
    %138:3 = fork [3] %137 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %139 = cmpi ult, %138#2, %127#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %140 = buffer %127#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i64>
    %141 = shrui %140, %131 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %142 = addi %138#1, %141 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %143 = select %139[%142, %138#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %144 = mux %index_41 [%13, %falseResult_39, %143] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i64>
    %146:2 = fork [2] %145 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %147 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %148 = constant %147 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %149 = shrui %146#1, %148 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %150 = xori %146#0, %149 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %151 = trunci %150 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %151, %0#1 : <i32>, <>
  }
}

