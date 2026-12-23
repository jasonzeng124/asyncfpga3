module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 6.250000e-02 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %19#1, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %21 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %19#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %19#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i2>
    %trueResult_12, %falseResult_13 = cond_br %19#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %19#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %23:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %25:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -4 : i32} : <>, <i32>
    %31 = subi %falseResult_15, %24 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %33 = addi %32#1, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %34 = shrui %33, %28#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = shli %34, %28#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %36 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %39 = mux %53#1 [%38#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %42:5 = fork [5] %41 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %43 = mux %53#2 [%38#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %53#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %47 = mux %53#0 [%23#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %48 = mux %53#4 [%32#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %52 = mux %53#5 [%35, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%25#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 90 : i32} : <>, <i32>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %65 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %66 = muli %65, %46#4 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %67 = xori %42#4, %60#3 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %68 = addi %66, %67 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %69 = addi %42#3, %57 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %70 = buffer %46#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %71 = muli %68, %70 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %72 = xori %69, %60#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %73 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %74 = addi %71, %73 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %75 = addi %42#2, %62 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %76 = buffer %46#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %77 = muli %74, %76 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %78 = xori %75, %60#1 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %79 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %80 = addi %77, %79 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %81 = addi %42#1, %64 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %82 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %83 = muli %80, %82 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %84 = xori %81, %60#0 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %85 = buffer %84, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %86 = addi %83, %85 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %87 = addi %42#0, %55 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %88 = buffer %87, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %90 = cmpi ne, %89#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %91:7 = fork [7] %90 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %91#6, %89#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %91#5, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %92 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %91#4, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %93 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i2>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i2>
    %trueResult_22, %falseResult_23 = cond_br %91#0, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i2>
    %trueResult_24, %falseResult_25 = cond_br %91#3, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %95 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %91#2, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %97 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_28, %falseResult_29 = cond_br %91#1, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %99 = constant %98 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %100 = addi %falseResult_27, %99 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %101:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %102 = mux %108#1 [%22#0, %101#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %108#2 [%22#1, %100] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %108#3 [%22#2, %101#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %108#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %108#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %108:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %109:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %110 = constant %109#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i2} : <>, <i2>
    %111 = cmpi ne, %107#1, %110 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %112:7 = fork [7] %111 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %112#1, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %112#2, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %113 = constant %109#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %112#6, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %114 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %112#3, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %112#0, %107#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink14"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %112#4, %109#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %112#5, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %115 = mux %129#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %119 = mux %129#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %120 = mux %129#3 [%114, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %121 = mux %129#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %124 = mux %129#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i2>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i2>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i2>
    %128 = extui %127#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %129:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %130 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %131 = constant %130 {handshake.bb = 6 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %133 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %134 = constant %133 {handshake.bb = 6 : ui32, handshake.name = "constant22", value = 90 : i32} : <>, <i32>
    %135 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %136 = muli %135, %123#1 {handshake.bb = 6 : ui32, handshake.name = "muli4"} : <i32>
    %137 = xori %118#1, %134 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %138 = addi %136, %137 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %139 = addi %118#0, %132#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %140 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %142 = addi %141, %132#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %144 = cmpi ne, %143#1, %128 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %145:6 = fork [6] %144 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %145#5, %139 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %145#4, %138 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %145#3, %143#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %146 = buffer %123#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %145#2, %146 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %145#0, %127#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_57 {handshake.name = "sink19"} : <i2>
    %147 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_58, %falseResult_59 = cond_br %145#1, %147 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %148 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %148, %0#1 : <i32>, <>
  }
}

