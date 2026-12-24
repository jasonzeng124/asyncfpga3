module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = trunci %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "trunci0"} : <i32> to <i16>
    %2 = constant %6#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i16} : <>, <i16>
    %3 = trunci %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "trunci1"} : <i32> to <i16>
    %4 = constant %6#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1 : i16} : <>, <i16>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %6:2 = fork [2] %5 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <>
    %7 = andi %1, %2 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i16>
    %8 = andi %3, %4 {handshake.bb = 0 : ui32, handshake.name = "andi1"} : <i16>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %11 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i16> to <i32>
    %12 = mux %18#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %18#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %15 = mux %18#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %17 = extui %16#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = cmpi eq, %14#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %20#1, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %21 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %20#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %20#0, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %20#2, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %22:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %24:2 = fork [2] %falseResult {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %26 = constant %32#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %29 = constant %32#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32:3 = fork [3] %31 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %33 = constant %32#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %36 = shrui %27#1, %33 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = andi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %38 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %39 = cmpi eq, %37, %38 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %40 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %41 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %42 = select %39[%40, %41] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %44 = xori %36, %43 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %46 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %47 = cmpi eq, %45#1, %23 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %48:5 = fork [5] %47 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %48#2, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %48#4, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %48#0, %22#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %48#1, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %48#3, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %49 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i16>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i16>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %52 = extui %51#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %53 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i8>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i8>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %56 = extui %55#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %57 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %58 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %61 = trunci %60#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %62 = constant %66#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %67 = constant %66#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %70 = shrui %60#1, %67 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %71 = andi %61, %62 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %72 = constant %69#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %73 = cmpi eq, %71, %72 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %74 = constant %69#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %75 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %76 = select %73[%74, %75] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %77 = extui %76 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %78 = xori %70, %77 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %80 = addi %56, %57 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %81 = cmpi eq, %79#1, %52 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %82:5 = fork [5] %81 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %82#2, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %83 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_18, %falseResult_19 = cond_br %82#4, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %82#0, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %82#1, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %82#3, %79#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %85:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %86 = extui %85#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %87:2 = fork [2] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %88 = extui %87#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %89 = constant %93 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %90:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %91 = trunci %90#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %92 = constant %96#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %94 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %95 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %96:2 = fork [2] %95 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %97 = constant %96#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %100 = shrui %90#1, %97 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %101 = andi %91, %92 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %102 = constant %99#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %103 = cmpi eq, %101, %102 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %104 = constant %99#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %105 = constant %94 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %106 = select %103[%104, %105] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %107 = extui %106 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %108 = xori %100, %107 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %110 = addi %88, %89 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %111 = cmpi eq, %109#1, %86 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %112:5 = fork [5] %111 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %112#2, %110 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %112#4, %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %112#0, %85#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %112#1, %87#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %112#3, %109#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %113 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %114 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %115:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %117 = constant %122#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %118:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %121 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %123 = constant %122#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %124 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %126 = shrui %115#1, %123 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %127 = andi %116, %117 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %128 = constant %125#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %129 = cmpi eq, %127, %128 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %130 = constant %125#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %131 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %132 = select %129[%130, %131] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %133 = extui %132 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %134 = xori %126, %133 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %135 = addi %113, %114 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %136:2 = fork [2] %135 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %137 = trunci %136#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %138 = constant %118#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %139 = cmpi ult, %136#1, %138 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %140:5 = fork [5] %139 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %140#0, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %140#2, %134 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %140#1, %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %140#3, %118#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %141 = constant %118#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %140#4, %141 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %142 = mux %index_47 [%21, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %143 = extui %142 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %143, %0#1 : <i32>, <>
  }
}

