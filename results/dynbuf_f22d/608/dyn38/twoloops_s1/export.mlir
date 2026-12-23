module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %16 = buffer %7#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %17 = addi %16, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = cmpi ult, %17, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %26:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %32 = subi %falseResult_13, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = addi %33#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %35 = shrui %34, %29#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %36 = shli %35, %29#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %37 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %39 = mux %53#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %43 = mux %53#2 [%38, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %47 = mux %53#0 [%24#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %48 = mux %53#3 [%33#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = mux %53#4 [%36, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%26#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %65 = shli %42#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %66 = xori %42#0, %65 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %67 = addi %66, %46#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %70 = addi %46#3, %57 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %71 = shli %69#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %72 = xori %69#0, %71 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %73 = addi %72, %70 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %75 = addi %46#2, %62 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %76 = shli %74#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %77 = xori %74#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %79 = addi %78, %75 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %81 = addi %46#1, %64 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %82 = shli %80#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %83 = xori %80#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %84 = addi %83, %81 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %85 = addi %46#0, %55 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %86 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %88 = cmpi ne, %87#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %89:6 = fork [6] %88 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %90 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %89#5, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %89#4, %87#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %91 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i2>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %89#0, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %89#3, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %93 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %89#2, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %95 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_24, %falseResult_25 = cond_br %89#1, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %98 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %99 = addi %falseResult_23, %98 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %100:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %101 = mux %106#1 [%23#0, %100#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %106#2 [%trueResult_6, %100#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %106#3 [%23#1, %99] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %106#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %105:2 = fork [2] %104 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %106:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %107:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %108 = constant %107#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %109 = cmpi ne, %105#1, %108 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %110:6 = fork [6] %109 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %110#1, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %110#2, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %111 = constant %107#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %110#5, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %112 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %110#0, %105#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %110#3, %107#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %110#4, %101 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %113 = mux %123#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %114:2 = fork [2] %113 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %115 = mux %123#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %116:2 = fork [2] %115 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %117 = mux %123#3 [%112, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = mux %123#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i2>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i2>
    %121:2 = fork [2] %120 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %122 = extui %121#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %123:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %124 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %125 = constant %124 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %127 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %128 = constant %127 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %129 = shli %114#1, %128 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %130 = xori %114#0, %129 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %131 = addi %130, %116#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %132 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %134 = addi %133, %126#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %135 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %137 = addi %136, %126#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %139 = cmpi ne, %138#1, %122 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %140:5 = fork [5] %139 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %141 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %140#4, %142 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %140#3, %134 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %140#2, %138#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %140#0, %121#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %143 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <>
    %trueResult_50, %falseResult_51 = cond_br %140#1, %144 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %145 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer50"} : <i32>
    %146 = mux %index_53 [%falseResult, %145, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer51"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %149 = trunci %148#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %150 = constant %153 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %151 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer48"} : <>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer49"} : <>
    %result_52, %index_53 = control_merge [%falseResult_3, %152, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %153 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %154 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %155 = andi %149, %150 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %156:2 = fork [2] %155 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %157 = constant %154 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %158 = buffer %156#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer52"} : <i8>
    %159 = cmpi ugt, %158, %157 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer53"} : <i1>
    %161:3 = fork [3] %160 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %161#1, %148#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %161#0, %156#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %161#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %162 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer54"} : <i8>
    %163:3 = fork [3] %162 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %164 = extui %163#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %165 = constant %172 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %166 = trunci %163#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %167 = constant %171#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %168 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer55"} : <>
    %169:2 = fork [2] %168 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %170 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %171:2 = fork [2] %170 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %172 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %173 = addi %164, %165 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %174 = andi %166, %167 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %175 = constant %171#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %176 = cmpi ult, %173, %175 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer56"} : <i1>
    %178:5 = fork [5] %177 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %179 = constant %169#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %178#3, %179 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %180 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %178#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %178#4, %174 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %178#2, %169#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %178#0, %163#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %181 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %182:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %183 = extui %182#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %184:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %185 = subi %181, %183 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %186 = constant %184#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %187 = extui %186 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %188 = mux %198#2 [%187, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %189 = mux %198#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %192 = mux %198#1 [%182#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %193 = mux %198#0 [%185, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i9>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i9>
    %196:2 = fork [2] %195 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %197 = extsi %196#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%184#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %198:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %199 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %200 = constant %199 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %201:4 = fork [4] %200 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %202 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %203 = constant %202 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %204 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %205 = constant %204 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %206:4 = fork [4] %205 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %207 = shrui %191#1, %206#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %208 = xori %191#0, %207 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %210 = addi %209, %201#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %212 = shrui %211#1, %206#2 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %213 = xori %211#0, %212 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %214 = addi %213, %201#2 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %215:2 = fork [2] %214 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %216 = shrui %215#1, %206#1 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %217 = xori %215#0, %216 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %219 = addi %218, %201#1 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %221 = shrui %220#1, %206#0 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %222 = xori %220#0, %221 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %223 = addi %222, %201#0 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %224 = addi %188, %203 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %228 = cmpi ne, %227#1, %197 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %229:5 = fork [5] %228 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %229#4, %227#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %230 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %229#3, %230 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %231:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %232 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i2>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %229#1, %233 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %trueResult_78, %falseResult_79 = cond_br %229#0, %196#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %234 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_80, %falseResult_81 = cond_br %229#2, %235 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %236 = mux %240#1 [%180, %231#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %237 = mux %240#2 [%trueResult_62, %231#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = mux %240#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %239:2 = fork [2] %238 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %240:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %241:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %242 = constant %241#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %243 = cmpi ne, %239#1, %242 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer57"} : <i1>
    %245:5 = fork [5] %244 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %245#1, %237 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %246 = constant %241#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %245#4, %246 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %247 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %245#0, %239#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %245#2, %241#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %245#3, %236 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %248 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer28"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer29"} : <i32>
    %250 = mux %262#1 [%trueResult_84, %249] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %251:2 = fork [2] %250 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %252 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer30"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer31"} : <i32>
    %254 = mux %262#2 [%247, %253] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %255 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer32"} : <i2>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer33"} : <i2>
    %257 = mux %262#0 [%trueResult_88, %256] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %258:2 = fork [2] %257 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %259 = extui %258#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %260 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer34"} : <>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer35"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %261]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %262:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %263 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %264 = constant %263 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %265 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %266 = constant %265 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %267 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %268 = constant %267 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %269 = shrui %251#1, %268 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %270 = xori %251#0, %269 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %271 = addi %270, %264 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %272 = addi %254, %266 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %274 = cmpi ne, %273#1, %259 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %275:4 = fork [4] %274 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %275#3, %271 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %275#2, %273#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %275#0, %258#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %trueResult_102, %falseResult_103 = cond_br %275#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %276 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %276, %0#0 : <i32>, <>
  }
}

