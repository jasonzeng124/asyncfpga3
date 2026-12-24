module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %16#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %16#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = mux %16#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i3>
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
    %31 = buffer %30, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %35 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %36 = xori %6#1, %35 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %38 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = buffer %6#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %41 = shrui %40, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %45 = cmpi eq, %44, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %47 = buffer %10#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %48 = xori %47, %27#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %49 = select %46#0[%10#0, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i16>
    %51 = shrui %50, %24#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %53 = ori %52#1, %21#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %54 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %55 = select %54[%52#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i16>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %58 = trunci %57#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %59 = xori %42#1, %58 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %60 = trunci %59 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %61 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %62 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %63 = andi %60, %62 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %64 = shrui %42#0, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %66 = buffer %34#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %68 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %69 = cmpi eq, %68, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %71 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %72 = xori %57#1, %71 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %73 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %74 = select %70#0[%57#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %75 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %76 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %77 = shrui %76, %75 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %79 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %80 = ori %78#1, %79 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %81 = buffer %70#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %82 = select %81[%78#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %85 = trunci %84#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %86 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i8>
    %87 = xori %86, %85 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %88 = trunci %87 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %89 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %90 = buffer %89, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %91 = andi %88, %90 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %92 = shrui %65#0, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %93 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i8>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %95 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %97 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %98 = cmpi eq, %97, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %100 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i16>
    %101 = xori %84#1, %100 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i16>
    %103 = select %99#0[%84#0, %102] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %104 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %105 = shrui %103, %104 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %107:2 = fork [2] %106 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %108 = buffer %21#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %109 = ori %107#1, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %110 = buffer %99#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %111 = select %110[%107#0, %109] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %113:3 = fork [3] %112 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %114 = trunci %113#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %115 = xori %94#1, %114 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %116 = trunci %115 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %117 = buffer %29#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %119 = andi %116, %118 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %120 = buffer %32#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i8>
    %121 = shrui %94#0, %120 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %122 = constant %34#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %123 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %124 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %125 = cmpi eq, %123, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %127 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %128 = xori %113#1, %127 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %129 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i16>
    %130 = select %126#0[%113#0, %129] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %131 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %132 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i16>
    %133 = shrui %132, %131 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %134:2 = fork [2] %133 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %135 = buffer %21#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %136 = ori %134#1, %135 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %137 = buffer %126#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %138 = select %137[%134#0, %136] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %139 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i4>
    %141:2 = fork [2] %140 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %142 = trunci %141#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %143 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %144 = cmpi ult, %141#1, %143 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %145:4 = fork [4] %144 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %146 = buffer %121, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i8>
    %trueResult, %falseResult = cond_br %145#1, %146 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %147 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %145#2, %147 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %145#0, %142 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %148 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_4, %falseResult_5 = cond_br %145#3, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

