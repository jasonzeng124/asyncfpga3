module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %29#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %7 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i64>
    %9 = mux %6 [%arg0, %8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %12 = constant %38#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %13 = buffer %29#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %14 = mux %13 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %18 = buffer %29#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %19 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %20 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i64>
    %22 = mux %19 [%3#1, %21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %23 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i5>
    %24 = mux %29#0 [%5, %23] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = extui %24 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %26 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %34:12 = fork [12] %33 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %41:12 = fork [12] %40 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %42 = buffer %41#11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %43 = shli %22, %42 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %44 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %45 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %46 = shrui %45, %12 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %47 = trunci %46 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %48 = constant %36#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %49 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i2>
    %50 = andi %49, %48 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i2>
    %52 = extui %51 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %53 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %55 = ori %54, %52 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %58:3 = fork [3] %57 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %59 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %60 = shli %59, %41#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %62 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %64 = trunci %63 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %65 = constant %38#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %66 = shli %17#1, %34#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %70 = buffer %41#9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %71 = shli %17#0, %70 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %72 = ori %71, %34#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %76 = cmpi ult, %58#2, %75#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %79 = subi %58#1, %75#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %80 = buffer %34#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %81 = ori %69#1, %80 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %82 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %83 = select %78#1[%58#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %84 = select %78#0[%69#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %88 = buffer %41#8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %89 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %91 = shli %90, %88 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %92 = shrui %64, %65 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %93 = trunci %92 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %94 = constant %36#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %95 = andi %93, %94 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %96 = extui %95 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %99 = ori %91, %98 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %103 = buffer %41#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %104 = buffer %61#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %105 = shli %104, %103 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %108:2 = fork [2] %107 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %109 = trunci %108#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %110 = constant %38#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %111 = buffer %34#8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %112 = shli %87#1, %111 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %113:2 = fork [2] %112 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %114 = buffer %41#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %115 = shli %87#0, %114 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %116 = buffer %34#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %117 = ori %115, %116 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %120:2 = fork [2] %119 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %121 = cmpi ult, %102#2, %120#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %125 = subi %102#1, %120#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %126 = buffer %34#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %128 = ori %113#1, %127 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %129 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %131 = select %124#1[%102#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %132 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %134 = select %124#0[%113#0, %133] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %137:2 = fork [2] %136 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %138 = buffer %41#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %139 = shli %131, %138 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %140 = shrui %109, %110 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %141 = trunci %140 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %142 = constant %36#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %143 = andi %141, %142 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i2>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i2>
    %146 = extui %145 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %147 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %149 = ori %148, %146 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %150:3 = fork [3] %149 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %151 = buffer %41#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %152 = shli %108#1, %151 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %155:2 = fork [2] %154 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %156 = trunci %155#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %157 = constant %38#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %158 = buffer %34#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %159 = shli %137#1, %158 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i64>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i64>
    %162:2 = fork [2] %161 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %163 = buffer %41#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %164 = shli %137#0, %163 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %165 = buffer %34#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %166 = ori %164, %165 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i64>
    %169:2 = fork [2] %168 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %170 = buffer %150#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %171 = cmpi ult, %170, %169#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %174:2 = fork [2] %173 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %175 = buffer %150#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %177 = subi %176, %169#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %178 = buffer %34#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %179 = ori %162#1, %178 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %180 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i64>
    %181 = select %174#1[%150#0, %180] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %182 = select %174#0[%162#0, %179] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %185:2 = fork [2] %184 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %186 = buffer %41#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %187 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %189 = shli %188, %186 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %190 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %191 = shrui %156, %190 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %192 = trunci %191 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %193 = constant %36#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %194 = buffer %193, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i2>
    %195 = andi %192, %194 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i2>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i2>
    %198 = extui %197 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %199 = ori %189, %198 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i64>
    %202:3 = fork [3] %201 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %203 = buffer %41#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %204 = shli %155#1, %203 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %205 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %206 = shli %185#1, %205 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i64>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i64>
    %209:2 = fork [2] %208 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %210 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %211 = shli %185#0, %210 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %212 = buffer %34#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %213 = ori %211, %212 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i64>
    %216:2 = fork [2] %215 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %217 = cmpi ult, %202#2, %216#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %220:2 = fork [2] %219 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %221 = subi %202#1, %216#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %222 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %223 = ori %209#1, %222 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %224 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i64>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i64>
    %226 = select %220#1[%202#0, %225] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %227 = select %220#0[%209#0, %223] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %228 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i6>
    %229 = addi %228, %26 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i6>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i6>
    %232:2 = fork [2] %231 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %233 = buffer %232#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i6>
    %234 = trunci %233 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %235 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %236 = cmpi ult, %232#1, %235 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %238:5 = fork [5] %237 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %238#1, %204 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %239 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i64>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i64>
    %241 = buffer %238#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %241, %240 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %242 = buffer %238#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %242, %226 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %238#0, %234 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %243 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %238#4, %244 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %245:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %246 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %247 = constant %246 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %248 = shrui %245#1, %247 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer118"} : <i64>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i64>
    %251 = xori %245#0, %250 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %252 = trunci %251 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %252, %0#2 : <i32>, <>
  }
}

