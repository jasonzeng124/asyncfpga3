module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i8>
    %4 = mux %16#1 [%arg0, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %16#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %10 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i3>
    %11 = mux %16#0 [%2, %10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %13 = extui %12 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %15 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <>
    %result, %index = control_merge [%0#2, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %30 = buffer %29#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %35 = trunci %9#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %36 = xori %6#1, %35 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %38 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = buffer %6#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %41 = shrui %40, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = cmpi eq, %39, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %47 = xori %9#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %48 = buffer %9#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %49 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %50 = select %46#0[%48, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = shrui %50, %24#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %53 = ori %52#1, %21#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %54 = select %46#1[%52#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %56 = trunci %55#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %57 = xori %42#1, %56 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %58 = trunci %57 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %59 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %61 = andi %58, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %62 = shrui %42#0, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %64 = constant %34#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %65 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %66 = buffer %64, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %67 = cmpi eq, %65, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %69 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %70 = xori %55#1, %69 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %71 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %72 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %73 = select %68#0[%71, %72] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %74 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %75 = shrui %73, %74 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %77 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %78 = ori %76#1, %77 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %79 = select %68#1[%76#0, %78] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %80:3 = fork [3] %79 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %81 = trunci %80#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %82 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i8>
    %83 = xori %82, %81 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i8>
    %85 = trunci %84 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %86 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %88 = andi %85, %87 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %89 = shrui %63#0, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %91 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %93 = cmpi eq, %88, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %95 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %96 = xori %80#1, %95 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %97 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %98 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i16>
    %99 = select %94#0[%97, %98] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %100 = buffer %24#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %101 = shrui %99, %100 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %103 = buffer %21#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %104 = ori %102#1, %103 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %105 = select %94#1[%102#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %107 = buffer %106#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %108 = trunci %107 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %109 = buffer %90#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %110 = xori %109, %108 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %111 = trunci %110 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %112 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %114 = andi %111, %113 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %115 = shrui %90#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %116 = constant %34#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %118 = cmpi eq, %114, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %119:2 = fork [2] %118 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %120 = buffer %27#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %121 = buffer %106#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %122 = xori %121, %120 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %123 = buffer %106#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i16>
    %124 = select %119#0[%123, %122] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %125 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %126 = shrui %124, %125 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %128 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %129 = ori %127#1, %128 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %130 = buffer %119#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %131 = buffer %127#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i16>
    %132 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i16>
    %133 = select %130[%131, %132] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %134 = addi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %135:2 = fork [2] %134 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %136 = trunci %135#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %137 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %138 = cmpi ult, %135#1, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %139:4 = fork [4] %138 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %140 = buffer %139#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult, %falseResult = cond_br %140, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %141 = buffer %139#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %141, %133 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %139#0, %136 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %139#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

