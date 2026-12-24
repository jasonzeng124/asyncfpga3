module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i3>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %12 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %21:4 = fork [4] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %27 = constant %26#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %31 = trunci %8#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %32 = xori %5#1, %31 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %33 = trunci %32 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %34 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %35 = andi %33, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %36 = shrui %5#0, %28#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %38 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %39 = cmpi eq, %35, %38 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %41 = xori %8#1, %24#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %42 = select %40#0[%8#0, %41] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %43 = shrui %42, %21#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %45 = ori %44#1, %18#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %46 = select %40#1[%44#0, %45] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %47:3 = fork [3] %46 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %48 = trunci %47#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %49 = xori %37#1, %48 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %50 = trunci %49 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %51 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %52 = andi %50, %51 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %53 = shrui %37#0, %28#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %55 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %56 = cmpi eq, %52, %55 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %58 = xori %47#1, %24#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %59 = select %57#0[%47#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %60 = shrui %59, %21#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %62 = ori %61#1, %18#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %63 = select %57#1[%61#0, %62] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %65 = trunci %64#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %66 = xori %54#1, %65 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %67 = trunci %66 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %68 = constant %26#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %69 = andi %67, %68 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %70 = shrui %54#0, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %72 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %73 = cmpi eq, %69, %72 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %75 = xori %64#1, %24#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %76 = select %74#0[%64#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %77 = shrui %76, %21#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %79 = ori %78#1, %18#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %80 = select %74#1[%78#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %82 = trunci %81#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %83 = xori %71#1, %82 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %84 = trunci %83 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %85 = constant %26#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %86 = andi %84, %85 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %87 = shrui %71#0, %28#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %88 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %89 = cmpi eq, %86, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %91 = xori %81#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %92 = select %90#0[%81#0, %91] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %93 = shrui %92, %21#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %95 = ori %94#1, %18#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %96 = select %90#1[%94#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %97 = addi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i4>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %100 = trunci %99#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %101 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %102 = cmpi ult, %99#1, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %104 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i8>
    %trueResult, %falseResult = cond_br %103#1, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %105 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %trueResult_0, %falseResult_1 = cond_br %103#2, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %103#0, %100 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %106 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_4, %falseResult_5 = cond_br %103#3, %106 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

