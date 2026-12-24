module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %13#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %6 = mux %13#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = mux %13#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i3>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %12 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %27 = constant %26#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %31 = trunci %8#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %32 = xori %5#1, %31 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i8>
    %34 = trunci %33 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %35 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %37 = andi %34, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = shrui %5#0, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %40 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %41 = cmpi eq, %37, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %43 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %44 = xori %43, %24#1 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %45 = select %42#0[%8#0, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %46 = shrui %45, %21#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %49 = ori %48#1, %18#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %50 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %51 = select %50[%48#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %53 = trunci %52#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %54 = buffer %39#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i8>
    %55 = xori %54, %53 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i8>
    %57 = trunci %56 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %58 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %60 = andi %57, %59 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %61 = shrui %39#0, %28#0 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %62 = buffer %30#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %64 = cmpi eq, %60, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %66 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %67 = xori %52#1, %66 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %69 = select %65#0[%52#0, %68] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %70 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %71 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i16>
    %72 = shrui %71, %70 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %73:2 = fork [2] %72 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i16>
    %74 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %75 = ori %73#1, %74 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %76 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %77 = select %76[%73#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %78 = addi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i4>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i4>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i4> to <i3>
    %82 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -8 : i4} : <>, <i4>
    %83 = cmpi ult, %80#1, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i4>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %85 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i8>
    %trueResult, %falseResult = cond_br %84#1, %85 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %86 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %84#2, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %84#0, %81 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %87 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_4, %falseResult_5 = cond_br %84#3, %87 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

