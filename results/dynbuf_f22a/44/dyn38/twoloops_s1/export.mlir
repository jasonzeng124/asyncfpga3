module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer273"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer274"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %8 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer275"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer276"} : <i32>
    %10 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer279"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer280"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer287"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer288"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %16 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %17 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer281"} : <>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer282"} : <>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer289"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %26 = addi %14#2, %25 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %28 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer290"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer291"} : <i32>
    %30 = cmpi ult, %29, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer294"} : <i1>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer295"} : <i1>
    %33:5 = fork [5] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %34 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %33#1, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %35 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer296"} : <i1>
    %36 = extui %35 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer297"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %39 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer285"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer286"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %33#4, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %41 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer292"} : <i3>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer293"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %33#0, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %33#3, %20#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %33#2, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %43 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer300"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer301"} : <i32>
    %45 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer309"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer310"} : <i32>
    %47 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer304"} : <i3>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer305"} : <i3>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %50 = buffer %49#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer313"} : <i3>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %52 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer308"} : <>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %59 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer311"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer312"} : <i32>
    %61 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer314"} : <i32>
    %62 = subi %60, %61 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer315"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %65 = buffer %64#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer316"} : <i32>
    %66 = addi %65, %58 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer317"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer318"} : <i32>
    %69 = shrui %68, %56#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer319"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer320"} : <i32>
    %72 = shli %71, %56#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %73 = constant %53#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %74 = extui %73 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %75 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer224"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer225"} : <i32>
    %77 = mux %102#1 [%44, %76] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %81 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer226"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer227"} : <i32>
    %83 = mux %102#2 [%74, %82] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer130"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i32>
    %86:9 = fork [9] %85 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %87 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer228"} : <i3>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer229"} : <i3>
    %89 = mux %102#0 [%49#0, %88] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %90 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer230"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer231"} : <i32>
    %92 = mux %102#3 [%64#0, %91] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer135"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer136"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %96 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer232"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer233"} : <i32>
    %98 = mux %102#4 [%72, %97] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %99 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer234"} : <>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer235"} : <>
    %result, %index = control_merge [%53#1, %100]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %101 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer141"} : <i1>
    %102:5 = fork [5] %101 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %107 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %108 = constant %107 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %109 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %110 = constant %109 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %111 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %112 = constant %111 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %113 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %114 = constant %113 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %115 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %116 = constant %115 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %117 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %118 = constant %117 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %119:9 = fork [9] %118 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %120 = shli %80#1, %119#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %121 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer129"} : <i32>
    %122 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <i32>
    %124 = xori %121, %123 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %125 = buffer %86#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i32>
    %126 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i32>
    %128 = addi %127, %125 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer153"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer154"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %132 = addi %86#7, %114 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %133 = buffer %119#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <i32>
    %134 = shli %131#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %135 = buffer %131#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer155"} : <i32>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer158"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer159"} : <i32>
    %138 = xori %135, %137 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %139 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer156"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer157"} : <i32>
    %141 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer160"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer161"} : <i32>
    %143 = addi %142, %140 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer162"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer163"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %147 = addi %86#6, %112 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %148 = buffer %119#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i32>
    %149 = shli %146#1, %148 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %150 = buffer %146#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer164"} : <i32>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer167"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer168"} : <i32>
    %153 = xori %150, %152 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %154 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer165"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer166"} : <i32>
    %156 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer169"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer170"} : <i32>
    %158 = addi %157, %155 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer171"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer172"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %162 = addi %86#5, %116 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %163 = buffer %119#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i32>
    %164 = shli %161#1, %163 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %165 = buffer %161#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer173"} : <i32>
    %166 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer176"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer177"} : <i32>
    %168 = xori %165, %167 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %169 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer174"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer175"} : <i32>
    %171 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer178"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer179"} : <i32>
    %173 = addi %172, %170 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer180"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer181"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %177 = addi %86#4, %110 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %178 = buffer %119#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i32>
    %179 = shli %176#1, %178 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %180 = buffer %176#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer182"} : <i32>
    %181 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer185"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer186"} : <i32>
    %183 = xori %180, %182 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %184 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer183"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer184"} : <i32>
    %186 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer187"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer188"} : <i32>
    %188 = addi %187, %185 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer189"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer190"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %192 = addi %86#3, %108 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %193 = buffer %119#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer144"} : <i32>
    %194 = shli %191#1, %193 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %195 = buffer %191#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer191"} : <i32>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer194"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer195"} : <i32>
    %198 = xori %195, %197 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %199 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer192"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer193"} : <i32>
    %201 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer196"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer197"} : <i32>
    %203 = addi %202, %200 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer198"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer199"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %207 = addi %86#2, %106 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %208 = buffer %119#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer143"} : <i32>
    %209 = shli %206#1, %208 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %210 = buffer %206#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer200"} : <i32>
    %211 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer203"} : <i32>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer204"} : <i32>
    %213 = xori %210, %212 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %214 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer201"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer202"} : <i32>
    %216 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer205"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer206"} : <i32>
    %218 = addi %217, %215 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer207"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer208"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %222 = addi %86#1, %119#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %223 = buffer %119#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer142"} : <i32>
    %224 = shli %221#1, %223 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %225 = buffer %221#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer209"} : <i32>
    %226 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer212"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer213"} : <i32>
    %228 = xori %225, %227 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %229 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer210"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer211"} : <i32>
    %231 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer214"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer215"} : <i32>
    %233 = addi %232, %230 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %234 = addi %86#0, %104 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer218"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer219"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %238 = cmpi ne, %237#1, %95#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer221"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer222"} : <i1>
    %241:6 = fork [6] %240 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %242 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer216"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer217"} : <i32>
    %244 = buffer %241#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer223"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %244, %243 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %245 = buffer %237#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer220"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %241#4, %245 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %246 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <i3>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer134"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %241#0, %247 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %248 = buffer %95#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer137"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %241#3, %248 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %249 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer138"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer139"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %241#2, %250 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %251 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer140"} : <>
    %trueResult_24, %falseResult_25 = cond_br %241#1, %251 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %252 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %253 = constant %252 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %254 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer321"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer322"} : <i32>
    %256 = addi %255, %253 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %257 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer324"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer325"} : <i32>
    %259:2 = fork [2] %258 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %260 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer323"} : <i32>
    %261 = mux %279#1 [%38#0, %259#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %262 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer298"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer299"} : <i32>
    %264 = mux %279#2 [%263, %259#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %265 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer326"} : <i32>
    %266 = mux %279#3 [%38#1, %265] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %267 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer302"} : <i3>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer303"} : <i3>
    %269 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer327"} : <i3>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer328"} : <i3>
    %271 = mux %279#0 [%268, %270] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer336"} : <i3>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer337"} : <i3>
    %274:2 = fork [2] %273 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %275 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer306"} : <>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer307"} : <>
    %277 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer329"} : <>
    %result_26, %index_27 = control_merge [%276, %277]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %278 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer339"} : <i1>
    %279:4 = fork [4] %278 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %280 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer338"} : <>
    %281:3 = fork [3] %280 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %282 = constant %281#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %283 = cmpi ne, %274#1, %282 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer340"} : <i1>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer341"} : <i1>
    %286:6 = fork [6] %285 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %287 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer332"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer333"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %286#1, %288 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %289 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer334"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer335"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %286#2, %290 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %291 = constant %281#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %286#5, %291 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %292 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %286#0, %274#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %286#3, %281#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %293 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer330"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer331"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %286#4, %294 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %295 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer263"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer264"} : <i32>
    %297 = mux %320#1 [%trueResult_28, %296] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer236"} : <i32>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer237"} : <i32>
    %300:2 = fork [2] %299 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %301 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer265"} : <i32>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer266"} : <i32>
    %303 = mux %320#2 [%trueResult_30, %302] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer239"} : <i32>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer240"} : <i32>
    %306:2 = fork [2] %305 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %307 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer267"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer268"} : <i32>
    %309 = mux %320#3 [%292, %308] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %310 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer269"} : <i3>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer270"} : <i3>
    %312 = mux %320#0 [%trueResult_34, %311] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer244"} : <i3>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer245"} : <i3>
    %315:2 = fork [2] %314 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %316 = extui %315#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %317 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer271"} : <>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer272"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %318]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %319 = buffer %index_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer248"} : <i1>
    %320:4 = fork [4] %319 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %321 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %322 = constant %321 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %323:2 = fork [2] %322 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %324 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %325 = constant %324 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %326 = shli %300#1, %325 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %327 = buffer %300#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer238"} : <i32>
    %328 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer249"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer250"} : <i32>
    %330 = xori %327, %329 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %331 = buffer %306#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer241"} : <i32>
    %332 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer251"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer252"} : <i32>
    %334 = addi %333, %331 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %335 = addi %306#0, %323#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %336 = buffer %309, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer242"} : <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer243"} : <i32>
    %338 = addi %337, %323#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer257"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer258"} : <i32>
    %341:2 = fork [2] %340 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %342 = cmpi ne, %341#1, %316 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer260"} : <i1>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer261"} : <i1>
    %345:5 = fork [5] %344 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %346 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer253"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer254"} : <i32>
    %348 = buffer %345#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer262"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %348, %347 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %349 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer255"} : <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer256"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %345#3, %350 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %351 = buffer %341#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer259"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %345#2, %351 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %352 = buffer %315#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer246"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %345#0, %352 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %353 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer247"} : <>
    %trueResult_50, %falseResult_51 = cond_br %345#1, %353 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %354 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer277"} : <i32>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer278"} : <i32>
    %356 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer344"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer345"} : <i32>
    %358 = buffer %index_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer349"} : <i2>
    %359 = mux %358 [%355, %357, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer346"} : <i32>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer347"} : <i32>
    %362:2 = fork [2] %361 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %363 = trunci %362#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %364 = constant %369 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %365 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer283"} : <>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer284"} : <>
    %367 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer342"} : <>
    %368 = buffer %367, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer343"} : <>
    %result_52, %index_53 = control_merge [%366, %368, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %369 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %370 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %371 = andi %363, %364 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %372 = buffer %371, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer350"} : <i8>
    %373 = buffer %372, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer351"} : <i8>
    %374:2 = fork [2] %373 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %375 = constant %370 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %376 = cmpi ugt, %374#1, %375 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %377 = buffer %376, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer352"} : <i1>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer353"} : <i1>
    %379:3 = fork [3] %378 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %379#1, %362#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %379#0, %374#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %380 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer348"} : <>
    %trueResult_58, %falseResult_59 = cond_br %379#2, %380 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %381 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer354"} : <i32>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer355"} : <i32>
    %383 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer358"} : <i8>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer359"} : <i8>
    %385 = buffer %384, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer365"} : <i8>
    %386 = buffer %385, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer366"} : <i8>
    %387:3 = fork [3] %386 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %388 = extui %387#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %389 = constant %398 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %390 = trunci %387#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %391 = constant %397#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %392 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer360"} : <>
    %393 = buffer %392, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer361"} : <>
    %394 = buffer %393, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer367"} : <>
    %395:2 = fork [2] %394 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %396 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %397:2 = fork [2] %396 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %398 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %399 = addi %388, %389 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %400 = andi %390, %391 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %401 = constant %397#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %402 = buffer %399, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer368"} : <i10>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer369"} : <i10>
    %404 = cmpi ult, %403, %401 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %405 = buffer %404, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer372"} : <i1>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer373"} : <i1>
    %407:5 = fork [5] %406 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %408 = constant %395#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %407#3, %408 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %409 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer374"} : <i1>
    %410 = extui %409 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %411 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer363"} : <i32>
    %412 = buffer %411, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer364"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %407#1, %412 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %413 = buffer %400, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer370"} : <i3>
    %414 = buffer %413, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer371"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %407#4, %414 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %407#2, %395#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %407#0, %387#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %415 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer378"} : <i32>
    %416 = buffer %415, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer379"} : <i32>
    %417 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer387"} : <i8>
    %418 = buffer %417, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer388"} : <i8>
    %419 = extui %418 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %420 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer382"} : <i3>
    %421 = buffer %420, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer383"} : <i3>
    %422:2 = fork [2] %421 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %423 = buffer %422#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer391"} : <i3>
    %424 = extui %423 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %425 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer386"} : <>
    %426:2 = fork [2] %425 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %427 = buffer %419, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer389"} : <i9>
    %428 = buffer %427, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer390"} : <i9>
    %429 = buffer %424, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer392"} : <i9>
    %430 = subi %428, %429 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %431 = constant %426#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %432 = extui %431 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %433 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <i32>
    %434 = buffer %433, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <i32>
    %435 = mux %455#2 [%432, %434] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %436 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <i32>
    %437 = buffer %436, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer90"} : <i32>
    %438 = mux %455#3 [%416, %437] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %439 = buffer %438, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %440 = buffer %439, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i32>
    %441:2 = fork [2] %440 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %442 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer91"} : <i3>
    %443 = buffer %442, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer92"} : <i3>
    %444 = mux %455#1 [%422#1, %443] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %445 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer93"} : <i9>
    %446 = buffer %445, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer94"} : <i9>
    %447 = mux %455#0 [%430, %446] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %448 = buffer %447, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i9>
    %449 = buffer %448, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i9>
    %450:2 = fork [2] %449 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %451 = extsi %450#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %452 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <>
    %453 = buffer %452, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <>
    %result_70, %index_71 = control_merge [%426#1, %453]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %454 = buffer %index_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i1>
    %455:4 = fork [4] %454 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %456 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %457 = constant %456 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %458:8 = fork [8] %457 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %459 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %460 = constant %459 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %461 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %462 = constant %461 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %463:8 = fork [8] %462 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %464 = shrui %441#1, %463#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %465 = buffer %441#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i32>
    %466 = buffer %464, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %467 = buffer %466, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %468 = xori %465, %467 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %469 = buffer %468, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %470 = buffer %469, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %471 = addi %470, %458#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %472 = buffer %471, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %473 = buffer %472, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i32>
    %474:2 = fork [2] %473 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %475 = buffer %463#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %476 = shrui %474#1, %475 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %477 = buffer %474#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i32>
    %478 = buffer %476, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i32>
    %479 = buffer %478, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %480 = xori %477, %479 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %481 = buffer %458#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %482 = buffer %480, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %483 = buffer %482, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %484 = addi %483, %481 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %485 = buffer %484, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i32>
    %486 = buffer %485, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i32>
    %487:2 = fork [2] %486 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %488 = buffer %463#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %489 = shrui %487#1, %488 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %490 = buffer %487#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i32>
    %491 = buffer %489, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i32>
    %492 = buffer %491, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <i32>
    %493 = xori %490, %492 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %494 = buffer %458#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %495 = buffer %493, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <i32>
    %496 = buffer %495, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer43"} : <i32>
    %497 = addi %496, %494 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %498 = buffer %497, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <i32>
    %499 = buffer %498, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <i32>
    %500:2 = fork [2] %499 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %501 = buffer %463#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %502 = shrui %500#1, %501 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %503 = buffer %500#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer46"} : <i32>
    %504 = buffer %502, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer47"} : <i32>
    %505 = buffer %504, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer48"} : <i32>
    %506 = xori %503, %505 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %507 = buffer %458#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %508 = buffer %506, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer49"} : <i32>
    %509 = buffer %508, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %510 = addi %509, %507 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %511 = buffer %510, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i32>
    %512 = buffer %511, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i32>
    %513:2 = fork [2] %512 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %514 = buffer %463#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %515 = shrui %513#1, %514 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %516 = buffer %513#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %517 = buffer %515, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %518 = buffer %517, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i32>
    %519 = xori %516, %518 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %520 = buffer %458#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %521 = buffer %519, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i32>
    %522 = buffer %521, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %523 = addi %522, %520 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %524 = buffer %523, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i32>
    %525 = buffer %524, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i32>
    %526:2 = fork [2] %525 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %527 = buffer %463#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %528 = shrui %526#1, %527 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %529 = buffer %526#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %530 = buffer %528, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i32>
    %531 = buffer %530, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i32>
    %532 = xori %529, %531 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %533 = buffer %458#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %534 = buffer %532, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i32>
    %535 = buffer %534, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <i32>
    %536 = addi %535, %533 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %537 = buffer %536, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i32>
    %538 = buffer %537, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer66"} : <i32>
    %539:2 = fork [2] %538 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %540 = buffer %463#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %541 = shrui %539#1, %540 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %542 = buffer %539#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer67"} : <i32>
    %543 = buffer %541, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer68"} : <i32>
    %544 = buffer %543, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer69"} : <i32>
    %545 = xori %542, %544 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %546 = buffer %458#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %547 = buffer %545, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer70"} : <i32>
    %548 = buffer %547, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i32>
    %549 = addi %548, %546 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %550 = buffer %549, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i32>
    %551 = buffer %550, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <i32>
    %552:2 = fork [2] %551 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %553 = buffer %463#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %554 = shrui %552#1, %553 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %555 = buffer %552#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer74"} : <i32>
    %556 = buffer %554, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer75"} : <i32>
    %557 = buffer %556, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer76"} : <i32>
    %558 = xori %555, %557 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %559 = buffer %458#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %560 = buffer %558, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer77"} : <i32>
    %561 = buffer %560, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i32>
    %562 = addi %561, %559 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %563 = buffer %435, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %564 = buffer %563, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %565 = addi %564, %460 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %566 = buffer %565, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i32>
    %567 = buffer %566, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i32>
    %568:2 = fork [2] %567 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %569 = cmpi ne, %568#1, %451 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %570 = buffer %569, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <i1>
    %571 = buffer %570, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <i1>
    %572:5 = fork [5] %571 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %573 = buffer %568#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %572#4, %573 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %574 = buffer %562, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i32>
    %575 = buffer %574, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <i32>
    %576 = buffer %572#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %576, %575 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %577:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %578 = buffer %444, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i3>
    %579 = buffer %578, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %572#1, %579 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %580 = buffer %450#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %572#0, %580 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %581 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_80, %falseResult_81 = cond_br %572#2, %581 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %582 = buffer %410, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer375"} : <i32>
    %583 = mux %596#1 [%582, %577#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %584 = buffer %trueResult_62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer376"} : <i32>
    %585 = buffer %584, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer377"} : <i32>
    %586 = mux %596#2 [%585, %577#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %587 = buffer %trueResult_64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer380"} : <i3>
    %588 = buffer %587, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer381"} : <i3>
    %589 = mux %596#0 [%588, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %590 = buffer %589, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer397"} : <i3>
    %591 = buffer %590, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer398"} : <i3>
    %592:2 = fork [2] %591 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %593 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer384"} : <>
    %594 = buffer %593, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer385"} : <>
    %result_82, %index_83 = control_merge [%594, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %595 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer400"} : <i1>
    %596:3 = fork [3] %595 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %597 = buffer %result_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer399"} : <>
    %598:3 = fork [3] %597 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %599 = constant %598#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %600 = cmpi ne, %592#1, %599 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %601 = buffer %600, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer401"} : <i1>
    %602 = buffer %601, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer402"} : <i1>
    %603:5 = fork [5] %602 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %604 = buffer %586, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer395"} : <i32>
    %605 = buffer %604, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer396"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %603#1, %605 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %606 = constant %598#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %603#4, %606 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %607 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %603#0, %592#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %603#2, %598#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %608 = buffer %583, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer393"} : <i32>
    %609 = buffer %608, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer394"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %603#3, %609 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %610 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer119"} : <i32>
    %611 = buffer %610, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer120"} : <i32>
    %612 = mux %629#1 [%trueResult_84, %611] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %613 = buffer %612, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer97"} : <i32>
    %614 = buffer %613, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer98"} : <i32>
    %615:2 = fork [2] %614 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %616 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer121"} : <i32>
    %617 = buffer %616, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer122"} : <i32>
    %618 = mux %629#2 [%607, %617] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %619 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer123"} : <i3>
    %620 = buffer %619, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer124"} : <i3>
    %621 = mux %629#0 [%trueResult_88, %620] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %622 = buffer %621, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer102"} : <i3>
    %623 = buffer %622, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer103"} : <i3>
    %624:2 = fork [2] %623 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %625 = extui %624#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %626 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer125"} : <>
    %627 = buffer %626, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer126"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %627]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %628 = buffer %index_95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer106"} : <i1>
    %629:3 = fork [3] %628 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %630 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %631 = constant %630 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %632 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %633 = constant %632 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %634 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %635 = constant %634 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %636 = shrui %615#1, %635 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %637 = buffer %615#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer99"} : <i32>
    %638 = buffer %636, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer107"} : <i32>
    %639 = buffer %638, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer108"} : <i32>
    %640 = xori %637, %639 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %641 = buffer %640, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer109"} : <i32>
    %642 = buffer %641, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer110"} : <i32>
    %643 = addi %642, %631 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %644 = buffer %618, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer100"} : <i32>
    %645 = buffer %644, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer101"} : <i32>
    %646 = addi %645, %633 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %647 = buffer %646, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer113"} : <i32>
    %648 = buffer %647, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer114"} : <i32>
    %649:2 = fork [2] %648 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %650 = cmpi ne, %649#1, %625 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %651 = buffer %650, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer116"} : <i1>
    %652 = buffer %651, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer117"} : <i1>
    %653:4 = fork [4] %652 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %654 = buffer %643, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer111"} : <i32>
    %655 = buffer %654, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer112"} : <i32>
    %656 = buffer %653#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer118"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %656, %655 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %657 = buffer %649#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer115"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %653#2, %657 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %658 = buffer %624#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer104"} : <i3>
    %trueResult_100, %falseResult_101 = cond_br %653#0, %658 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %659 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer105"} : <>
    %trueResult_102, %falseResult_103 = cond_br %653#1, %659 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %660 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer356"} : <i32>
    %661 = buffer %660, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer357"} : <i32>
    %662 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer404"} : <i32>
    %663 = buffer %662, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer405"} : <i32>
    %664 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer406"} : <i2>
    %665 = buffer %664, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer407"} : <i2>
    %666 = mux %665 [%661, %663, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %667 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer362"} : <>
    %668 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer403"} : <>
    %result_104, %index_105 = control_merge [%667, %668, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %666, %0#0 : <i32>, <>
  }
}

