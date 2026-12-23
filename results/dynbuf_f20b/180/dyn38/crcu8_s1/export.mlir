module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %15#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %15#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = mux %15#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %13 = extui %12 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %14 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28:3 = fork [3] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %29 = constant %28#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %33 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %34 = xori %6#1, %33 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %36 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %37 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = shrui %6#0, %30#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %40 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %41 = cmpi eq, %37, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %43 = xori %10#1, %26#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %44 = select %42#0[%10#0, %43] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %45 = shrui %44, %23#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %47 = ori %46#1, %20#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %48 = select %42#1[%46#0, %47] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %49:3 = fork [3] %48 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %50 = trunci %49#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %51 = xori %39#1, %50 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %52 = trunci %51 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %53 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %55 = buffer %53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %56 = andi %54, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %57 = shrui %39#0, %30#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %58 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %60 = cmpi eq, %56, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %62 = xori %49#1, %26#0 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %63 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %64 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %65 = select %61#0[%63, %64] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %66 = buffer %23#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %67 = shrui %65, %66 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %69 = buffer %20#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %70 = ori %68#1, %69 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %71 = select %61#1[%68#0, %70] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %72 = addi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i4>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %75 = trunci %74#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %76 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %77 = cmpi ult, %74#1, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %79 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i8>
    %trueResult, %falseResult = cond_br %78#1, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %78#2, %71 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %78#0, %75 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %80 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_4, %falseResult_5 = cond_br %78#3, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

