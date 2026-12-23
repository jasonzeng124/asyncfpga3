module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %16#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %16#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = mux %16#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %34 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %35 = xori %6#1, %34 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %37 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = shrui %6#0, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %41 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %42 = cmpi eq, %38, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %44 = xori %10#1, %27#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %45 = select %43#0[%10#0, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %46 = shrui %45, %24#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %48 = ori %47#1, %21#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %49 = select %43#1[%47#0, %48] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %51 = trunci %50#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %52 = xori %40#1, %51 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %53 = trunci %52 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %54 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %55 = andi %53, %54 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %56 = shrui %40#0, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %57 = constant %33#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %58 = cmpi eq, %55, %57 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %60 = xori %50#1, %27#0 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %61 = select %59#0[%50#0, %60] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %62 = shrui %61, %24#0 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %64 = ori %63#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %65 = select %59#1[%63#0, %64] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %66 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %69 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %70 = cmpi ult, %67#1, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %71#1, %56 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %71#2, %65 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %71#0, %68 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %72 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_4, %falseResult_5 = cond_br %71#3, %73 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    %74 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i16>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i16>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %75, %0#1 : <i16>, <>
  }
}

