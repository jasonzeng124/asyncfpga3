module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %15#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4:2 = fork [2] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %5 = buffer %15#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %6 = mux %5 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = buffer %15#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %10 = mux %9 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %12 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %13 = buffer %trueResult_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <>
    %result, %index = control_merge [%0#2, %14]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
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
    %33 = buffer %8#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %34 = trunci %33 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %35 = buffer %4#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %37 = xori %36, %34 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %39 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %41 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %42 = andi %41, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %43 = buffer %4#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %44 = shrui %43, %30#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i8>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %47 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %48 = cmpi eq, %42, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %50 = xori %8#1, %26#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %52 = select %49#0[%8#0, %51] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %55 = shrui %54, %23#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %57 = ori %56#1, %20#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %58 = buffer %49#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %59 = select %58[%56#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %61 = trunci %60#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %62 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i8>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i8>
    %64 = xori %63, %61 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %65 = trunci %64 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %66 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %67 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %69 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %70 = andi %68, %69 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %71 = buffer %30#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i8>
    %72 = buffer %46#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %73 = shrui %72, %71 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %75 = buffer %32#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %77 = cmpi eq, %70, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %81 = buffer %26#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %82 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i16>
    %83 = xori %82, %81 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %84 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i16>
    %86 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i16>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i16>
    %88 = select %80#0[%85, %87] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %89 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %90 = shrui %88, %89 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %91:2 = fork [2] %90 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %92 = buffer %20#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %93 = ori %91#1, %92 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %94 = select %80#1[%91#0, %93] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i16>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i16>
    %97:3 = fork [3] %96 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %98 = trunci %97#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %99 = xori %74#1, %98 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %100 = trunci %99 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %101 = buffer %28#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %103 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %104 = andi %103, %102 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %105 = buffer %30#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i8>
    %106 = shrui %74#0, %105 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i8>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i8>
    %109:2 = fork [2] %108 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %110 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %111 = buffer %110, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %112 = cmpi eq, %104, %111 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %113:2 = fork [2] %112 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %114 = buffer %26#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i16>
    %115 = buffer %97#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i16>
    %116 = xori %115, %114 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %117 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i16>
    %118 = buffer %113#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %119 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i16>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i16>
    %121 = select %118[%117, %120] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %122 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %123 = shrui %121, %122 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %125 = buffer %20#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %126 = buffer %124#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i16>
    %127 = ori %126, %125 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %128 = buffer %113#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %130 = buffer %124#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i16>
    %131 = select %129[%130, %127] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i16>
    %133:3 = fork [3] %132 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %134 = trunci %133#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %135 = xori %109#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %136 = trunci %135 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %137 = constant %28#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %139 = andi %136, %138 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %140 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i8>
    %141 = buffer %109#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i8>
    %142 = shrui %141, %140 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %143 = buffer %32#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %145 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %146 = cmpi eq, %145, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %147:2 = fork [2] %146 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %148 = buffer %26#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %149 = xori %133#1, %148 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %150 = select %147#0[%133#0, %149] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %151 = buffer %23#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %152 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i16>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i16>
    %154 = shrui %153, %151 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %155:2 = fork [2] %154 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %156 = buffer %20#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %157 = ori %155#1, %156 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %158 = buffer %147#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %160 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i16>
    %161 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i16>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i16>
    %163 = select %159[%160, %162] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %164 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i4>
    %165 = addi %164, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i4>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i4>
    %168:2 = fork [2] %167 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %169 = buffer %168#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i4>
    %170 = trunci %169 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %171 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %172 = cmpi ult, %168#1, %171 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %175#1, %142 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %176 = buffer %175#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %177, %163 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %178 = buffer %175#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %179 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %179, %170 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %180 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %175#3, %180 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

