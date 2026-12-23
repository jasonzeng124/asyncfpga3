module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i8>
    %4 = mux %11#1 [%arg0, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %6 = mux %11#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %8 = mux %11#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %9 = extui %8 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %10 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %25 = buffer %24#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %30 = buffer %7#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %32 = trunci %31 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %33 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i8>
    %35 = xori %34, %32 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %37 = constant %24#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = buffer %5#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %41 = shrui %40, %27#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = cmpi eq, %38, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %46 = xori %7#1, %22#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %47 = buffer %7#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %49 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %51 = select %45#0[%48, %50] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %52 = shrui %51, %19#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i16>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i16>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %56 = ori %55#1, %16#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %57 = buffer %45#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %59 = select %58[%55#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %61 = trunci %60#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %62 = xori %42#1, %61 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %63 = trunci %62 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %64 = buffer %24#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %66 = andi %63, %65 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %67 = shrui %42#0, %27#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %68 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %69 = buffer %68, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %70 = cmpi eq, %66, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %72 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %73 = xori %60#1, %72 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %74 = select %71#0[%60#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %75 = buffer %19#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %76 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i16>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i16>
    %78 = shrui %77, %75 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %80 = buffer %16#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %81 = ori %79#1, %80 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %82 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %84 = select %83[%79#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %85 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i4>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i4>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %90 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %91 = cmpi ult, %88#1, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %93 = buffer %67, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i8>
    %trueResult, %falseResult = cond_br %92#1, %93 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %92#2, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %92#0, %89 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %94 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_4, %falseResult_5 = cond_br %92#3, %95 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

