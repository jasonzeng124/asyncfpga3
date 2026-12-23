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
    %9:4 = fork [4] %8 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %9#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %9#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %9#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %9#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %10 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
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
    %24 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %25 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i8>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %28 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %29 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %33 = cmpi ult, %26#1, %32 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %34:9 = fork [9] %33 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %34#0, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %trueResult_8, %falseResult_9 = cond_br %34#1, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %35 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %34#2, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %36 = buffer %falseResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#3, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %37 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %34#4, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %38 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %34#5, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %39 = buffer %34#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %39, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %34#7, %30#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %40 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %34#8, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %41 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %42 = mux %57#0 [%16, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i7>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %45 = extui %44#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %46 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %47 = extui %44#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %49 = mux %57#1 [%20#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = mux %57#2 [%14, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = mux %57#3 [%23, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %57#4 [%20#1, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %53 = mux %57#5 [%11#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %54 = mux %57#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%12#3, %trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %57:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %69 = addi %56#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %70 = muli %48#1, %69 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %71 = subi %63, %70 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %73 = extsi %72#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %74 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %75 = addi %74, %61 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %77 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %78 = muli %77, %73 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %79 = addi %78, %76#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %81 = shli %80#1, %66 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %82 = shli %80#0, %68 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %83 = addi %81, %82 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %85 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %86 = divsi %72#0, %85 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %87 = extsi %86 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %88 = addi %76#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %90 = muli %89#1, %84#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %92 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %93 = muli %92, %91#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %94 = cmpi slt, %91#0, %59 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %95:8 = fork [8] %94 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %96 = addi %45, %46 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %97 = trunci %89#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %95#7, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %98 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %95#6, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %95#5, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %95#4, %84#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %95#3, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %95#2, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %95#0, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %95#1, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %103 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %104 = subi %102, %103 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %105:2 = fork [2] %104 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %106 = shrui %105#1, %100 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %107 = xori %106, %105#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %109:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %110:2 = fork [2] %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %111:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %115 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %117 = cmpi eq, %110#1, %116#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %118 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %119 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %120 = select %117[%118, %119] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %121 = trunci %109#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %122 = subi %116#0, %121 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %123 = extui %120 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %124 = constant %111#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %125 = extui %124 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %126 = constant %111#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %127 = extui %126 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %128 = buffer %146#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i1>
    %129 = mux %128 [%123, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %130 = mux %146#0 [%125, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i7>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %133 = extui %132#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %135 = buffer %146#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i1>
    %136 = mux %135 [%127, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %137 = mux %146#3 [%falseResult, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %146#4 [%109#0, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %139 = mux %146#5 [%110#0, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %143 = mux %146#6 [%122, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%111#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %146:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %147 = divsi %145#1, %134#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %148 = extsi %147 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %149 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i64>
    %150 = muli %149, %148 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %151 = buffer %134#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %152 = cmpi eq, %151, %142#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %153:8 = fork [8] %152 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %154 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %153#7, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %156 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i64>
    %trueResult_44, %falseResult_45 = cond_br %153#6, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %153#5, %142#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %158 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %159 = buffer %145#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %153#4, %159 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %160 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i64>
    %161 = buffer %153#3, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %161, %160 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %162 = buffer %132#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i7>
    %trueResult_52, %falseResult_53 = cond_br %153#0, %162 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %163 = buffer %153#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i1>
    %164 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %164, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %165 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_56, %falseResult_57 = cond_br %153#1, %165 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %166:2 = fork [2] %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %167:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %168 = constant %167#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %169 = cmpi sgt, %166#1, %168 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %170:10 = fork [10] %169 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %171 = constant %167#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %170#2, %171 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %172 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %173 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %174 = extui %172 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %175 = extui %173 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %176 = constant %167#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %170#3, %176 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %177 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %170#9, %166#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %170#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %170#0, %158 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %170#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %170#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %170#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %170#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %170#4, %167#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %178:2 = fork [2] %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %179:2 = fork [2] %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %180 = extui %179#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %181:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %182 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %183 = constant %182 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %184 = trunci %181#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %185 = subi %183, %184 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %186 = subi %180, %178#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %187 = buffer %186, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer36"} : <i32>
    %188 = divsi %185, %187 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %189 = extsi %188 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %190 = mux %208#2 [%175, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %191 = mux %208#3 [%177, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer39"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer40"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %195 = mux %208#4 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer41"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer42"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %199 = mux %208#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %200 = mux %208#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i7>
    %202:2 = fork [2] %201 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %203 = extui %202#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %204 = mux %208#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %205 = mux %208#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %206 = mux %208#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %207 = mux %208#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %208:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %209 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %210 = constant %209 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %211 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i32>
    %212 = addi %194#1, %211 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %213 = extsi %212 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %214 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer37"} : <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer38"} : <i64>
    %216 = addi %215, %213 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %217 = addi %194#0, %210 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %219 = cmpi slt, %218#1, %198#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %220:10 = fork [10] %219 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %220#9, %216 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %220#8, %218#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %220#7, %198#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %221 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer43"} : <i64>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer44"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %220#6, %222 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %223 = buffer %202#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i7>
    %trueResult_88, %falseResult_89 = cond_br %220#0, %223 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %224 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %220#5, %225 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %226 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer50"} : <i64>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer51"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %220#4, %227 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %228 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer52"} : <i7>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %220#1, %229 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %230 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer54"} : <i64>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer55"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %220#3, %231 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %232 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer56"} : <>
    %trueResult_98, %falseResult_99 = cond_br %220#2, %232 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %233 = mux %245#2 [%174, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %234 = mux %245#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %235 = mux %245#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i64>
    %237:4 = fork [4] %236 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %238 = mux %245#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %239 = mux %245#5 [%falseResult_69, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %240 = mux %245#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %241 = mux %245#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %242 = mux %245#7 [%falseResult_75, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i64>
    %244:2 = fork [2] %243 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %245:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %246 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %247 = constant %246 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %248 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %249 = constant %248 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %250 = addi %237#3, %249 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %251 = muli %250, %237#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %252 = subi %247, %237#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %253 = shli %251, %252 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %254 = muli %244#1, %253 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %255 = addi %233, %254 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %256 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %257 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i7>
    %258 = extui %257 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %259 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %260 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i64>
    %261 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i7>
    %262 = buffer %result_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <>
    %263 = buffer %277#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer73"} : <i1>
    %264 = mux %263 [%189, %255] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %265 = mux %277#2 [%falseResult_43, %256] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %266 = mux %277#3 [%falseResult_45, %237#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %267 = mux %277#4 [%178#0, %258] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %268 = mux %277#5 [%falseResult_49, %259] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %269 = buffer %277#6, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer74"} : <i1>
    %270 = mux %269 [%falseResult_51, %260] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %271 = mux %277#0 [%179#0, %261] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer71"} : <i7>
    %273 = extui %272 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %274 = constant %278 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %275 = buffer %277#7, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer75"} : <i1>
    %276 = mux %275 [%181#0, %244#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_102, %index_103 = control_merge [%falseResult_57, %262]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %277:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %278 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %279 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %280 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer69"} : <i64>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer70"} : <i64>
    %282 = addi %281, %264 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %283 = addi %273, %274 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %284:2 = fork [2] %283 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %285 = trunci %284#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %286 = constant %279 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %287 = cmpi ult, %284#1, %286 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %288:8 = fork [8] %287 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %289 = buffer %288#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer76"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %289, %282 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %288#0, %285 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %290 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer72"} : <i64>
    %291 = buffer %288#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer77"} : <i1>
    %292 = buffer %291, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer78"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %292, %290 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %293 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %288#3, %293 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %294 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer66"} : <i64>
    %trueResult_112, %falseResult_113 = cond_br %288#4, %294 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %295 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %288#5, %295 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %296 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %288#6, %296 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %288#7, %result_102 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %297 = mux %index_121 [%41, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %298:2 = fork [2] %297 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %299 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %300 = constant %299 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %301 = shrui %298#1, %300 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %302 = xori %298#0, %301 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %303 = trunci %302 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %304 = mux %index_123 [%108, %303] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %304, %0#0 : <i32>, <>
  }
}

