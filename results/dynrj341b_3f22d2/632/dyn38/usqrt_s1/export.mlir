module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i64>
    %8 = mux %22#1 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = buffer %9#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11 = trunci %10 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %12 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %13 = mux %22#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %22#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i5>
    %18 = mux %22#0 [%5, %17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %20 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %27:12 = fork [12] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %34:12 = fork [12] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %35 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %37 = shli %36, %34#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %38 = shrui %11, %12 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %40 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %41 = andi %39, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %45 = ori %37, %44 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %47:3 = fork [3] %46 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %48 = buffer %9#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %50 = shli %49, %34#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %52 = trunci %51#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %53 = buffer %31#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %55 = shli %15#1, %27#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %59 = shli %15#0, %34#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %60 = buffer %27#10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %61 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %62 = ori %61, %60 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %64:2 = fork [2] %63 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %65 = buffer %47#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %66 = cmpi ult, %65, %64#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %68 = buffer %47#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %69 = subi %68, %64#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %70 = buffer %27#9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %71 = ori %58#1, %70 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %72 = buffer %47#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %73 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %75 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %77 = select %74[%72, %76] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %78 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %79 = select %78[%58#0, %71] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %81 = buffer %34#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %82 = shli %77, %81 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %83 = shrui %52, %54 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %84 = trunci %83 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %85 = buffer %29#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %87 = andi %84, %86 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %88 = extui %87 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %91 = ori %82, %90 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %94:3 = fork [3] %93 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %95 = shli %51#1, %34#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %98:2 = fork [2] %97 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %100 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %102 = buffer %27#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %103 = shli %80#1, %102 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %106:2 = fork [2] %105 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %107 = buffer %34#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %108 = shli %80#0, %107 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %109 = buffer %27#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %110 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %112 = ori %111, %109 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %113:2 = fork [2] %112 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %114 = cmpi ult, %94#2, %113#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %117:2 = fork [2] %116 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %118 = buffer %94#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %119 = buffer %113#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %120 = subi %118, %119 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %121 = buffer %27#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %122 = ori %106#1, %121 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %123 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %124 = select %117#1[%94#0, %123] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %125 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %127 = select %117#0[%106#0, %126] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %128:2 = fork [2] %127 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %129 = buffer %34#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %130 = shli %124, %129 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %131 = shrui %99, %101 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %132 = trunci %131 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %133 = buffer %29#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %135 = andi %132, %134 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %136 = extui %135 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %137 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %139 = ori %138, %136 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %142:3 = fork [3] %141 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %143 = buffer %34#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %144 = shli %98#1, %143 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %145:2 = fork [2] %144 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %146 = trunci %145#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %147 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %148 = buffer %27#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %149 = buffer %128#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %151 = shli %150, %148 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %152:2 = fork [2] %151 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %153 = buffer %34#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %154 = shli %128#0, %153 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %155 = buffer %27#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %156 = ori %154, %155 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %159:2 = fork [2] %158 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %160 = cmpi ult, %142#2, %159#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %161:2 = fork [2] %160 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %162 = subi %142#1, %159#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %163 = buffer %27#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %164 = ori %152#1, %163 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %165 = select %161#1[%142#0, %162] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %166 = select %161#0[%152#0, %164] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %167:2 = fork [2] %166 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %168 = buffer %34#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %169 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %170 = shli %169, %168 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %171 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %172 = shrui %146, %171 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %173 = trunci %172 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %174 = buffer %29#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %176 = andi %173, %175 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i2>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i2>
    %179 = extui %178 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %180 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i64>
    %181 = ori %180, %179 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i64>
    %183:3 = fork [3] %182 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %184 = buffer %34#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %185 = shli %145#1, %184 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %186 = buffer %27#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %187 = buffer %186, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %189 = buffer %167#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %191 = shli %190, %188 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %192:2 = fork [2] %191 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %193 = buffer %34#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %194 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %196 = shli %195, %193 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %197 = buffer %27#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %198 = ori %196, %197 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i64>
    %201:2 = fork [2] %200 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %202 = cmpi ult, %183#2, %201#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %203:2 = fork [2] %202 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %204 = subi %183#1, %201#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %205 = buffer %27#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %206 = ori %192#1, %205 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %207 = select %203#1[%183#0, %204] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %208 = select %203#0[%192#0, %206] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %209 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i6>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i6>
    %212:2 = fork [2] %211 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %213 = buffer %212#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i6>
    %214 = trunci %213 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %215 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %216 = cmpi ult, %212#1, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %219:5 = fork [5] %218 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %219#1, %185 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %220 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %222 = buffer %219#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %222, %221 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %223 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i64>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i64>
    %225 = buffer %219#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %225, %224 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %219#0, %214 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %226 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %219#4, %227 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %228 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i64>
    %229:2 = fork [2] %228 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %230 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %231 = constant %230 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %232 = shrui %229#1, %231 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %233 = xori %229#0, %232 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %234, %0#2 : <i32>, <>
  }
}

