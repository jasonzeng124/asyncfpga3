module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i8>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %9 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %10 = cmpi ugt, %8#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer1"} : <i1>
    %12:4 = fork [4] %11 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %12#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %12#0, %8#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %12#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %13 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %12#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %14 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %15:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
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
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %28#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %31 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %28#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %32 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %28#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %28#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %28#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %33 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %34:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %35 = extui %34#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %36:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %37 = subi %33, %35 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %38 = constant %36#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %40 = constant %36#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %42 = mux %58#2 [%39, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %58#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %47 = mux %58#4 [%41, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %51 = mux %58#1 [%34#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %52 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i9>
    %53 = mux %58#0 [%52, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i9>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i9>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %57 = extsi %56#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%36#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %70 = shli %50#1, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %71 = xori %46#4, %70 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %72 = addi %50#0, %71 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %73:3 = fork [3] %72 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %74 = cmpi ult, %73#2, %46#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %75 = shrui %46#2, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %76 = addi %73#1, %75 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %77 = select %74[%76, %73#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %79 = shrui %46#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %80 = xori %46#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %81:5 = fork [5] %80 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %82 = shli %78#1, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %83 = xori %81#4, %82 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %84 = buffer %78#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %86 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %88 = buffer %81#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %89 = cmpi ult, %87#2, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %90 = shrui %81#2, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %91 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %92 = addi %87#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %93 = select %89[%92, %87#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %94 = shrui %81#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %95 = xori %81#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %96 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %97 = addi %96, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %100 = cmpi ne, %99#1, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %101:6 = fork [6] %100 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %101#5, %99#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %102 = buffer %95, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %101#4, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %101#3, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %103:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %104 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %101#1, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %101#0, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %106 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_28, %falseResult_29 = cond_br %101#2, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %107 = mux %111#1 [%30, %103#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %108 = mux %111#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %109 = mux %111#3 [%32, %103#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %110 = mux %111#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %111:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %112 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %113 = constant %112 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %114 = cmpi ne, %110, %113 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %115:4 = fork [4] %114 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %115#0, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %115#1, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %115#2, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %115#3, %107 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %116 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i64>
    %117:3 = fork [3] %116 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %118 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i64>
    %119:2 = fork [2] %118 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %122 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %123 = constant %122 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %124 = shli %119#1, %123 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %125 = xori %117#2, %124 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %126 = addi %119#0, %125 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %127:3 = fork [3] %126 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %128 = cmpi ult, %127#2, %117#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %129 = shrui %117#0, %121 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %130 = addi %127#1, %129 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %131 = select %128[%130, %127#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %132 = mux %index_41 [%14, %falseResult_39, %131] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i64>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %135 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %136 = constant %135 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %137 = shrui %134#1, %136 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %138 = xori %134#0, %137 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %139 = trunci %138 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %139, %0#1 : <i32>, <>
  }
}

