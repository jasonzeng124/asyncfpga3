module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %14#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = mux %14#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = mux %14#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %13 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27:3 = fork [3] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %28 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %32 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %33 = xori %6#1, %32 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %34 = trunci %33 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %35 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %36 = andi %34, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = shrui %6#0, %29#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %39 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %40 = cmpi eq, %36, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %42 = xori %10#1, %25#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %43 = select %41#0[%10#0, %42] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %44 = shrui %43, %22#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %46 = ori %45#1, %19#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %47 = select %41#1[%45#0, %46] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %49 = trunci %48#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %50 = xori %38#1, %49 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %51 = trunci %50 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %52 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %53 = andi %51, %52 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %54 = shrui %38#0, %29#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %55 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %56 = cmpi eq, %53, %55 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %58 = xori %48#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %59 = select %57#0[%48#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %60 = shrui %59, %22#0 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %62 = ori %61#1, %19#0 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %63 = select %57#1[%61#0, %62] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %64 = addi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i4>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i4>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %69 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %70 = cmpi ult, %67#1, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %71#1, %54 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %71#2, %63 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %71#0, %68 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %72 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_4, %falseResult_5 = cond_br %71#3, %73 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

