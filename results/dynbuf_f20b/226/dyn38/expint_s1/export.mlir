module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 1.000000e+00 : f64, "2" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [8 : ui32, 11 : ui32, 6 : ui32], "1" = [9 : ui32], "2" = [3 : ui32, 2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %7 = addi %2#1, %4 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = cmpi sgt, %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %10#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %10#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %10#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %11:2 = fork [2] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %12:4 = fork [4] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = extsi %trueResult {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %14 = addi %13, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %15 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %16 = extui %15 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %17 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %18 = extsi %17 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %21 = constant %12#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %22 = extsi %21 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %23 = extui %22 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %24 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %25 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i64>
    %26 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i64>
    %27 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i8>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %29 = trunci %28#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %30 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i64>
    %31 = buffer %falseResult_39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %32 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %36 = cmpi ult, %28#1, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %37:9 = fork [9] %36 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %38 = buffer %37#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %38, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %trueResult_8, %falseResult_9 = cond_br %37#1, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %37#2, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %37#3, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %39 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %37#4, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %37#5, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %37#6, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %37#7, %33#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %40 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %37#8, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %41 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %42 = mux %58#0 [%16, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i7>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %45 = extui %44#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %46 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %47 = extui %44#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %49 = mux %58#1 [%20#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = mux %58#2 [%14, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = mux %58#3 [%23, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %58#4 [%20#1, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %53 = mux %58#5 [%11#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %54 = mux %58#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%12#3, %trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %70 = addi %57#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %71 = muli %48#1, %70 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %72 = subi %64, %71 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %74 = extsi %73#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %75 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %77 = addi %76, %62 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %79 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %80 = muli %79, %74 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %81 = buffer %78#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %82 = addi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %84 = shli %83#1, %67 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %85 = shli %83#0, %69 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %86 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %89 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %90 = divsi %73#0, %89 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %91 = extsi %90 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %92 = addi %78#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %94 = muli %93#1, %88#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %96 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %97 = muli %96, %95#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %98 = cmpi slt, %95#0, %60 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %99:8 = fork [8] %98 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %100 = addi %45, %46 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %101 = trunci %93#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %99#7, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %102 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %99#6, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %99#5, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %99#4, %88#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %99#3, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %99#2, %78#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %103 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i8>
    %trueResult_36, %falseResult_37 = cond_br %99#0, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %99#1, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %104 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %105 = constant %104 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %108 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %109 = subi %107, %108 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %110:2 = fork [2] %109 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %111 = shrui %110#1, %105 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %112 = xori %111, %110#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %113 = trunci %112 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %114:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %115 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer1"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %117:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %121 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %123 = cmpi eq, %116#1, %122#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %124 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %125 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %126 = select %123[%124, %125] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %127 = trunci %114#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %128 = subi %122#0, %127 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %129 = extui %126 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %130 = constant %117#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %131 = extui %130 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %132 = constant %117#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %133 = extui %132 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %134 = buffer %152#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i1>
    %135 = mux %134 [%129, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %136 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i1>
    %137 = mux %136 [%131, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i7>
    %139:2 = fork [2] %138 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %140 = extui %139#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %142 = buffer %152#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i1>
    %143 = mux %142 [%133, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %144 = mux %152#3 [%falseResult, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %152#4 [%114#0, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %146 = mux %152#5 [%116#0, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %149 = mux %152#6 [%128, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%117#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %152:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %153 = divsi %151#1, %141#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %154 = extsi %153 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %155 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i64>
    %156 = muli %155, %154 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %157 = cmpi eq, %141#1, %148#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i1>
    %159:8 = fork [8] %158 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %160 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %159#7, %161 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %162 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i64>
    %trueResult_44, %falseResult_45 = cond_br %159#6, %163 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %164 = buffer %148#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %159#5, %164 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %165 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %166 = buffer %151#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %159#4, %166 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %167 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i64>
    %169 = buffer %159#3, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %169, %168 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %170 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i7>
    %trueResult_52, %falseResult_53 = cond_br %159#0, %170 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %171 = buffer %159#2, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %171, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %172 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_56, %falseResult_57 = cond_br %159#1, %172 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %173:2 = fork [2] %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %174:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %175 = constant %174#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %176 = cmpi sgt, %173#1, %175 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer43"} : <i1>
    %178:10 = fork [10] %177 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %179 = constant %174#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %178#2, %179 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %180 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %181 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %182 = extui %180 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %183 = extui %181 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %184 = constant %174#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %178#3, %184 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %185 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %178#9, %173#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %178#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %178#0, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %178#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %178#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %178#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %178#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %178#4, %174#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %186:2 = fork [2] %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %187:2 = fork [2] %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %188 = extui %187#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %189:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %190 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %191 = constant %190 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %192 = trunci %189#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %193 = subi %191, %192 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %194 = subi %188, %186#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %195 = buffer %194, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer44"} : <i32>
    %196 = divsi %193, %195 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %197 = extsi %196 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %198 = buffer %216#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer62"} : <i1>
    %199 = mux %198 [%183, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %200 = mux %216#3 [%185, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %203 = mux %216#4 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %207 = mux %216#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %208 = mux %216#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer51"} : <i7>
    %210:2 = fork [2] %209 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %211 = extui %210#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %212 = mux %216#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %213 = mux %216#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %214 = mux %216#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %215 = mux %216#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %216:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %217 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %218 = constant %217 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %219 = addi %202#1, %211 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer63"} : <i32>
    %221 = extsi %220 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %222 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i64>
    %223 = addi %222, %221 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %224 = addi %202#0, %218 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer65"} : <i32>
    %226:2 = fork [2] %225 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %227 = cmpi slt, %226#1, %206#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %228:10 = fork [10] %227 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %229 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer64"} : <i64>
    %230 = buffer %228#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %230, %229 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %228#8, %226#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %228#7, %206#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %231 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i64>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer50"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %228#6, %232 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %233 = buffer %210#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer52"} : <i7>
    %trueResult_88, %falseResult_89 = cond_br %228#0, %233 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %234 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer54"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %228#5, %235 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %236 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer55"} : <i64>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer56"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %228#4, %237 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %238 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer57"} : <i7>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer58"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %228#1, %239 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %240 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer59"} : <i64>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer60"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %228#3, %241 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %242 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer61"} : <>
    %trueResult_98, %falseResult_99 = cond_br %228#2, %242 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %243 = mux %255#2 [%182, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %244 = mux %255#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %245 = mux %255#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer68"} : <i64>
    %247:4 = fork [4] %246 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %248 = mux %255#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %249 = mux %255#5 [%falseResult_69, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %250 = mux %255#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %251 = mux %255#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %252 = mux %255#7 [%falseResult_75, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <i64>
    %254:2 = fork [2] %253 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %255:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %256 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %257 = constant %256 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %258 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %259 = constant %258 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %260 = addi %247#3, %259 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %261 = muli %260, %247#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %262 = subi %257, %247#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer74"} : <i64>
    %264 = shli %261, %263 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %265 = muli %254#1, %264 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %266 = addi %243, %265 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer75"} : <i64>
    %268 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer67"} : <i32>
    %269 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer69"} : <i7>
    %270 = extui %269 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %271 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer70"} : <i32>
    %272 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i64>
    %273 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i7>
    %274 = buffer %289#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer90"} : <i1>
    %275 = mux %274 [%197, %267] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %276 = mux %289#2 [%falseResult_43, %268] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %277 = mux %289#3 [%falseResult_45, %247#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %278 = mux %289#4 [%186#0, %270] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %279 = mux %289#5 [%falseResult_49, %271] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %280 = buffer %289#6, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer91"} : <i1>
    %281 = mux %280 [%falseResult_51, %272] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %282 = mux %289#0 [%187#0, %273] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer86"} : <i7>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer87"} : <i7>
    %285 = extui %284 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %286 = constant %290 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %287 = buffer %289#7, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer92"} : <i1>
    %288 = mux %287 [%189#0, %254#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_102, %index_103 = control_merge [%falseResult_57, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %289:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %290 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %291 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %292 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer84"} : <i64>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer85"} : <i64>
    %294 = addi %293, %275 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %295 = addi %285, %286 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer94"} : <i8>
    %297:2 = fork [2] %296 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %298 = trunci %297#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %299 = constant %291 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %300 = cmpi ult, %297#1, %299 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %301:8 = fork [8] %300 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %302 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer93"} : <i64>
    %303 = buffer %301#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer95"} : <i1>
    %304 = buffer %303, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer96"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %304, %302 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %301#0, %298 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %305 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer88"} : <i64>
    %306 = buffer %301#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer97"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %306, %305 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %307 = buffer %276, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer76"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer77"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %301#3, %308 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %309 = buffer %277, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer78"} : <i64>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer79"} : <i64>
    %trueResult_112, %falseResult_113 = cond_br %301#4, %310 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %311 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer80"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %301#5, %312 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %313 = buffer %279, bufferType = FIFO_BREAK_NONE, numSlots = 14, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer82"} : <i32>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %301#6, %314 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %315 = buffer %result_102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer89"} : <>
    %trueResult_118, %falseResult_119 = cond_br %301#7, %315 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %316 = mux %index_121 [%41, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %317:2 = fork [2] %316 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %318 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %319 = constant %318 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %320 = shrui %317#1, %319 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %321 = xori %317#0, %320 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %322 = trunci %321 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %323 = mux %index_123 [%113, %322] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %323, %0#0 : <i32>, <>
  }
}

