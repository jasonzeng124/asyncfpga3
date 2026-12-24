module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 3.125000e-02 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %16 = buffer %7#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %17 = addi %16, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = cmpi ult, %17, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %22 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %24:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i3> to <i32>
    %26:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 3 : i32} : <>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -8 : i32} : <>, <i32>
    %32 = subi %falseResult_15, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = addi %34#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = shrui %35, %29#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = shli %36, %29#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %38 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %41 = mux %55#1 [%40#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %44:9 = fork [9] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = mux %55#2 [%40#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %55#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %48:9 = fork [9] %47 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %49 = mux %55#0 [%24#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %50 = mux %55#4 [%34#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %54 = mux %55#5 [%37, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%26#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 8 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 90 : i32} : <>, <i32>
    %70:8 = fork [8] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %75 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %76 = muli %75, %48#8 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %77 = xori %44#8, %70#7 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %78 = addi %76, %77 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %79 = addi %44#7, %67 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %80 = buffer %48#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %81 = muli %78, %80 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %82 = xori %79, %70#6 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %84 = addi %81, %83 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %85 = addi %44#6, %65 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %86 = buffer %48#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %87 = muli %84, %86 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %88 = xori %85, %70#5 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %90 = addi %87, %89 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %91 = addi %44#5, %72 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %92 = buffer %48#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %93 = muli %90, %92 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %94 = xori %91, %70#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %96 = addi %93, %95 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %97 = addi %44#4, %63 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %98 = buffer %48#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %99 = muli %96, %98 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i32>
    %100 = xori %97, %70#3 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %102 = addi %99, %101 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %103 = addi %44#3, %61 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %104 = buffer %48#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %105 = muli %102, %104 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %106 = xori %103, %70#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %108 = addi %105, %107 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %109 = addi %44#2, %59 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %110 = buffer %48#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %111 = muli %108, %110 {handshake.bb = 3 : ui32, handshake.name = "muli6"} : <i32>
    %112 = xori %109, %70#1 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %114 = addi %111, %113 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %115 = addi %44#1, %74 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %116 = buffer %48#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %117 = muli %114, %116 {handshake.bb = 3 : ui32, handshake.name = "muli7"} : <i32>
    %118 = xori %115, %70#0 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %120 = addi %117, %119 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %121 = addi %44#0, %57 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %124 = cmpi ne, %123#1, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %125:7 = fork [7] %124 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %125#6, %123#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %125#5, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %126 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %125#4, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %127 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %125#0, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %125#3, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %129 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %125#2, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %131 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_28, %falseResult_29 = cond_br %125#1, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %132 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %133 = constant %132 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %134 = addi %falseResult_27, %133 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %135:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %136 = mux %142#1 [%23#0, %135#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = mux %142#2 [%23#1, %134] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %142#3 [%23#2, %135#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %142#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %142#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %141:2 = fork [2] %140 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i3>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %142:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %143:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %144 = constant %143#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i3} : <>, <i3>
    %145 = cmpi ne, %141#1, %144 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %146:7 = fork [7] %145 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %146#1, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %146#2, %138 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %147 = constant %143#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %146#6, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %148 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %146#3, %139 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %146#0, %141#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink14"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %146#4, %143#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %146#5, %136 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %149 = mux %163#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %153 = mux %163#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %163#3 [%148, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %163#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %158 = mux %163#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i3>
    %161:2 = fork [2] %160 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i3>
    %162 = extui %161#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %163:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %164 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %165 = constant %164 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %167 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %168 = constant %167 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 90 : i32} : <>, <i32>
    %169 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %170 = muli %169, %157#1 {handshake.bb = 6 : ui32, handshake.name = "muli8"} : <i32>
    %171 = xori %152#1, %168 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %172 = addi %170, %171 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %173 = addi %152#0, %166#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %174 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %176 = addi %175, %166#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %178 = cmpi ne, %177#1, %162 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %179:6 = fork [6] %178 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %179#5, %173 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %179#4, %172 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %179#3, %177#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %180 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %179#2, %180 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %179#0, %161#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink19"} : <i3>
    %181 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <>
    %trueResult_58, %falseResult_59 = cond_br %179#1, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %182 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %182, %0#1 : <i32>, <>
  }
}

