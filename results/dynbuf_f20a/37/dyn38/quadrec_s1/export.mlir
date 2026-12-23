module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6:6 = fork [6] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %6#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %8 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %6#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %11 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %12 = extui %11 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %13:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %15 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i3} : <>, <i3>
    %16:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = constant %16#4 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1150833019 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %23 = addi %13#2, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = andi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %25 = cmpi ult, %23, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:8 = fork [8] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %27 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %28 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %30 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %31 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %32 = extui %31 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %26#7, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %33 = constant %16#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %26#3, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %34 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %35 = extui %34 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %26#6, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %26#0, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_22, %falseResult_23 = cond_br %26#5, %16#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %26#4, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %36:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %38:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = constant %38#4 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1150833019 : i32} : <>, <i32>
    %40 = subi %falseResult_25, %37 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %41 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %43 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %44 = extsi %43 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %46 = constant %38#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %47 = extsi %46 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %49 = mux %68#1 [%42, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %68#2 [%45, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %54 = mux %68#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %68#4 [%48, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %59 = mux %68#5 [%39, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %63 = mux %68#0 [%36#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %64 = mux %68#6 [%40, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%38#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %68:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 8 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %73:8 = fork [8] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %74 = xori %58#1, %62#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %75 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %77 = addi %76, %74 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %78 = shrui %53#3, %73#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %79 = addi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %80:4 = fork [4] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %81 = xori %62#1, %53#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %82 = addi %58#0, %81 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %83 = shrui %80#3, %73#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %84 = addi %82, %83 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %86 = xori %53#1, %80#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %87 = addi %62#0, %86 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %88 = shrui %85#3, %73#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %89 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %90:4 = fork [4] %89 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %91 = xori %80#1, %85#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %92 = addi %53#0, %91 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %93 = shrui %90#3, %73#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %94 = addi %92, %93 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %95:4 = fork [4] %94 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %96 = xori %85#1, %90#2 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %97 = addi %80#0, %96 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %98 = shrui %95#3, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %99 = addi %97, %98 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %100:4 = fork [4] %99 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %101 = xori %90#1, %95#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %102 = addi %85#0, %101 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %103 = shrui %100#3, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %104 = addi %102, %103 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %106 = xori %95#1, %100#2 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %107 = addi %90#0, %106 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %108 = shrui %105#2, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %109 = addi %107, %108 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %111 = xori %100#1, %105#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %112 = addi %95#0, %111 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %113 = shrui %110#1, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %114 = addi %112, %113 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %115 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %116 = addi %115, %70 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %119 = cmpi ne, %118#1, %67#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %120:8 = fork [8] %119 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %120#7, %118#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %120#6, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %121:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %120#5, %100#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %122:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %120#4, %105#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %123:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %120#3, %110#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %124:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %125 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i3>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %120#0, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %120#2, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %127 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_40, %falseResult_41 = cond_br %120#1, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %128 = mux %138#1 [%29#0, %124#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %138#2 [%29#1, %122#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %138#3 [%29#2, %123#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %138#4 [%29#3, %121#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %138#5 [%32, %121#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %138#6 [%trueResult_14, %122#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = mux %138#7 [%35, %123#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %135 = mux %138#8 [%trueResult_18, %124#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %136 = mux %138#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i3>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %138:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %139:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %140 = constant %139#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i3} : <>, <i3>
    %141 = cmpi ne, %137#1, %140 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %142:11 = fork [11] %141 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %142#1, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %142#2, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %142#3, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %142#4, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %143 = constant %139#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %142#10, %143 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %144 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %142#0, %137#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink18"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %142#5, %139#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %142#6, %128 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %142#7, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %142#8, %129 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %142#9, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %145 = mux %164#1 [%trueResult_44, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %149 = mux %164#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %164#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %154 = mux %164#4 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %158 = mux %164#5 [%144, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %164#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i3>, <i3>] to <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i3>
    %161:2 = fork [2] %160 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i3>
    %162 = buffer %161#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i3>
    %163 = extui %162 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %164:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %165 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %166 = constant %165 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %168 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i32} : <>, <i32>
    %169 = xori %153#1, %157#1 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %170 = buffer %149, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %172 = addi %171, %169 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %173 = shrui %148#1, %168 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %174 = addi %172, %173 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %175 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %177 = addi %176, %166 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %178:2 = fork [2] %177 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %179 = cmpi ne, %178#1, %163 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %180:7 = fork [7] %179 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %180#6, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %180#5, %153#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %180#4, %157#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %180#3, %148#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %180#2, %178#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %181 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i3>
    %trueResult_78, %falseResult_79 = cond_br %180#0, %181 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink24"} : <i3>
    %182 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_80, %falseResult_81 = cond_br %180#1, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %183 = mux %187#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %184 = mux %187#1 [%9, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %185 = mux %187#2 [%falseResult, %falseResult_63, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %186 = mux %187#3 [%12, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %187:4 = fork [4] %index_83 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %188 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %189 = constant %188 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i32} : <>, <i32>
    %190 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %191 = constant %190 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %192 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %193 = constant %192 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %194 = shli %184, %191 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %195 = shli %183, %189 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %196 = xori %194, %195 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %197 = shli %186, %193 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %198 = xori %196, %197 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %199 = xori %198, %185 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %199, %0#2 : <i32>, <>
  }
}

