module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i8>
    %4 = mux %18#1 [%arg0, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %8 = buffer %18#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %9 = mux %8 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i3>
    %13 = mux %18#0 [%2, %12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <>
    %result, %index = control_merge [%0#2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31:5 = fork [5] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = constant %31#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %36 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %37 = xori %7#1, %36 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %39 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = shrui %7#0, %33#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %46 = cmpi eq, %45, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %48 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %50 = xori %49, %29#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %51 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %53 = select %47#0[%52, %50] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %54 = shrui %53, %26#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %56 = ori %55#1, %23#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %57 = select %47#1[%55#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %59 = trunci %58#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %60 = buffer %42#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i8>
    %61 = xori %60, %59 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %62 = trunci %61 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %63 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %65 = andi %62, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = shrui %42#0, %33#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %68 = constant %35#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %69 = cmpi eq, %65, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %71 = xori %58#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %72 = select %70#0[%58#0, %71] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %73 = shrui %72, %26#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %75 = ori %74#1, %23#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %76 = select %70#1[%74#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %77:3 = fork [3] %76 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %78 = trunci %77#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %79 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i8>
    %80 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i8>
    %82 = xori %79, %81 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %83 = trunci %82 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %84 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %85 = buffer %84, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %86 = andi %83, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %87 = shrui %67#0, %33#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %89 = constant %35#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %90 = buffer %89, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %91 = cmpi eq, %86, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %95 = xori %77#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %96 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i16>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i16>
    %100 = select %94#0[%97, %99] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %101 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %102 = shrui %100, %101 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %104 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %105 = ori %103#1, %104 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %106 = select %94#1[%103#0, %105] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %108 = trunci %107#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %109 = buffer %88#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i8>
    %110 = xori %109, %108 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %111 = trunci %110 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %112 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %113 = buffer %112, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %114 = andi %111, %113 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %115 = shrui %88#0, %33#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %116 = constant %35#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %118 = cmpi eq, %114, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %119:2 = fork [2] %118 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %120 = buffer %29#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %121 = xori %107#1, %120 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %122 = select %119#0[%107#0, %121] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %123 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %124 = shrui %122, %123 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %125:2 = fork [2] %124 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %126 = buffer %23#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %127 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %129 = ori %128, %126 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %130 = buffer %119#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %131 = buffer %125#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %133 = select %130[%132, %129] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %134 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %135:2 = fork [2] %134 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %136 = trunci %135#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %137 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %138 = cmpi ult, %135#1, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %139:4 = fork [4] %138 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %140 = buffer %139#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult, %falseResult = cond_br %140, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %141 = buffer %139#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %142 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %142, %133 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %139#0, %136 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %139#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

