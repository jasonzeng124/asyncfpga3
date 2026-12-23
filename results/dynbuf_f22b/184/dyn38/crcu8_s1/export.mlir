module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %18#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %18#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i3>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i3>
    %15 = mux %12 [%2, %14] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %16 = extui %15 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %17 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %35:2 = fork [2] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %36 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %37 = xori %6#1, %36 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %39 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = shrui %6#0, %33#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = cmpi eq, %40, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %48 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %49 = xori %48, %29#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %50 = select %47#0[%10#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = shrui %50, %26#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %53 = buffer %52#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i16>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i16>
    %55 = ori %54, %23#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %56 = buffer %47#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %57 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %59 = select %56[%58, %55] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i16>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i16>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %63 = trunci %62#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %64 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i8>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i8>
    %66 = xori %65, %63 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %67 = trunci %66 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %68 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %70 = andi %67, %69 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %71 = shrui %42#0, %33#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %72 = constant %35#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %74 = cmpi eq, %70, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %78 = buffer %29#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %79 = xori %62#1, %78 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i16>
    %81 = select %77#0[%62#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %82 = buffer %26#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %83 = shrui %81, %82 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i16>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %86 = buffer %23#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %87 = ori %85#1, %86 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %88 = buffer %77#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %89 = buffer %85#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i16>
    %90 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i16>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i16>
    %92 = select %88[%89, %91] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %93 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %95 = trunci %94#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %96 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %97 = cmpi ult, %94#1, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %101 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i8>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i8>
    %trueResult, %falseResult = cond_br %100#1, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %100#2, %92 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %103 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i3>
    %trueResult_2, %falseResult_3 = cond_br %100#0, %103 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %104 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %100#3, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

