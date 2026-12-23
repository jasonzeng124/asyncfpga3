module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i8>
    %5 = mux %15#1 [%arg0, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %15#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i3>
    %10 = mux %15#0 [%2, %9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %12 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %29 = constant %28#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %33 = trunci %8#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %34 = xori %6#1, %33 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %36 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %37 = buffer %35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %39 = andi %38, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = shrui %6#0, %30#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i8>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i8>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %44 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %45 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %46 = cmpi eq, %45, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %48 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i16>
    %49 = xori %48, %26#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %50 = buffer %8#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i16>
    %51 = select %47#0[%50, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i16>
    %53 = shrui %52, %23#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %55 = ori %54#1, %20#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %56 = select %47#1[%54#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %58 = trunci %57#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i8>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i8>
    %61 = xori %43#1, %60 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %62 = trunci %61 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %63 = buffer %28#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %65 = andi %62, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = buffer %30#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %67 = shrui %43#0, %66 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i8>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %70 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %72 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %74 = cmpi eq, %73, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %76 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %77 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %79 = xori %78, %76 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %80 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i16>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i16>
    %82 = select %75#0[%81, %79] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %83 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %84 = shrui %82, %83 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %86 = buffer %20#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %87 = ori %85#1, %86 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %88 = select %75#1[%85#0, %87] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i16>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i16>
    %91:3 = fork [3] %90 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %92 = trunci %91#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %93 = xori %69#1, %92 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %94 = trunci %93 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %95 = constant %28#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %97 = andi %94, %96 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %98 = buffer %30#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i8>
    %99 = shrui %69#0, %98 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i8>
    %101:2 = fork [2] %100 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %102 = buffer %32#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %104 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %105 = cmpi eq, %104, %103 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %106:2 = fork [2] %105 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %107 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %108 = buffer %91#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %110 = xori %109, %107 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %111 = select %106#0[%91#0, %110] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %112 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %113 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i16>
    %114 = shrui %113, %112 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %115:2 = fork [2] %114 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %116 = buffer %20#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %117 = ori %115#1, %116 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %118 = buffer %106#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %119 = select %118[%115#0, %117] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %120:3 = fork [3] %119 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %121 = buffer %120#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i16>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i16>
    %123 = trunci %122 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %124 = xori %101#1, %123 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %125 = trunci %124 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %126 = buffer %28#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %128 = andi %125, %127 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %129 = buffer %30#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i8>
    %130 = shrui %101#0, %129 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %131 = constant %32#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %132 = buffer %131, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %133 = cmpi eq, %128, %132 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %135:2 = fork [2] %134 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %136 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %137 = buffer %120#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i16>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i16>
    %139 = xori %138, %136 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %140 = buffer %120#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i16>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i16>
    %142 = buffer %135#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %143 = select %142[%141, %139] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %144 = buffer %23#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %145 = shrui %143, %144 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %147 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %148 = ori %146#1, %147 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %149 = buffer %135#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %151 = buffer %146#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i16>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i16>
    %153 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i16>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i16>
    %155 = select %150[%152, %154] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %156 = addi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i4>
    %158:2 = fork [2] %157 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %159 = trunci %158#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %160 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %161 = buffer %158#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i4>
    %162 = cmpi ult, %161, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %163#1, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %164 = buffer %163#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %165, %155 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %166 = buffer %159, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i3>
    %trueResult_2, %falseResult_3 = cond_br %163#0, %166 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %167 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_4, %falseResult_5 = cond_br %163#3, %168 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

