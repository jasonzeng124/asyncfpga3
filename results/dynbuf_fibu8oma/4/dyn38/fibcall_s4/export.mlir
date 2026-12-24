module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %8 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %21 = addi %10#1, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %23 = trunci %22#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %24 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %25 = addi %10#0, %18 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %26 = andi %23, %24 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %27 = cmpi ult, %25, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %28#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %30 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %32 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#2, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %33 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %28#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %28#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %28#3, %22#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %34 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i3>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i3>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %38 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %40:3 = fork [3] %39 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %41 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %43 = subi %42, %37 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %44 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %47 = constant %40#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %49 = mux %60#1 [%46#0, %falseResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %60#2 [%48, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %54 = mux %60#3 [%46#1, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %60#0 [%36#0, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %56 = mux %60#4 [%43, %falseResult_25] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%40#2, %falseResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %63 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %65 = addi %53#1, %64 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %67 = addi %66#1, %53#0 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %69 = addi %68#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %71 = addi %70#1, %68#0 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %73 = addi %72#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %75 = addi %74#1, %72#0 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %77 = addi %76#1, %74#0 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %79 = addi %78#1, %76#0 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %80 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %82 = addi %81, %62 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %84 = cmpi eq, %83#1, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %85:6 = fork [6] %84 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %85#5, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %86:2 = fork [2] %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %85#4, %78#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %87 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i3>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %85#0, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %89 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_20, %falseResult_21 = cond_br %85#3, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_22, %falseResult_23 = cond_br %85#2, %83#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink7"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %85#1, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %91 = mux %98#1 [%31#0, %86#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %98#2 [%31#1, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %98#3 [%33, %86#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %94 = mux %98#0 [%trueResult_8, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %97:2 = fork [2] %96 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %trueResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %98:4 = fork [4] %index_27 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %99 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <>
    %101:3 = fork [3] %100 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %102 = constant %101#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i3} : <>, <i3>
    %103 = cmpi ne, %97#1, %102 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %104:6 = fork [6] %103 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %105 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %104#1, %106 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink9"} : <i32>
    %107 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %104#2, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink10"} : <i32>
    %109 = constant %101#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %104#5, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink11"} : <i1>
    %110 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %104#0, %97#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink12"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %104#3, %101#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %111 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %104#4, %112 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %113 = mux %124#1 [%trueResult_28, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %124#2 [%trueResult_30, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %118 = mux %124#3 [%110, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = mux %124#0 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i3>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i3>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i3>
    %123 = extui %122#1 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %124:4 = fork [4] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %125 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %126 = constant %125 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %127 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %129 = addi %117#1, %128 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %130 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %132 = addi %131, %126 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i32>
    %134 = cmpi ne, %133#1, %123 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %135:5 = fork [5] %134 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %135#4, %117#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink14"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %135#3, %129 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %135#2, %133#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink15"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %135#0, %122#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink16"} : <i3>
    %136 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <>
    %trueResult_50, %falseResult_51 = cond_br %135#1, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %138 = mux %index_53 [%7, %falseResult_39, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_0, %falseResult_37, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %139 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer44"} : <>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer45"} : <>
    sink %140 {handshake.name = "sink17"} : <>
    %141 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %142, %0#1 : <i32>, <>
  }
}

