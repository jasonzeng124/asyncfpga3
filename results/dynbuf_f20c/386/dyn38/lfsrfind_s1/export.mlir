module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.058823528999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %16#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %25#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %29 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_0, %falseResult_1 = cond_br %25#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %30 = buffer %20#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %25#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %31 = buffer %16#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %25#2, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %32 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i16>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %35:2 = fork [2] %falseResult {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %36 = buffer %35#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i8>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %38 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %40:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %41 = trunci %40#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %42 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %43 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %46:3 = fork [3] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %47 = constant %46#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %50 = shrui %40#1, %47 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = andi %41, %42 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %52 = constant %49#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %53 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i1>
    %54 = cmpi eq, %53, %52 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %55 = constant %49#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %56 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %57 = select %54[%55, %56] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %58 = extui %57 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %59 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %60 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %61 = xori %59, %60 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %63 = addi %37, %39 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %64 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %65 = cmpi eq, %64, %34 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %67:5 = fork [5] %66 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %68 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i9>
    %trueResult_6, %falseResult_7 = cond_br %67#2, %68 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %67#4, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %69 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %67#0, %69 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %70 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i8>
    %trueResult_12, %falseResult_13 = cond_br %67#1, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %71 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %67#3, %71 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %72 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i16>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %74 = extui %73#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %75 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i8>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %77 = extui %76#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %78 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %79 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %82 = constant %86#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %87 = constant %86#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %90 = shrui %80#1, %87 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %91 = andi %81, %82 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %92 = constant %89#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %93 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %94 = cmpi eq, %93, %92 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %95 = constant %89#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %96 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %97 = select %94[%95, %96] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i16>
    %99 = extui %98 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %100 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %101 = xori %100, %99 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %103 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i9>
    %104 = addi %103, %78 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %105 = buffer %102#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %106 = cmpi eq, %105, %74 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %107:5 = fork [5] %106 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %107#2, %104 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %108 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %109 = buffer %107#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %109, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %107#0, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %110 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i8>
    %trueResult_22, %falseResult_23 = cond_br %107#1, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %111 = buffer %102#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %107#3, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %112 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i16>
    %113:2 = fork [2] %112 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %114 = extui %113#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %115 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i8>
    %116:2 = fork [2] %115 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %117 = extui %116#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %118 = constant %123 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %119 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %121 = trunci %120#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %122 = constant %126#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %123 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %124 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %125 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %126:2 = fork [2] %125 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %127 = constant %126#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %128 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %129:2 = fork [2] %128 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %130 = shrui %120#1, %127 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %131 = andi %121, %122 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %132 = constant %129#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i1>
    %134 = cmpi eq, %133, %132 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %135 = constant %129#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %136 = constant %124 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %137 = select %134[%135, %136] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %138 = extui %137 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %139 = buffer %130, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %140 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %141 = xori %139, %140 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %143 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i9>
    %144 = addi %143, %118 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %145 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %146 = buffer %142#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %147 = cmpi eq, %146, %145 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i1>
    %149:5 = fork [5] %148 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %149#2, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %149#4, %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %150 = buffer %113#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i16>
    %trueResult_30, %falseResult_31 = cond_br %149#0, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %151 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i8>
    %trueResult_32, %falseResult_33 = cond_br %149#1, %151 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %152 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %149#3, %152 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %153 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %154 = constant %160 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %155 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %157 = trunci %156#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %158 = constant %163#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %159:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %160 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %161 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %162 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %164 = constant %163#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %165 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %167 = shrui %156#1, %164 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %168 = andi %157, %158 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %169 = constant %166#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %170 = cmpi eq, %168, %169 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %171 = constant %166#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %172 = constant %161 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %173 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i1>
    %174 = select %173[%171, %172] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i16>
    %176 = extui %175 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %177 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %178 = xori %177, %176 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %179 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i9>
    %180 = addi %179, %154 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i9>
    %182:2 = fork [2] %181 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %183 = trunci %182#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %184 = buffer %159#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <>
    %185 = constant %184 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %186 = cmpi ult, %182#1, %185 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i1>
    %188:5 = fork [5] %187 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %189 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i8>
    %trueResult_36, %falseResult_37 = cond_br %188#0, %189 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %188#2, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %190 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %188#1, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %191 = buffer %159#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <>
    %trueResult_42, %falseResult_43 = cond_br %188#3, %191 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %192 = buffer %159#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <>
    %193 = constant %192 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %188#4, %193 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %194 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i9>
    %195 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i9>
    %196 = mux %index_47 [%28, %trueResult_6, %194, %195, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %197 = extui %196 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %197, %0#1 : <i32>, <>
  }
}

