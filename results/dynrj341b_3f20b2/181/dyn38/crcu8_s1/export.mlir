module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %13#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %6 = mux %13#2 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %9 = mux %13#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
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
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i8>
    %34 = trunci %33 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %35 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %36 = andi %34, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = buffer %5#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %38 = shrui %37, %28#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %40 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %41 = cmpi eq, %36, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %43 = xori %8#1, %24#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %44 = buffer %8#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %45 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i16>
    %46 = select %42#0[%44, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %47 = shrui %46, %21#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %49 = ori %48#1, %18#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %50 = select %42#1[%48#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %52 = trunci %51#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %53 = xori %39#1, %52 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %54 = trunci %53 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %55 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %56 = andi %54, %55 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %57 = shrui %39#0, %28#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %59 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %60 = cmpi eq, %56, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %62 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %63 = xori %51#1, %62 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %64 = select %61#0[%51#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %65 = shrui %64, %21#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %67 = ori %66#1, %18#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %68 = select %61#1[%66#0, %67] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %70 = trunci %69#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %71 = xori %58#1, %70 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %72 = trunci %71 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %73 = constant %26#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %74 = andi %72, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75 = shrui %58#0, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %77 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %78 = cmpi eq, %74, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %81 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %82 = buffer %69#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i16>
    %83 = xori %82, %81 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %84 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i16>
    %85 = select %80#0[%84, %83] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %86 = buffer %21#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %87 = shrui %85, %86 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %89 = buffer %18#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %90 = ori %88#1, %89 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %91 = select %80#1[%88#0, %90] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %92:3 = fork [3] %91 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %93 = trunci %92#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %94 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i8>
    %95 = xori %94, %93 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %96 = trunci %95 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %97 = constant %26#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %99 = andi %96, %98 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %100 = shrui %76#0, %28#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %101 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %103 = cmpi eq, %99, %102 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %105 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %106 = xori %92#1, %105 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %107 = select %104#0[%92#0, %106] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %108 = buffer %21#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %109 = shrui %107, %108 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %111 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %112 = ori %110#1, %111 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %113 = select %104#1[%110#0, %112] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %114 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i4>
    %115 = addi %114, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %117 = trunci %116#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %118 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %119 = cmpi ult, %116#1, %118 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %121 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i8>
    %trueResult, %falseResult = cond_br %120#1, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %120#2, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %120#0, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %122 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %120#3, %122 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

