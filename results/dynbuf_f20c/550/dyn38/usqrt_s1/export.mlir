module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %24#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %12 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %13 = mux %11 [%3#0, %12] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %17 = buffer %24#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %18 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %19 = mux %17 [%3#1, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = mux %24#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %22 = extui %21 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %23 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %29:12 = fork [12] %28 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %36:12 = fork [12] %35 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %37 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %39 = shli %38, %36#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %40 = shrui %9, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = trunci %40 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %42 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %43 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i2>
    %44 = andi %43, %42 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i2>
    %46 = extui %45 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %47 = ori %39, %46 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %49 = buffer %8#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %50 = shli %49, %36#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %52 = trunci %51#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %53 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %55 = shli %16#1, %29#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %57 = shli %16#0, %36#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %58 = ori %57, %29#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %60 = cmpi ult, %48#2, %59#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %62 = subi %48#1, %59#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %63 = ori %56#1, %29#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %64 = select %61#1[%48#0, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %65 = select %61#0[%56#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %68 = shli %64, %36#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %69 = shrui %52, %54 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %70 = trunci %69 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %71 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %72 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i2>
    %73 = andi %70, %72 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %74 = extui %73 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %75 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %76 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %77 = ori %75, %76 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %79 = shli %51#1, %36#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %82 = constant %33#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %83 = buffer %29#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %84 = shli %67#1, %83 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %86 = buffer %36#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %87 = shli %67#0, %86 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %88 = buffer %29#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %89 = ori %87, %88 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %91 = cmpi ult, %78#2, %90#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %92:2 = fork [2] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %93 = subi %78#1, %90#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %94 = buffer %29#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %95 = ori %85#1, %94 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %96 = select %92#1[%78#0, %93] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %97 = select %92#0[%85#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %100 = buffer %36#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %101 = shli %96, %100 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %102 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %103 = shrui %81, %102 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %104 = trunci %103 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %105 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %107 = andi %104, %106 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %108 = extui %107 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %109 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %110 = buffer %108, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %111 = ori %109, %110 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %113:3 = fork [3] %112 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %114 = shli %80#1, %36#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %116 = trunci %115#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %117 = constant %33#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %118 = buffer %29#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %119 = shli %99#1, %118 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %120:2 = fork [2] %119 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %121 = buffer %36#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %122 = shli %99#0, %121 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %123 = buffer %29#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %124 = ori %122, %123 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %125:2 = fork [2] %124 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %126 = cmpi ult, %113#2, %125#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %128 = subi %113#1, %125#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %129 = buffer %29#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %130 = ori %120#1, %129 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %131 = select %127#1[%113#0, %128] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %132 = select %127#0[%120#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %134:2 = fork [2] %133 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %135 = buffer %36#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %136 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %137 = shli %136, %135 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %138 = buffer %117, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %139 = shrui %116, %138 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %140 = trunci %139 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %141 = buffer %31#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %143 = andi %140, %142 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i2>
    %145 = extui %144 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %146 = ori %137, %145 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %148 = shli %115#1, %36#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %149 = buffer %29#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %150 = shli %134#1, %149 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %151:2 = fork [2] %150 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %152 = buffer %36#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %153 = shli %134#0, %152 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %154 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %155 = ori %153, %154 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %156:2 = fork [2] %155 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %157 = cmpi ult, %147#2, %156#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %158:2 = fork [2] %157 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %159 = subi %147#1, %156#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %160 = buffer %29#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %161 = ori %151#1, %160 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %162 = select %158#1[%147#0, %159] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %163 = select %158#0[%151#0, %161] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %164 = addi %22, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i6>
    %166:2 = fork [2] %165 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %167 = trunci %166#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %168 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %169 = cmpi ult, %166#1, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %170:5 = fork [5] %169 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %171 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %trueResult, %falseResult = cond_br %170#1, %171 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %170#2, %163 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %170#3, %162 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %170#0, %167 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %172 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %170#4, %172 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %173 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i64>
    %174:2 = fork [2] %173 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %175 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %176 = constant %175 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %177 = shrui %174#1, %176 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %178 = xori %174#0, %177 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %179, %0#2 : <i32>, <>
  }
}

