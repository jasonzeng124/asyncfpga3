module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.090909090999999997 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i8>
    %4 = mux %17#1 [%arg0, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i16>
    %8 = mux %17#2 [%arg1, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = buffer %trueResult_2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i3>
    %12 = mux %17#0 [%2, %11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <>
    %result, %index = control_merge [%0#2, %16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30:5 = fork [5] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %31 = constant %30#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %32 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i8>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %36 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %37 = xori %6#1, %36 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %39 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %40 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %41 = andi %40, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %42 = buffer %6#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %43 = shrui %42, %33#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %45 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %46 = cmpi eq, %41, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %48 = buffer %10#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %49 = xori %48, %28#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %50 = select %47#0[%10#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %52 = shrui %51, %25#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %54 = ori %53#1, %22#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %55 = buffer %47#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %56 = select %55[%53#0, %54] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %59 = trunci %58#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %60 = xori %44#1, %59 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %61 = trunci %60 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %62 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %63 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %64 = buffer %62, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %65 = andi %63, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = shrui %44#0, %33#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %69 = buffer %35#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %71 = cmpi eq, %65, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %73 = buffer %28#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %74 = xori %58#1, %73 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %75 = buffer %74, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i16>
    %76 = select %72#0[%58#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %77 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %78 = shrui %76, %77 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %81 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %82 = ori %80#1, %81 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %83 = buffer %72#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %84 = select %83[%80#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %87 = trunci %86#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %88 = xori %68#1, %87 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %89 = trunci %88 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %90 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %91 = buffer %90, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %92 = andi %89, %91 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %93 = buffer %33#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i8>
    %94 = shrui %68#0, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %96 = buffer %35#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %98 = cmpi eq, %92, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %100 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %101 = xori %86#1, %100 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %102 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i16>
    %104 = select %102[%86#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %105 = buffer %25#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %106 = shrui %104, %105 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %107:2 = fork [2] %106 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %108 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %109 = ori %107#1, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %110 = buffer %99#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %111 = select %110[%107#0, %109] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i16>
    %113:3 = fork [3] %112 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %114 = trunci %113#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %115 = buffer %95#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i8>
    %116 = xori %115, %114 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %117 = trunci %116 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %118 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %120 = andi %117, %119 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %121 = buffer %33#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i8>
    %122 = shrui %95#0, %121 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %123 = constant %35#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %124 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %125 = cmpi eq, %120, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %128 = buffer %28#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %129 = xori %113#1, %128 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %130 = buffer %129, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i16>
    %131 = select %127#0[%113#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %132 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %133 = shrui %131, %132 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i16>
    %135:2 = fork [2] %134 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %136 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %137 = ori %135#1, %136 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %138 = buffer %127#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %139 = select %138[%135#0, %137] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %140 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i4>
    %141 = addi %140, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %142:2 = fork [2] %141 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %143 = trunci %142#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %144 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %145 = cmpi ult, %142#1, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %146#1, %122 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %147 = buffer %146#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %147, %139 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %146#0, %143 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %148 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %146#3, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

