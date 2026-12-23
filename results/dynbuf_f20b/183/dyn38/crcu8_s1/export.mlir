module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %14#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %6 = mux %14#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = mux %14#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i3>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %13 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %28 = buffer %27#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %33 = trunci %8#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %34 = xori %5#1, %33 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %36 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %37 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %38 = andi %37, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = buffer %5#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %40 = shrui %39, %30#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %42 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %43 = cmpi eq, %38, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %46 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %47 = xori %46, %25#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %48 = select %45#0[%8#0, %47] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i16>
    %50 = shrui %49, %22#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %52 = ori %51#1, %19#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %53 = buffer %45#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %54 = select %53[%51#0, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %57 = trunci %56#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %58 = xori %41#1, %57 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %59 = trunci %58 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %60 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %61 = buffer %60, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %62 = andi %59, %61 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %63 = shrui %41#0, %30#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %64:2 = fork [2] %63 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %65 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %66 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %67 = buffer %65, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %68 = cmpi eq, %66, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %70 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %71 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %72 = xori %71, %70 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %73 = select %69#0[%56#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %74 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %75 = shrui %73, %74 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %78 = buffer %19#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %79 = ori %77#1, %78 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %80 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %81 = select %80[%77#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %83:3 = fork [3] %82 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %84 = trunci %83#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %85 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %86 = xori %85, %84 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %87 = trunci %86 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %88 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %89 = buffer %88, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %90 = andi %87, %89 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %91 = shrui %64#0, %30#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i8>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %94 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %95 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %96 = buffer %94, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %97 = cmpi eq, %95, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %98:2 = fork [2] %97 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %99 = buffer %25#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %100 = xori %83#1, %99 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i16>
    %102 = select %98#0[%83#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %103 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i16>
    %105 = shrui %104, %103 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %106:2 = fork [2] %105 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %107 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %108 = ori %106#1, %107 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %109 = buffer %98#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %110 = select %109[%106#0, %108] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %113 = trunci %112#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %114 = xori %93#1, %113 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %115 = trunci %114 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %116 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %118 = andi %115, %117 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %119 = buffer %30#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i8>
    %120 = shrui %93#0, %119 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %121 = buffer %32#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %123 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %124 = cmpi eq, %123, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %125:2 = fork [2] %124 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %126 = buffer %25#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %127 = xori %112#1, %126 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i16>
    %129 = select %125#0[%112#0, %128] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %130 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %131 = shrui %129, %130 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i16>
    %133:2 = fork [2] %132 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %134 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %135 = ori %133#1, %134 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %136 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %137 = select %136[%133#0, %135] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %138 = addi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i4>
    %140:2 = fork [2] %139 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %141 = buffer %140#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i4>
    %142 = trunci %141 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %143 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %144 = cmpi ult, %140#1, %143 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %147 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i8>
    %trueResult, %falseResult = cond_br %146#1, %147 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %148 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %146#2, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %146#0, %142 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %149 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %146#3, %149 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

