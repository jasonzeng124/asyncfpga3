module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %5 = mux %18#1 [%arg0, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %9 = mux %18#2 [%arg1, %8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i3>
    %13 = mux %18#0 [%2, %12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %15 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %result, %index = control_merge [%0#2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31:5 = fork [5] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = constant %31#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %36 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %37 = xori %6#1, %36 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %39 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = shrui %6#0, %33#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %43 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = cmpi eq, %40, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %46 = xori %10#1, %29#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %47 = select %45#0[%10#0, %46] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %48 = shrui %47, %26#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %50 = ori %49#1, %23#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %51 = select %45#1[%49#0, %50] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %53 = trunci %52#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %54 = xori %42#1, %53 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %55 = trunci %54 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %56 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %57 = andi %55, %56 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %58 = shrui %42#0, %33#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %60 = constant %35#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %61 = cmpi eq, %57, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %63 = xori %52#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %64 = select %62#0[%52#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %65 = shrui %64, %26#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %67 = ori %66#1, %23#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %68 = select %62#1[%66#0, %67] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %70 = trunci %69#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %71 = xori %59#1, %70 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %72 = trunci %71 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %73 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %74 = andi %72, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75 = shrui %59#0, %33#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %77 = constant %35#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %78 = cmpi eq, %74, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %80 = xori %69#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %81 = select %79#0[%69#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %82 = shrui %81, %26#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %84 = ori %83#1, %23#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %85 = select %79#1[%83#0, %84] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %87 = trunci %86#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %88 = xori %76#1, %87 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %89 = trunci %88 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %90 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %91 = andi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %92 = shrui %76#0, %33#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %93 = constant %35#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %94 = cmpi eq, %91, %93 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %96 = xori %86#1, %29#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %97 = select %95#0[%86#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %98 = shrui %97, %26#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %100 = ori %99#1, %23#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %101 = select %95#1[%99#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %102 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %104 = trunci %103#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %105 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %106 = cmpi ult, %103#1, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %107#1, %92 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %107#2, %101 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %107#0, %104 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %107#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

