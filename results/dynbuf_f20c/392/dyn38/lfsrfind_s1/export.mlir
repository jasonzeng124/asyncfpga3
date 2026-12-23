module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %20#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %20#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %16 = mux %20#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %19 = extui %18#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = cmpi eq, %15#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %23 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %trueResult, %falseResult = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %24 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %22#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %22#0, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %22#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %25:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %27:2 = fork [2] %falseResult {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %29 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %30:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %31 = trunci %30#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %32 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %35:3 = fork [3] %34 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = constant %35#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %39 = shrui %30#1, %36 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = andi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %41 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %42 = cmpi eq, %40, %41 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %43 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %44 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %45 = select %42[%43, %44] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %47 = xori %39, %46 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %49 = addi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %50 = cmpi eq, %48#1, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %51:5 = fork [5] %50 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %51#2, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %51#4, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %51#0, %25#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %51#1, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %51#3, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %52:2 = fork [2] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %53 = extui %52#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %54:2 = fork [2] %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %55 = extui %54#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %56 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %57:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %59 = constant %63#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %64 = constant %63#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %67 = shrui %57#1, %64 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %68 = andi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %69 = constant %66#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %70 = cmpi eq, %68, %69 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %71 = constant %66#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %72 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %73 = select %70[%71, %72] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %74 = extui %73 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %75 = xori %67, %74 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %77 = addi %55, %56 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %78 = cmpi eq, %76#1, %53 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %79:5 = fork [5] %78 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %79#2, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %79#4, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %79#0, %52#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %79#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %79#3, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %80 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i16>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %82 = extui %81#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %83 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i8>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %85 = extui %84#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %86 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %87:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %89 = constant %94#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %90 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %92 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %94:2 = fork [2] %93 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %95 = constant %94#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %96 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %97:2 = fork [2] %96 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %98 = shrui %87#1, %95 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %99 = andi %88, %89 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %100 = constant %97#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %101 = cmpi eq, %99, %100 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %102 = constant %97#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %103 = constant %92 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %104 = select %101[%102, %103] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %105 = extui %104 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %106 = xori %98, %105 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %109 = addi %85, %86 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %110 = cmpi eq, %108#1, %82 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %111:5 = fork [5] %110 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %111#2, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %111#4, %90 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %111#0, %81#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %111#1, %84#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %111#3, %108#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %112 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %113 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %114:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %115 = trunci %114#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %116 = constant %121#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %117:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %121:2 = fork [2] %120 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %122 = constant %121#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %124:2 = fork [2] %123 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %125 = shrui %114#1, %122 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %126 = andi %115, %116 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %127 = constant %124#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %128 = cmpi eq, %126, %127 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %129 = constant %124#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %130 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %131 = select %128[%129, %130] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %132 = extui %131 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %133 = xori %125, %132 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %134 = addi %112, %113 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %135:2 = fork [2] %134 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %136 = trunci %135#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %137 = constant %117#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %138 = cmpi ult, %135#1, %137 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %139:5 = fork [5] %138 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %139#0, %136 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %139#2, %133 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %139#1, %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %139#3, %117#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %140 = constant %117#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %139#4, %140 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %141 = mux %index_47 [%24, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %142 = extui %141 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %142, %0#1 : <i32>, <>
  }
}

