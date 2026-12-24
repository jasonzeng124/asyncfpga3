module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32], "1" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %18 = addi %9#1, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %21 = trunci %20#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %22 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %23 = addi %9#0, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %24 = andi %21, %22 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %25 = cmpi ult, %23, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %28 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %29 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %31 = constant %10#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#2, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %32 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %27#0, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %27#4, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %27#3, %20#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %33:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i3>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %35:3 = fork [3] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %36 = subi %falseResult_13, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %42 = mux %51#1 [%39#0, %falseResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %51#2 [%41, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = mux %51#3 [%39#1, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %51#0 [%33#0, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %47 = mux %51#4 [%36, %falseResult_25] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%35#2, %falseResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %51:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %54 = addi %44#1, %42 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %56 = addi %55#1, %44#0 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %58 = addi %57#1, %55#0 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %61 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %62 = addi %60#1, %61 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %64 = addi %63#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %66 = addi %65#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %68 = addi %67#1, %65#0 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %72 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %74 = addi %71#1, %73 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %75 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %77 = addi %76, %53 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %79 = cmpi eq, %78#1, %50#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %80:6 = fork [6] %79 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %80#5, %74 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %81:2 = fork [2] %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %80#4, %71#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %82 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %80#0, %83 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %84 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_20, %falseResult_21 = cond_br %80#3, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_22, %falseResult_23 = cond_br %80#2, %78#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink7"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %80#1, %50#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %86 = mux %92#1 [%30#0, %81#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %87 = mux %92#2 [%30#1, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %88 = mux %92#3 [%32, %81#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = mux %92#0 [%trueResult_8, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %90:2 = fork [2] %89 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i3>
    %91 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <>
    %result_26, %index_27 = control_merge [%91, %trueResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %92:4 = fork [4] %index_27 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %93:3 = fork [3] %result_26 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %94 = constant %93#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i3} : <>, <i3>
    %95 = cmpi ne, %90#1, %94 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %96:6 = fork [6] %95 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %96#1, %87 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %96#2, %88 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink10"} : <i32>
    %97 = constant %93#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %96#5, %97 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink11"} : <i1>
    %98 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %96#0, %90#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink12"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %96#3, %93#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %96#4, %86 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %99 = mux %110#1 [%trueResult_28, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %100 = mux %110#2 [%trueResult_30, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer1"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer2"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %104 = mux %110#3 [%98, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %110#0 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <i3>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <i3>
    %108:2 = fork [2] %107 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i3>
    %109 = extui %108#1 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %110:4 = fork [4] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %111 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %112 = constant %111 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %113 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer0"} : <i32>
    %114 = addi %103#1, %113 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %115 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer3"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer4"} : <i32>
    %117 = addi %116, %112 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i32>
    %119 = cmpi ne, %118#1, %109 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %120:5 = fork [5] %119 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %120#4, %103#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink14"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %120#3, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %120#2, %118#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink15"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %120#0, %108#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink16"} : <i3>
    %121 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer7"} : <>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_50, %falseResult_51 = cond_br %120#1, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %123 = mux %index_53 [%7, %falseResult_39, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_0, %falseResult_37, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink17"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %123, %0#1 : <i32>, <>
  }
}

