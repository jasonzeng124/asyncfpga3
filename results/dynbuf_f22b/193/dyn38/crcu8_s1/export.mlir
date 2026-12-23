module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %12#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4:2 = fork [2] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %5 = buffer %trueResult_0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i16>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i16>
    %7 = mux %12#2 [%arg1, %6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = mux %12#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %11 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %17:4 = fork [4] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %26 = constant %25#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %30 = trunci %8#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %31 = xori %4#1, %30 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %32 = trunci %31 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %33 = constant %25#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %34 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %36 = andi %35, %33 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = buffer %4#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %39 = shrui %38, %27#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %41 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %42 = cmpi eq, %36, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %44 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %45 = xori %44, %23#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %46 = select %43#0[%8#0, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %47 = shrui %46, %20#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %49 = ori %48#1, %17#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %50 = select %43#1[%48#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %52 = trunci %51#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %53 = xori %40#1, %52 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %54 = trunci %53 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %55 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %56 = andi %54, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %57 = shrui %40#0, %27#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %59 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %60 = cmpi eq, %56, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %62 = xori %51#1, %23#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %63 = select %61#0[%51#0, %62] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %64 = shrui %63, %20#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %66 = ori %65#1, %17#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %67 = select %61#1[%65#0, %66] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %69 = trunci %68#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %70 = xori %58#1, %69 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %71 = trunci %70 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %72 = constant %25#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %73 = andi %71, %72 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %74 = shrui %58#0, %27#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %76 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %77 = cmpi eq, %73, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %79 = xori %68#1, %23#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %80 = select %78#0[%68#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %81 = shrui %80, %20#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %82:2 = fork [2] %81 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %83 = ori %82#1, %17#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %84 = select %78#1[%82#0, %83] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %86 = trunci %85#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %87 = xori %75#1, %86 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %88 = trunci %87 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %89 = constant %25#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %90 = andi %88, %89 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %91 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i8>
    %92 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i8>
    %93 = shrui %92, %91 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %94 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %95 = cmpi eq, %90, %94 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %97 = xori %85#1, %23#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %98 = select %96#0[%85#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %99 = shrui %98, %20#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %101 = ori %100#1, %17#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %102 = buffer %96#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %103 = buffer %102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %104 = buffer %100#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %106 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %108 = select %103[%105, %107] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %109 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %111 = buffer %110#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i4>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i4>
    %113 = trunci %112 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %114 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %115 = cmpi ult, %110#1, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %118#1, %93 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %118#2, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %118#0, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %119 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_4, %falseResult_5 = cond_br %118#3, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

