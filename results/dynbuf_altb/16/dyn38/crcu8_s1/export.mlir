module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %10#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4:2 = fork [2] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %5 = mux %10#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %7 = mux %10#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %9 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %24 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %28 = trunci %6#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %29 = xori %4#1, %28 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %30 = trunci %29 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %31 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %32 = andi %30, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %33 = shrui %4#0, %25#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %35 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %36 = cmpi eq, %32, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %38 = xori %6#1, %21#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %39 = select %37#0[%6#0, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %40 = shrui %39, %18#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %42 = ori %41#1, %15#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %43 = select %37#1[%41#0, %42] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %45 = trunci %44#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %46 = xori %34#1, %45 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %47 = trunci %46 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %48 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %49 = andi %47, %48 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50 = shrui %34#0, %25#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %51 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %52 = cmpi eq, %49, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %54 = xori %44#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %55 = select %53#0[%44#0, %54] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %56 = shrui %55, %18#0 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %58 = ori %57#1, %15#0 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %59 = select %53#1[%57#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %60 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i4>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i4>
    %62 = addi %61, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %64 = trunci %63#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %65 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %66 = cmpi ult, %63#1, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %68 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i8>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i8>
    %trueResult, %falseResult = cond_br %67#1, %69 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %70 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %67#2, %71 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %67#0, %64 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %72 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_4, %falseResult_5 = cond_br %67#3, %73 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

