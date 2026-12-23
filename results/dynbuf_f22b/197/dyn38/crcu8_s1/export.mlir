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
    %9 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %21:4 = fork [4] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %24 = constant %23#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %28 = trunci %6#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %29 = xori %4#1, %28 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %30 = trunci %29 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %31 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %32 = andi %30, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %33 = shrui %4#0, %25#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %35 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %36 = cmpi eq, %32, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %38 = xori %6#1, %21#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %39 = select %37#0[%6#0, %38] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %40 = shrui %39, %18#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %42 = ori %41#1, %15#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %43 = select %37#1[%41#0, %42] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %45 = trunci %44#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %46 = xori %34#1, %45 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %47 = trunci %46 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %48 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %49 = andi %47, %48 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %50 = shrui %34#0, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %52 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %53 = cmpi eq, %49, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %55 = xori %44#1, %21#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %56 = select %54#0[%44#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %57 = shrui %56, %18#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %59 = ori %58#1, %15#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %60 = select %54#1[%58#0, %59] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %62 = trunci %61#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %63 = xori %51#1, %62 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %64 = trunci %63 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %65 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %66 = andi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %67 = shrui %51#0, %25#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %69 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %70 = cmpi eq, %66, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %72 = xori %61#1, %21#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %73 = select %71#0[%61#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %74 = shrui %73, %18#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %76 = ori %75#1, %15#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %77 = select %71#1[%75#0, %76] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %79 = trunci %78#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %80 = xori %68#1, %79 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %81 = trunci %80 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %82 = constant %23#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %83 = andi %81, %82 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %84 = shrui %68#0, %25#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %85 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %86 = cmpi eq, %83, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %88 = xori %78#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %89 = select %87#0[%78#0, %88] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %90 = shrui %89, %18#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %91:2 = fork [2] %90 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %92 = ori %91#1, %15#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %93 = select %87#1[%91#0, %92] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %94 = addi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i4>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i4>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %98 = trunci %97#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %99 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %100 = cmpi ult, %97#1, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %101:4 = fork [4] %100 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %102 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i8>
    %trueResult, %falseResult = cond_br %101#1, %103 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %104 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %101#2, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %101#0, %98 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %106 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %trueResult_4, %falseResult_5 = cond_br %101#3, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

