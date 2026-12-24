module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %10#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %10#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %10#3, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %13 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %15 = extui %14#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %16 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %17 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %18 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %19:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %24 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %25 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %26 = cmpi ult, %23, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %28 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %27#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %30 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %27#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %31 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %27#5, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %19#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %32 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %33:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %34 = extui %33#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %35:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = subi %32, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %37 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %39 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %41 = mux %58#2 [%38, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %43 = buffer %58#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i1>
    %44 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %45 = mux %43 [%42, %44] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %47:5 = fork [5] %46 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %48 = mux %58#4 [%40, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %52 = mux %58#1 [%33#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %53 = mux %58#0 [%36, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i9>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %57 = extsi %56#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%35#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %70 = shli %51#1, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %71 = xori %47#4, %70 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %72 = addi %51#0, %71 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %73:3 = fork [3] %72 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %74 = cmpi ult, %73#2, %47#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %75 = shrui %47#2, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %76 = addi %73#1, %75 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %77 = select %74[%76, %73#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %80 = shrui %47#1, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %81 = xori %47#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %82:5 = fork [5] %81 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %83 = buffer %69#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %84 = shli %79#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %85 = buffer %82#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %86 = xori %85, %84 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %87 = addi %79#0, %86 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %89 = buffer %82#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %90 = cmpi ult, %88#2, %89 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %91 = buffer %66#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %92 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %93 = shrui %92, %91 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %94 = buffer %88#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %95 = addi %94, %93 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %96 = select %90[%95, %88#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %98 = shrui %82#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %99 = xori %82#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %100:5 = fork [5] %99 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %101 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %102 = shli %97#1, %101 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %103 = buffer %100#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %105 = xori %103, %104 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %106 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %107 = addi %106, %105 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %108:3 = fork [3] %107 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %109 = buffer %100#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %110 = cmpi ult, %108#2, %109 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %111 = buffer %100#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %112 = shrui %111, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i64>
    %114 = addi %108#1, %113 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %115 = select %110[%114, %108#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %117 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %118 = shrui %100#1, %117 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %119 = xori %100#0, %118 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %121:5 = fork [5] %120 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %122 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %123 = buffer %116#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %124 = shli %123, %122 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %125 = xori %121#4, %124 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %126 = buffer %116#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i64>
    %127 = addi %126, %125 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %129 = cmpi ult, %128#2, %121#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %130 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %131 = shrui %121#2, %130 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %132 = addi %128#1, %131 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %133 = select %129[%132, %128#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %134 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %135 = shrui %121#1, %134 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %136 = xori %121#0, %135 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %137 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %139 = addi %138, %60 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %141 = cmpi ne, %140#1, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %142:6 = fork [6] %141 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %142#5, %140#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %142#4, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %142#3, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %143 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i64>
    %144:2 = fork [2] %143 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %145 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %142#1, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %142#0, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %147 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_28, %falseResult_29 = cond_br %142#2, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %148 = mux %153#1 [%29, %144#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %149 = mux %153#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %150 = mux %153#3 [%31, %144#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %151 = mux %153#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %152:2 = fork [2] %151 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %153:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %154:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %155 = constant %154#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %156 = cmpi ne, %152#1, %155 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %157:6 = fork [6] %156 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %157#1, %149 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %157#2, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %158 = constant %154#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %157#5, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %159 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i1>
    %160 = extui %159 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %157#0, %152#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %157#3, %154#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %157#4, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %161 = mux %175#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i64>
    %164:5 = fork [5] %163 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %165 = mux %175#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i64>
    %167:2 = fork [2] %166 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %168 = buffer %175#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i1>
    %169 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %170 = mux %168 [%160, %169] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = mux %175#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i2>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %174 = extui %173#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %175:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %176 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %177 = constant %176 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %178 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %179 = constant %178 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %180 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %181 = constant %180 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %182 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %183 = constant %182 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %184 = shli %167#1, %183 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i64>
    %186 = xori %164#4, %185 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %187 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i64>
    %188 = addi %187, %186 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %189:3 = fork [3] %188 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %190 = cmpi ult, %189#2, %164#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %191 = shrui %164#2, %181 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %192 = addi %189#1, %191 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %193 = select %190[%192, %189#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %194 = shrui %164#1, %179 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %195 = xori %164#0, %194 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %196 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %197 = addi %196, %177 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %199 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %200 = cmpi ne, %198#1, %199 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %201:5 = fork [5] %200 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %201#4, %195 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %201#3, %193 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %201#2, %198#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %202 = buffer %173#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i2>
    %trueResult_52, %falseResult_53 = cond_br %201#0, %202 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %203 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_54, %falseResult_55 = cond_br %201#1, %203 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %204 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i64>
    %205 = mux %index_57 [%12, %falseResult_43, %204] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %206:2 = fork [2] %205 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %208 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %209 = shrui %206#1, %208 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %210 = xori %206#0, %209 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %211 = trunci %210 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %211, %0#1 : <i32>, <>
  }
}

