module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i8>
    %5 = mux %20#1 [%arg0, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %9 = mux %20#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i3>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i3>
    %15 = mux %20#0 [%2, %14] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %16 = extui %15 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %17 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %18 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <>
    %result, %index = control_merge [%0#2, %19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %34 = constant %33#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %35:2 = fork [2] %34 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %38 = trunci %12#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %39 = xori %8#1, %38 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %40 = trunci %39 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %41 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %42 = andi %40, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %43 = shrui %8#0, %35#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i8>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i8>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %47 = constant %37#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %48 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %50 = cmpi eq, %49, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %52 = buffer %12#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %53 = xori %52, %31#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %54 = select %51#0[%12#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i16>
    %57 = shrui %56, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %59 = ori %58#1, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %60 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %61 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i16>
    %62 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i16>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i16>
    %64 = select %60[%61, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i16>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %67 = trunci %66#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %68 = xori %46#1, %67 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i8>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %71 = trunci %70 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %72 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %74 = andi %71, %73 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %75 = buffer %35#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i8>
    %76 = shrui %46#0, %75 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %77 = buffer %37#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %79 = cmpi eq, %74, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %81 = buffer %31#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %82 = buffer %66#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i16>
    %83 = xori %82, %81 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %84 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i16>
    %85 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %87 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %89 = select %86[%84, %88] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %90 = buffer %28#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %91 = shrui %89, %90 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i16>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %95 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %96 = ori %94#1, %95 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %97 = buffer %80#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %99 = select %98[%94#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %100 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i4>
    %101 = addi %100, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i4>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i4>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %105 = trunci %104#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %106 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %107 = cmpi ult, %104#1, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %108#1, %76 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %109 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i16>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i16>
    %111 = buffer %108#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %112, %110 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %108#0, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %113 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %108#3, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

