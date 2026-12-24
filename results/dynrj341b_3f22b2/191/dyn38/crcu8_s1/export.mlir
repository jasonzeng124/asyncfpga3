module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i8>
    %5 = mux %23#1 [%arg0, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i16>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i16>
    %11 = mux %23#2 [%arg1, %10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %15 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i3>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i3>
    %17 = mux %23#0 [%2, %16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %20 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %21 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <>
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
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %41 = trunci %14#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %42 = xori %8#1, %41 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %43 = trunci %42 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %44 = constant %36#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %45 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %47 = andi %46, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %48 = shrui %8#0, %38#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i8>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i8>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %52 = constant %40#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %53 = cmpi eq, %47, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %57 = xori %14#1, %34#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %58 = select %56#0[%14#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %61 = shrui %60, %31#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %64:2 = fork [2] %63 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %65 = ori %64#1, %28#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %66 = select %56#1[%64#0, %65] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i16>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %70 = trunci %69#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %71 = xori %51#1, %70 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %72 = trunci %71 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %73 = constant %36#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %74 = andi %72, %73 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %75 = shrui %51#0, %38#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i8>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %79 = constant %40#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %80 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %82 = cmpi eq, %81, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %84 = xori %69#1, %34#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %85 = select %83#0[%69#0, %84] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i16>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i16>
    %88 = shrui %87, %31#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %90 = buffer %89#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %92 = ori %91, %28#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %93 = select %83#1[%89#0, %92] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i16>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i16>
    %96:3 = fork [3] %95 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %97 = trunci %96#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %98 = xori %78#1, %97 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %99 = trunci %98 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %100 = constant %36#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %101 = andi %99, %100 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %102 = shrui %78#0, %38#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i8>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i8>
    %105:2 = fork [2] %104 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %106 = constant %40#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %109 = cmpi eq, %108, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %111 = xori %96#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %112 = select %110#0[%96#0, %111] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %115 = shrui %114, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %119 = ori %118#1, %28#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %120 = select %110#1[%118#0, %119] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i16>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i16>
    %123:3 = fork [3] %122 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %124 = trunci %123#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %125 = xori %105#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %126 = trunci %125 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %127 = constant %36#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %128 = andi %126, %127 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %129 = shrui %105#0, %38#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %130 = constant %40#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %131 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %133 = cmpi eq, %132, %130 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %134:2 = fork [2] %133 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %135 = xori %123#1, %34#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %136 = select %134#0[%123#0, %135] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %139 = shrui %138, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i16>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i16>
    %142:2 = fork [2] %141 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %143 = ori %142#1, %28#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %144 = select %134#1[%142#0, %143] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %145 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i4>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i4>
    %148:2 = fork [2] %147 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %149 = trunci %148#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %150 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %151 = cmpi ult, %148#1, %150 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %152#1, %129 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %153 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i16>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %152#2, %154 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %152#0, %149 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %152#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

