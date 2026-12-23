module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %8 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %9 = cmpi ugt, %7#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer33"} : <i1>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer34"} : <i1>
    %12:4 = fork [4] %11 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %12#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %12#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %12#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %13 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %12#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %14 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %15 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i8>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %17 = extui %16#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %18 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %19 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %20 = constant %24#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %21 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %27 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %28 = constant %24#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %29 = cmpi ult, %26, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %32:6 = fork [6] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %33 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %32#4, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %34 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %35 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %32#1, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %36 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %32#3, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %37 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %38 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %32#5, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %32#2, %22#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %32#0, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %39 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i8>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %41:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %42 = extui %41#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %43:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %44 = subi %40, %42 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %45 = constant %43#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %47 = constant %43#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %49 = mux %65#2 [%46, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %65#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %53:5 = fork [5] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %54 = mux %65#4 [%48, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %58 = mux %65#1 [%41#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %59 = buffer %trueResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i9>
    %60 = mux %65#0 [%44, %59] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i9>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %64 = extsi %63#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%43#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %77 = shli %57#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %78 = xori %53#4, %77 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %79 = addi %57#0, %78 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %81 = cmpi ult, %80#2, %53#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %82 = shrui %53#2, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %83 = addi %80#1, %82 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %84 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %86 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %88 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %90 = select %87[%89, %85] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %92 = shrui %53#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %93 = xori %53#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %95:5 = fork [5] %94 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %96 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %97 = shli %91#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %98 = buffer %95#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %99 = xori %98, %97 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %100 = addi %91#0, %99 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %102 = buffer %95#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %103 = buffer %101#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %105 = cmpi ult, %104, %102 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %106 = shrui %95#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %107 = buffer %101#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %109 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %111 = addi %108, %110 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %112 = buffer %101#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %114 = select %105[%111, %113] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %115 = shrui %95#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %116 = xori %95#0, %115 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %117 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %118 = addi %117, %67 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %122 = cmpi ne, %121#1, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %123:6 = fork [6] %122 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %123#5, %121#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %124 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %123#4, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %123#3, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %125:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %126 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %123#1, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %123#0, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %128 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_28, %falseResult_29 = cond_br %123#2, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %130 = mux %136#1 [%34, %125#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %131 = mux %136#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %132 = mux %136#3 [%37, %125#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %133 = mux %136#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %134 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <>
    %result_30, %index_31 = control_merge [%134, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %135 = buffer %index_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i1>
    %136:4 = fork [4] %135 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %138 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %139 = cmpi ne, %133, %138 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i1>
    %142:4 = fork [4] %141 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %142#0, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %142#1, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %143 = buffer %result_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <>
    %trueResult_36, %falseResult_37 = cond_br %142#2, %143 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %142#3, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %144 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i64>
    %146:3 = fork [3] %145 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %147 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i64>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i64>
    %149:2 = fork [2] %148 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %151 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %152 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %153 = constant %152 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %154 = shli %149#1, %153 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %155 = xori %146#2, %154 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %156 = addi %149#0, %155 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i64>
    %158:3 = fork [3] %157 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %159 = cmpi ult, %158#2, %146#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %160 = shrui %146#0, %151 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %161 = addi %158#1, %160 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %162 = select %159[%161, %158#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i64>
    %164 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i64>
    %165 = mux %index_41 [%14, %164, %163] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i64>
    %167:2 = fork [2] %166 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_40, %index_41 = control_merge [%falseResult_3, %falseResult_37, %trueResult_36]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_40 {handshake.name = "sink14"} : <>
    %168 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %169 = constant %168 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %170 = shrui %167#1, %169 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %171 = xori %167#0, %170 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %172 = trunci %171 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %172, %0#1 : <i32>, <>
  }
}

