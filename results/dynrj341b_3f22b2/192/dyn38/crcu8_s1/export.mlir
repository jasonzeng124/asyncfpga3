module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i8>
    %5 = mux %19#1 [%arg0, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %19#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i3>
    %13 = mux %19#0 [%2, %12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <>
    %result, %index = control_merge [%0#2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %32:5 = fork [5] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %33 = constant %32#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %37 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %38 = xori %6#1, %37 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i8>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i8>
    %41 = trunci %40 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %42 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %43 = andi %41, %42 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %44 = buffer %6#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %46 = shrui %45, %34#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %48 = constant %36#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %49 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %51 = cmpi eq, %50, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %53 = xori %10#1, %30#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %54 = select %52#0[%10#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %57 = shrui %56, %27#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %59 = buffer %58#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %61 = ori %60, %24#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %62 = select %52#1[%58#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %66 = trunci %65#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %67 = xori %47#1, %66 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i8>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i8>
    %70 = trunci %69 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %71 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %72 = andi %70, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %73 = shrui %47#0, %34#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i8>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i8>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %77 = constant %36#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %78 = cmpi eq, %72, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %81:2 = fork [2] %80 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %82 = xori %65#1, %30#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %83 = select %81#0[%65#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i16>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i16>
    %86 = shrui %85, %27#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %88 = buffer %87#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %90 = ori %89, %24#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %91 = select %81#1[%87#0, %90] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i16>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i16>
    %94:3 = fork [3] %93 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %95 = trunci %94#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %96 = xori %76#1, %95 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %97 = trunci %96 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %98 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %99 = andi %97, %98 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %100 = shrui %76#0, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i8>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i8>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %104 = constant %36#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %105 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %107 = cmpi eq, %106, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %108:2 = fork [2] %107 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %109 = xori %94#1, %30#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %110 = select %108#0[%94#0, %109] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %113 = shrui %112, %27#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %114:2 = fork [2] %113 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %115 = ori %114#1, %24#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %118 = select %108#1[%114#0, %117] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i16>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i16>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %122 = trunci %121#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %123 = xori %103#1, %122 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %124 = trunci %123 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %125 = constant %32#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %126 = andi %124, %125 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %127 = shrui %103#0, %34#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %128 = constant %36#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %131 = cmpi eq, %130, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %132:2 = fork [2] %131 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %133 = xori %121#1, %30#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %134 = select %132#0[%121#0, %133] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i16>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i16>
    %137 = shrui %136, %27#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %138:2 = fork [2] %137 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %139 = ori %138#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i16>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i16>
    %142 = select %132#1[%138#0, %141] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %143 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i4>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i4>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %147 = trunci %146#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %148 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %149 = cmpi ult, %146#1, %148 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %150:4 = fork [4] %149 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %150#1, %127 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %151 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i16>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i16>
    %153 = buffer %150#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %154, %152 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %150#0, %147 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %150#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

