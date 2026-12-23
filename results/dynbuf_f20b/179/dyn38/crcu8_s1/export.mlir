module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i8>
    %4 = mux %16#1 [%arg0, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %16#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i16>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %10 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i3>
    %11 = mux %16#0 [%2, %10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i3>
    %13 = extui %12 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %15 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <>
    %result, %index = control_merge [%0#2, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %34 = trunci %9#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %35 = xori %6#1, %34 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %37 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = shrui %6#0, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %41 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %42 = cmpi eq, %38, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %44 = xori %9#1, %27#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %45 = select %43#0[%9#0, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %46 = shrui %45, %24#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %49 = ori %48#1, %21#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %50 = buffer %43#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %51 = select %50[%48#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %53 = trunci %52#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %54 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i8>
    %55 = xori %54, %53 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i8>
    %57 = trunci %56 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %58 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %59 = buffer %58, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %60 = andi %57, %59 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %61 = shrui %40#0, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %62 = constant %33#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %63 = buffer %62, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %64 = cmpi eq, %60, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %66 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %67 = buffer %52#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %68 = xori %67, %66 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %69 = select %65#0[%52#0, %68] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %70 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %71 = shrui %69, %70 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %73 = buffer %21#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %74 = ori %72#1, %73 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %75 = select %65#1[%72#0, %74] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %76 = addi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %78 = trunci %77#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %79 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %80 = cmpi ult, %77#1, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %81#1, %61 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %82 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %83 = buffer %81#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %83, %82 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %81#0, %78 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %81#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

