module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer69"} : <i1>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer70"} : <i1>
    %12:4 = fork [4] %11 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %12#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %12#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %12#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %13 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %12#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %14 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %15 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i8>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %17 = extui %16#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %18 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %19 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %20 = constant %24#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %21 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %27 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %28 = constant %24#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %29 = cmpi ult, %26, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %32:6 = fork [6] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %33 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %32#4, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %34 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %32#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %35 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %32#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %36 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %37 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i2>
    %trueResult_12, %falseResult_13 = cond_br %32#5, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %32#2, %22#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %32#0, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %38 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i8>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %40:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %41 = extui %40#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %42:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %43 = subi %39, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %44 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %46 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %48 = mux %60#2 [%45, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %60#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %52:5 = fork [5] %51 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %53 = mux %60#4 [%47, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %55 = mux %60#1 [%40#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %56 = mux %60#0 [%43, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %59 = extsi %58#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%42#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %65:4 = fork [4] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %68:4 = fork [4] %67 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %71:4 = fork [4] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %72 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %74 = shli %73, %71#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %75 = xori %52#4, %74 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %76 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %78 = addi %77, %75 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %81 = buffer %52#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %82 = cmpi ult, %80#2, %81 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %83 = shrui %52#2, %68#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %85 = addi %80#1, %84 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %86 = select %82[%85, %80#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %89 = shrui %52#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %90 = xori %52#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %91:5 = fork [5] %90 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %92 = buffer %71#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %93 = shli %88#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %94 = buffer %91#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %95 = xori %94, %93 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %96 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %98 = addi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %100 = buffer %91#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %101 = cmpi ult, %99#2, %100 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %102 = shrui %91#2, %68#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %104 = addi %99#1, %103 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %105 = select %101[%104, %99#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %109 = shrui %91#1, %65#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %110 = buffer %91#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %112 = xori %110, %111 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %114:5 = fork [5] %113 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %115 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %116 = shli %108#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %117 = xori %114#4, %116 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %118 = addi %108#0, %117 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %121 = cmpi ult, %120#2, %114#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %122 = buffer %68#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %123 = shrui %114#2, %122 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %125 = addi %120#1, %124 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %126 = buffer %120#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %127 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %129 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %130 = select %128[%129, %126] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %132:2 = fork [2] %131 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %133 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %134 = shrui %114#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %136 = xori %114#0, %135 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %138:5 = fork [5] %137 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %139 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %140 = shli %132#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %141 = xori %138#4, %140 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %143 = addi %132#0, %142 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %145:3 = fork [3] %144 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %146 = buffer %138#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %147 = cmpi ult, %145#2, %146 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %148 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %149 = shrui %138#2, %148 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i64>
    %151 = addi %145#1, %150 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %152 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %153 = select %152[%151, %145#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %154 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %155 = shrui %138#1, %154 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %156 = xori %138#0, %155 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %157 = addi %48, %62 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %161 = cmpi ne, %160#1, %59 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %164:6 = fork [6] %163 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %165 = buffer %160#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %164#5, %165 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %166 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %164#4, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %164#3, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %167:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %168 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %164#1, %169 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %170 = buffer %58#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i9>
    %trueResult_26, %falseResult_27 = cond_br %164#0, %170 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %171 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_28, %falseResult_29 = cond_br %164#2, %172 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %173 = mux %181#1 [%34, %167#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %174 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <i64>
    %175 = mux %181#2 [%174, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %176 = mux %181#3 [%36, %167#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %177 = mux %181#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %178:2 = fork [2] %177 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %179 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer77"} : <>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer78"} : <>
    %result_30, %index_31 = control_merge [%180, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %181:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %182:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %183 = constant %182#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %184 = cmpi ne, %178#1, %183 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer80"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <i1>
    %187:6 = fork [6] %186 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %187#1, %175 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %187#2, %176 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %188 = constant %182#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %187#5, %188 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %189 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %187#0, %178#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %187#3, %182#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %187#4, %173 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %190 = mux %204#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i64>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i64>
    %193:5 = fork [5] %192 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %194 = mux %204#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i64>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i64>
    %197:2 = fork [2] %196 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %198 = mux %204#3 [%189, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = mux %204#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i2>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i2>
    %202:2 = fork [2] %201 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %203 = extui %202#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %204:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %205 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %206 = constant %205 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %207 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %208 = constant %207 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %209 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %210 = constant %209 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %211 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %212 = constant %211 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %213 = shli %197#1, %212 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %214 = xori %193#4, %213 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %215 = addi %197#0, %214 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i64>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i64>
    %218:3 = fork [3] %217 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %219 = buffer %193#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i64>
    %220 = cmpi ult, %218#2, %219 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %221 = buffer %193#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i64>
    %222 = shrui %221, %210 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %223 = addi %218#1, %222 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %224 = select %220[%223, %218#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %225 = shrui %193#1, %208 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %226 = xori %193#0, %225 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %227 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %228 = addi %227, %206 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %232 = cmpi ne, %231#1, %203 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %233:5 = fork [5] %232 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %234 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i64>
    %trueResult_46, %falseResult_47 = cond_br %233#4, %234 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %233#3, %224 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %233#2, %231#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %233#0, %202#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %235 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <>
    %trueResult_54, %falseResult_55 = cond_br %233#1, %236 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %237 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i64>
    %238 = mux %index_57 [%14, %237, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i64>
    %240:2 = fork [2] %239 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %241 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %242 = constant %241 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %243 = shrui %240#1, %242 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %244 = xori %240#0, %243 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %245 = trunci %244 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %245, %0#1 : <i32>, <>
  }
}

