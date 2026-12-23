module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %22#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %22#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %17 = mux %22#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %16#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %24#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %27 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %29:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %31:2 = fork [2] %falseResult {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %33 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %34:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %35 = trunci %34#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %36 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39:3 = fork [3] %38 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = constant %39#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %43 = shrui %34#1, %40 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = andi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %46 = cmpi eq, %44, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %48 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %49 = select %46[%47, %48] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %51 = xori %43, %50 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %54 = cmpi eq, %52#1, %30 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %55:5 = fork [5] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %55#2, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %55#4, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %55#0, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %55#1, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %55#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %56 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i16>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %58 = extui %57#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %59 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i8>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %61 = extui %60#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %62 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %63:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = trunci %63#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %65 = constant %70#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %66 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %71 = constant %70#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %74 = shrui %63#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %75 = andi %64, %65 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %76 = constant %73#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %77 = cmpi eq, %75, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %78 = constant %73#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %79 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %80 = select %77[%78, %79] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %81 = extui %80 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %82 = xori %74, %81 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %85 = addi %61, %62 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %86 = cmpi eq, %84#1, %58 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %87:5 = fork [5] %86 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %87#2, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %87#4, %66 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %87#0, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %87#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %87#3, %84#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %88:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %89 = extui %88#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %90:2 = fork [2] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %91 = extui %90#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %92 = constant %96 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %93:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %94 = trunci %93#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %95 = constant %99#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %96 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %100 = constant %99#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %102:2 = fork [2] %101 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %103 = shrui %93#1, %100 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %104 = andi %94, %95 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %105 = constant %102#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %106 = cmpi eq, %104, %105 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %107 = constant %102#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %108 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %109 = select %106[%107, %108] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %110 = extui %109 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %111 = xori %103, %110 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %113 = addi %91, %92 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %114 = cmpi eq, %112#1, %89 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %115:5 = fork [5] %114 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %115#2, %113 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %115#4, %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %115#0, %88#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %115#1, %90#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %115#3, %112#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %116 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %117 = constant %122 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %118:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %119 = trunci %118#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %120 = constant %125#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %121:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %122 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %124 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %126 = constant %125#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %127 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %128:2 = fork [2] %127 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %129 = shrui %118#1, %126 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %130 = andi %119, %120 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %131 = constant %128#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %132 = cmpi eq, %130, %131 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %133 = constant %128#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %134 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %135 = select %132[%133, %134] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %136 = extui %135 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %137 = xori %129, %136 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %138 = addi %116, %117 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %139:2 = fork [2] %138 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %140 = trunci %139#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %141 = constant %121#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %142 = cmpi ult, %139#1, %141 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %143:5 = fork [5] %142 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %143#0, %140 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %143#2, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %143#1, %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %143#3, %121#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %144 = constant %121#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %143#4, %144 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %145 = mux %index_47 [%27, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %146 = extui %145 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %146, %0#1 : <i32>, <>
  }
}

