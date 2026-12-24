module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %20#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %20#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %13 = mux %12 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = buffer %20#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %16 = mux %15 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %20#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %25:12 = fork [12] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %32:12 = fork [12] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %33 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %34 = buffer %32#11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %35 = shli %33, %34 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %36 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %38 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %35, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43 = buffer %42, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %45 = shli %9#1, %32#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %48 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %49 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %50 = shli %49, %25#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %53 = shli %14#0, %32#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %56 = ori %55, %25#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %58 = buffer %44#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %59 = cmpi ult, %58, %57#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %61 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %62 = subi %61, %57#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %63 = ori %52#1, %25#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %64 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %65 = select %60#1[%64, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %66 = select %60#0[%52#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %68 = buffer %32#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %69 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %70 = buffer %69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %71 = shli %70, %68 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %72 = shrui %47, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %73 = trunci %72 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %74 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %75 = andi %73, %74 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %76 = extui %75 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %77 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %78 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %79 = ori %77, %78 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %82 = shli %46#1, %32#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %84 = trunci %83#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %85 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %86 = shli %67#1, %25#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %88 = buffer %32#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %89 = shli %67#0, %88 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %90 = ori %89, %25#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %94 = cmpi ult, %81#2, %93#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %96 = subi %81#1, %93#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %97 = buffer %87#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %98 = ori %97, %25#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %99 = select %95#1[%81#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %100 = buffer %98, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %101 = select %95#0[%87#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %103 = buffer %32#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %104 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %105 = buffer %104, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %106 = shli %105, %103 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %107 = shrui %84, %85 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %108 = trunci %107 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %109 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %110 = andi %108, %109 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %111 = extui %110 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %113 = ori %106, %112 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %116 = shli %83#1, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %117:2 = fork [2] %116 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %118 = trunci %117#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %119 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %120 = buffer %25#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %121 = buffer %102#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %123 = shli %122, %120 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %125 = buffer %32#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %126 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %128 = shli %127, %125 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %129 = buffer %25#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %130 = ori %128, %129 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %131:2 = fork [2] %130 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %132 = cmpi ult, %115#2, %131#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %134:2 = fork [2] %133 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %135 = subi %115#1, %131#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %136 = buffer %25#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %137 = ori %124#1, %136 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %138 = select %134#1[%115#0, %135] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %139 = select %134#0[%124#0, %137] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %140:2 = fork [2] %139 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %141 = buffer %32#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %142 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %143 = shli %142, %141 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %144 = shrui %118, %119 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %145 = trunci %144 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %146 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %147 = andi %145, %146 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %148 = extui %147 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %149 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %150 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %152 = ori %149, %151 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %153:3 = fork [3] %152 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %154 = shli %117#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %155 = buffer %25#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %156 = buffer %140#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %157 = shli %156, %155 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %159:2 = fork [2] %158 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %160 = buffer %32#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %161 = shli %140#0, %160 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %162 = buffer %25#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %163 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %165 = ori %164, %162 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %166:2 = fork [2] %165 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %167 = cmpi ult, %153#2, %166#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %168:2 = fork [2] %167 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %169 = subi %153#1, %166#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %170 = buffer %25#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %171 = ori %159#1, %170 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %172 = select %168#1[%153#0, %169] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %173 = buffer %168#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %175 = select %174[%159#0, %171] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %176 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i6>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i6>
    %179:2 = fork [2] %178 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %180 = trunci %179#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %181 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %182 = cmpi ult, %179#1, %181 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %183:5 = fork [5] %182 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %183#1, %154 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %184 = buffer %183#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %184, %175 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %185 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %187 = buffer %183#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %187, %186 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %183#0, %180 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %188 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %183#4, %189 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %190:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %191 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %192 = constant %191 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %193 = shrui %190#1, %192 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %194 = xori %190#0, %193 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %195, %0#2 : <i32>, <>
  }
}

