module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i64>
    %7 = mux %23#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = buffer %23#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %12 = mux %11 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = buffer %23#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %17 = mux %16 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = mux %23#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %20 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %28:12 = fork [12] %27 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %35:12 = fork [12] %34 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %36 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %38 = shli %37, %35#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %39 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %40 = shrui %39, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = trunci %40 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %42 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %43 = andi %41, %42 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %44 = extui %43 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %47 = ori %38, %46 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %49:3 = fork [3] %48 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %50 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %51 = shli %50, %35#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %53 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %55 = trunci %54 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %56 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %57 = shli %15#1, %28#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %59 = shli %15#0, %35#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %60 = ori %59, %28#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %63 = cmpi ult, %49#2, %62#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %64:2 = fork [2] %63 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %65 = subi %49#1, %62#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %66 = ori %58#1, %28#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %67 = select %64#1[%49#0, %65] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %68 = select %64#0[%58#0, %66] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %70 = buffer %35#8, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %72 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %74 = shli %73, %71 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %75 = buffer %56, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %76 = shrui %55, %75 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %77 = trunci %76 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %78 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i2>
    %80 = andi %77, %79 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %81 = extui %80 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %82 = ori %74, %81 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %86 = shli %52#1, %35#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %90 = trunci %89#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %91 = buffer %32#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %93 = buffer %28#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %94 = buffer %93, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %96 = buffer %69#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %98 = shli %97, %95 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %101 = buffer %35#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %102 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %104 = shli %103, %101 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %105 = buffer %28#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %106 = ori %104, %105 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %109:2 = fork [2] %108 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %110 = cmpi ult, %85#2, %109#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %111:2 = fork [2] %110 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %112 = subi %85#1, %109#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %113 = buffer %28#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %114 = buffer %100#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %116 = ori %115, %113 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %117 = select %111#1[%85#0, %112] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %118 = select %111#0[%100#0, %116] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %119:2 = fork [2] %118 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %120 = buffer %35#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %121 = shli %117, %120 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %122 = shrui %90, %92 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %123 = trunci %122 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %124 = buffer %30#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %126 = andi %123, %125 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %127 = extui %126 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %128 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %129 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %130 = ori %128, %129 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %133:3 = fork [3] %132 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %134 = buffer %35#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %135 = shli %89#1, %134 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %136:2 = fork [2] %135 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %137 = trunci %136#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %138 = buffer %32#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %140 = buffer %28#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %141 = shli %119#1, %140 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %142:2 = fork [2] %141 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %143 = buffer %35#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %144 = shli %119#0, %143 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %145 = buffer %28#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %146 = ori %144, %145 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %148:2 = fork [2] %147 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %149 = buffer %148#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %150 = cmpi ult, %133#2, %149 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %151:2 = fork [2] %150 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %152 = buffer %148#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %153 = subi %133#1, %152 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %154 = buffer %28#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %155 = ori %142#1, %154 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %156 = select %151#1[%133#0, %153] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %157 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %159 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %161 = select %151#0[%158, %160] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %162:2 = fork [2] %161 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %163 = buffer %35#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %164 = shli %156, %163 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %165 = shrui %137, %139 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %166 = trunci %165 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %167 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %168 = buffer %167, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i2>
    %169 = andi %166, %168 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i2>
    %171 = extui %170 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %172 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %173 = ori %172, %171 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %176:3 = fork [3] %175 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %177 = buffer %35#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %178 = shli %136#1, %177 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %179 = buffer %28#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %180 = shli %162#1, %179 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %183:2 = fork [2] %182 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %184 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %185 = shli %162#0, %184 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %186 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %187 = ori %185, %186 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %188:2 = fork [2] %187 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %189 = buffer %188#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %191 = cmpi ult, %176#2, %190 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %192:2 = fork [2] %191 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %193 = buffer %188#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %195 = subi %176#1, %194 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %196 = buffer %28#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %197 = ori %183#1, %196 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %198 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %199 = select %192#1[%176#0, %198] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %200 = select %192#0[%183#0, %197] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %201 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i6>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i6>
    %204:2 = fork [2] %203 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %205 = trunci %204#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %206 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %207 = cmpi ult, %204#1, %206 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %208:5 = fork [5] %207 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %208#1, %178 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %209 = buffer %208#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %209, %200 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %210 = buffer %208#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %210, %199 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %211 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i5>
    %212 = buffer %208#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %212, %211 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %213 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %208#4, %214 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %215:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %216 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %217 = constant %216 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %218 = shrui %215#1, %217 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %219 = xori %215#0, %218 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %220 = trunci %219 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %220, %0#2 : <i32>, <>
  }
}

