module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %3 = mux %17#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %7 = buffer %17#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %8 = mux %7 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %12 = mux %17#0 [%2, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i3>
    %15 = extui %14 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %16 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%0#2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30:5 = fork [5] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %31 = constant %30#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %35 = trunci %11#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %36 = xori %6#1, %35 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %38 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = shrui %6#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %42 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %43 = cmpi eq, %39, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %45 = xori %11#1, %28#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %46 = select %44#0[%11#0, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %47 = shrui %46, %25#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %49 = ori %48#1, %22#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %50 = select %44#1[%48#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %52 = trunci %51#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %53 = xori %41#1, %52 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i8>
    %55 = trunci %54 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %56 = buffer %30#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %58 = andi %55, %57 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %59 = shrui %41#0, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %61 = constant %34#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %62 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %63 = cmpi eq, %58, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %64:2 = fork [2] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %65 = xori %51#1, %28#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %66 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i16>
    %67 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i16>
    %68 = select %64#0[%66, %67] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %69 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i16>
    %70 = shrui %68, %69 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %72 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i16>
    %73 = ori %71#1, %72 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %74 = select %64#1[%71#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i16>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %77 = trunci %76#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %78 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i8>
    %79 = xori %78, %77 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %80 = trunci %79 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %81 = buffer %30#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %83 = andi %80, %82 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %84 = shrui %60#0, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %86 = buffer %34#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %88 = cmpi eq, %83, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %90 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i16>
    %91 = xori %76#1, %90 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %92 = select %89#0[%76#0, %91] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %93 = buffer %25#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %94 = shrui %92, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %96 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i16>
    %97 = ori %95#1, %96 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %98 = select %89#1[%95#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i16>
    %100:3 = fork [3] %99 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %101 = trunci %100#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %102 = buffer %85#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %103 = xori %102, %101 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %104 = trunci %103 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %105 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %107 = andi %104, %106 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %108 = shrui %85#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %109 = buffer %34#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %111 = cmpi eq, %107, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %112:2 = fork [2] %111 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %113 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i16>
    %114 = xori %100#1, %113 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %115 = select %112#0[%100#0, %114] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %116 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %117 = shrui %115, %116 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %119 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i16>
    %120 = ori %118#1, %119 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %121 = select %112#1[%118#0, %120] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %122 = addi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %123:2 = fork [2] %122 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %124 = trunci %123#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %125 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %126 = cmpi ult, %123#1, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %127:4 = fork [4] %126 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %127#1, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %128 = buffer %127#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %128, %121 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %127#0, %124 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %129 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_4, %falseResult_5 = cond_br %127#3, %129 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_1, %0#1 : <i16>, <>
  }
}

