module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %16#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = buffer %16#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i16>
    %9 = mux %7 [%arg1, %8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %12 = mux %16#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %21:4 = fork [4] %20 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %29:5 = fork [5] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = constant %29#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %34 = trunci %11#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %35 = xori %6#1, %34 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %37 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = shrui %6#0, %31#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %40 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i8>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %42 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %43 = cmpi eq, %38, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %45 = xori %11#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %46 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %47 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %48 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %49 = select %47[%46, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = shrui %49, %24#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %52 = ori %51#1, %21#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %53 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %54 = select %53[%51#0, %52] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %56 = trunci %55#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %57 = xori %41#1, %56 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i8>
    %59 = trunci %58 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %60 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %62 = andi %59, %61 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %63 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %64 = shrui %41#0, %63 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %66 = constant %33#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %67 = buffer %66, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %68 = cmpi eq, %62, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %70 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %71 = xori %55#1, %70 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %72 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %73 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %74 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %75 = select %73[%72, %74] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %76 = buffer %24#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %77 = shrui %75, %76 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %79 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %80 = ori %78#1, %79 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %81 = buffer %69#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %82 = buffer %78#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %83 = select %81[%82, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %85 = trunci %84#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %86 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %87 = xori %86, %85 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %88 = trunci %87 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %89 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %90 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %91 = buffer %89, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %92 = andi %90, %91 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %93 = buffer %31#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i8>
    %94 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i8>
    %95 = shrui %94, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %97 = constant %33#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %99 = cmpi eq, %92, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %101 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %102 = buffer %84#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %103 = xori %102, %101 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %104 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %105 = select %100#0[%104, %103] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %106 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %107 = shrui %105, %106 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %108:2 = fork [2] %107 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %109 = buffer %21#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %110 = ori %108#1, %109 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %111 = buffer %100#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %112 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %113 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %114 = select %111[%112, %113] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %116 = trunci %115#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %117 = xori %96#1, %116 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %118 = trunci %117 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %119 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %121 = andi %118, %120 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %122 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i8>
    %123 = shrui %96#0, %122 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %124 = constant %33#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %126 = cmpi eq, %121, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %128 = buffer %27#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %129 = buffer %115#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i16>
    %130 = xori %129, %128 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %131 = buffer %127#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %132 = select %131[%115#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %133 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %134 = shrui %132, %133 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %135:2 = fork [2] %134 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %136 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %137 = ori %135#1, %136 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %138 = buffer %127#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %139 = select %138[%135#0, %137] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %140 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i4>
    %142:2 = fork [2] %141 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %143 = trunci %142#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %144 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %145 = cmpi ult, %142#1, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %147 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i8>
    %trueResult, %falseResult = cond_br %146#1, %147 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %146#2, %139 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %146#0, %143 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %148 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_4, %falseResult_5 = cond_br %146#3, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    %149 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i16>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %149, %0#1 : <i16>, <>
  }
}

