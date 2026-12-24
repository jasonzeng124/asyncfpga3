module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i8>
    %5 = mux %23#1 [%arg0, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i16>
    %10 = mux %23#2 [%arg1, %9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i3>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i3>
    %16 = mux %23#0 [%2, %15] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i3>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %20 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %21 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <>
    %result, %index = control_merge [%0#2, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %36:5 = fork [5] %35 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %37 = constant %36#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i8>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %42 = trunci %13#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %43 = xori %7#1, %42 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i8>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i8>
    %46 = trunci %45 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %47 = constant %36#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %48 = andi %46, %47 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %49 = buffer %7#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %50 = shrui %49, %39#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %52 = constant %41#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %53 = cmpi eq, %48, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %55 = xori %13#1, %34#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %56 = buffer %55, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i16>
    %57 = select %54#0[%13#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i16>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i16>
    %60 = shrui %59, %31#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %62 = ori %61#1, %28#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %63 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %64 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %65 = select %63[%64, %62] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %69 = trunci %68#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %70 = xori %51#1, %69 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %71 = trunci %70 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %72 = constant %36#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %74 = andi %71, %73 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %75 = buffer %39#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %76 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i8>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i8>
    %78 = shrui %77, %75 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %80 = buffer %41#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %82 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %84 = cmpi eq, %83, %81 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %86 = buffer %34#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %87 = xori %68#1, %86 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i16>
    %89 = select %85#0[%68#0, %88] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %90 = buffer %31#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %91 = shrui %89, %90 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i16>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %95 = buffer %28#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %96 = ori %94#1, %95 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %97 = buffer %85#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %98 = select %97[%94#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i16>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %102 = trunci %101#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %103 = xori %79#1, %102 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %104 = trunci %103 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %105 = constant %36#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %106 = buffer %105, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %107 = andi %104, %106 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %108 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i8>
    %109 = shrui %79#0, %108 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i8>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i8>
    %112:2 = fork [2] %111 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %113 = buffer %41#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %115 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %117 = cmpi eq, %116, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %119 = buffer %34#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %120 = buffer %101#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i16>
    %121 = xori %120, %119 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %122 = select %118#0[%101#0, %121] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %123 = buffer %31#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %124 = shrui %122, %123 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i16>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %127 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %128 = buffer %126#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i16>
    %129 = ori %128, %127 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %130 = buffer %118#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %131 = buffer %126#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i16>
    %132 = select %130[%131, %129] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i16>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i16>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %136 = trunci %135#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %137 = xori %112#1, %136 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %138 = trunci %137 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %139 = constant %36#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %141 = andi %138, %140 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %142 = buffer %39#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i8>
    %143 = shrui %112#0, %142 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %144 = constant %41#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %146 = cmpi eq, %141, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %149:2 = fork [2] %148 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %150 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %151 = buffer %135#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i16>
    %152 = xori %151, %150 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %153 = select %149#0[%135#0, %152] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %154 = buffer %31#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %155 = shrui %153, %154 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %156:2 = fork [2] %155 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %157 = buffer %28#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %158 = buffer %156#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i16>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i16>
    %160 = ori %159, %157 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %161 = buffer %149#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %162 = buffer %156#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i16>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i16>
    %164 = select %161[%163, %160] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %165 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %166:2 = fork [2] %165 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %167 = trunci %166#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %168 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %169 = cmpi ult, %166#1, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %170:4 = fork [4] %169 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %170#1, %143 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %171 = buffer %170#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %171, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %172 = buffer %167, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i3>
    %trueResult_2, %falseResult_3 = cond_br %170#0, %172 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %173 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %170#3, %173 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

