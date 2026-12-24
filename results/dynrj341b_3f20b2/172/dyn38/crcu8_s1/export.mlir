module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i8>
    %4 = mux %17#1 [%arg0, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %8 = mux %17#2 [%arg1, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i3>
    %12 = mux %17#0 [%2, %11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %result, %index = control_merge [%0#2, %16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %31 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %35 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %36 = xori %6#1, %35 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %38 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = shrui %6#0, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %42 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %43 = cmpi eq, %39, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %45 = xori %10#1, %28#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %46 = select %44#0[%10#0, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %47 = shrui %46, %25#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %49 = ori %48#1, %22#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %50 = select %44#1[%48#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %52 = trunci %51#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %53 = xori %41#1, %52 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %54 = trunci %53 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %55 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %56 = andi %54, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %57 = shrui %41#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %58 = constant %34#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %59 = cmpi eq, %56, %58 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %61 = xori %51#1, %28#0 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %62 = select %60#0[%51#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %63 = shrui %62, %25#0 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %64:2 = fork [2] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %65 = ori %64#1, %22#0 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %66 = select %60#1[%64#0, %65] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %67 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %69 = trunci %68#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %70 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %71 = cmpi ult, %68#1, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %72:4 = fork [4] %71 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult, %falseResult = cond_br %72#1, %57 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %72#2, %66 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %72#0, %69 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %72#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

