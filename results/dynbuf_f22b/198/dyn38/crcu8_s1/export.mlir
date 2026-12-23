module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %13#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i16>
    %7 = mux %13#2 [%arg1, %6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = mux %13#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %11 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %12 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <>
    %result, %index = control_merge [%0#2, %12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %21:4 = fork [4] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %27 = buffer %26#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %32 = trunci %8#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i8>
    %34 = buffer %33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i8>
    %35 = xori %5#1, %34 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %37 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = buffer %5#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %40 = shrui %39, %29#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %41 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %45 = cmpi eq, %44, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %48 = buffer %8#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %49 = xori %48, %24#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %50 = select %47#0[%8#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = shrui %50, %21#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %55 = ori %54#1, %18#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %56 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %57 = buffer %56, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %58 = select %57[%54#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %60 = trunci %59#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %61 = xori %42#1, %60 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %62 = trunci %61 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %63 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %64 = buffer %63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %65 = andi %62, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = shrui %42#0, %29#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i8>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i8>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %70 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %71 = buffer %70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %72 = cmpi eq, %65, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %76 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %77 = xori %59#1, %76 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %79 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %80 = select %75#0[%59#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %81 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %82 = shrui %80, %81 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %84 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %85 = ori %83#1, %84 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i16>
    %87 = select %75#1[%83#0, %86] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i16>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i16>
    %90:3 = fork [3] %89 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %91 = trunci %90#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %92 = xori %69#1, %91 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %93 = trunci %92 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %94 = buffer %26#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <>
    %95 = buffer %94, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %98 = andi %93, %97 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %99 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i8>
    %100 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i8>
    %101 = shrui %100, %99 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %103 = buffer %31#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %105 = cmpi eq, %98, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %106:2 = fork [2] %105 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %107 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %108 = xori %90#1, %107 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %109 = select %106#0[%90#0, %108] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %110 = buffer %21#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %111 = shrui %109, %110 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %112:2 = fork [2] %111 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %113 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %115 = ori %112#1, %114 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %116 = buffer %106#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %117 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i16>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i16>
    %119 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i16>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i16>
    %121 = select %116[%118, %120] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %122:3 = fork [3] %121 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %123 = trunci %122#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i8>
    %125 = xori %102#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %126 = trunci %125 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %127 = buffer %26#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %130 = andi %129, %128 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %131 = buffer %29#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i8>
    %132 = shrui %102#0, %131 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %133 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %135 = cmpi eq, %130, %134 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %136:2 = fork [2] %135 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %137 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %138 = xori %122#1, %137 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %139 = buffer %138, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i16>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i16>
    %141 = select %136#0[%122#0, %140] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %142 = buffer %21#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %143 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i16>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i16>
    %145 = shrui %144, %142 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %147 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %148 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %149 = buffer %146#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i16>
    %150 = ori %149, %148 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %151 = buffer %136#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %153 = buffer %146#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i16>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i16>
    %155 = select %152[%154, %150] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %156 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %157:2 = fork [2] %156 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %158 = trunci %157#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %159 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %160 = cmpi ult, %157#1, %159 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %164 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i8>
    %165 = buffer %163#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult, %falseResult = cond_br %165, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %166 = buffer %163#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %166, %155 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %167 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i3>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i3>
    %169 = buffer %163#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %169, %168 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %170 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_4, %falseResult_5 = cond_br %163#3, %170 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

