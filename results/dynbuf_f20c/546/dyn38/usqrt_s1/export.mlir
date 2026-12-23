module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %23#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %13 = mux %12 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = buffer %23#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %17 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %18 = mux %16 [%3#1, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = mux %23#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %22 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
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
    %36 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %37 = shli %36, %35#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %38 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %40 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %41 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i2>
    %42 = andi %41, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %43 = extui %42 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %44 = ori %37, %43 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %47 = shli %9#1, %35#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %49 = trunci %48#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %50 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %51 = shli %15#1, %28#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %53 = shli %15#0, %35#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %54 = ori %53, %28#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %57 = cmpi ult, %46#2, %56#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %60 = subi %46#1, %56#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %61 = ori %52#1, %28#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %62 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %63 = select %59#1[%46#0, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %64 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %65 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %66 = select %59#0[%64, %65] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %68 = buffer %35#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %69 = shli %63, %68 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %70 = shrui %49, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %71 = trunci %70 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %72 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %73 = andi %71, %72 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %74 = extui %73 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %76 = ori %69, %75 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %79 = shli %48#1, %35#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %82 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %83 = buffer %28#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %84 = shli %67#1, %83 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %86:2 = fork [2] %85 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %87 = buffer %35#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %88 = shli %67#0, %87 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %89 = buffer %28#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %90 = ori %88, %89 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %92:2 = fork [2] %91 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %93 = cmpi ult, %78#2, %92#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %96 = subi %78#1, %92#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %97 = buffer %28#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %98 = ori %86#1, %97 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %99 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %100 = select %95#1[%78#0, %99] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %101 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %102 = select %95#0[%86#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %104 = buffer %35#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %105 = shli %100, %104 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %106 = shrui %81, %82 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %107 = trunci %106 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %108 = buffer %30#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %110 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i2>
    %111 = andi %110, %109 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %112 = extui %111 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %113 = ori %105, %112 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %114:3 = fork [3] %113 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %115 = shli %80#1, %35#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %117 = trunci %116#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %118 = constant %32#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %119 = buffer %28#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %120 = shli %103#1, %119 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %122 = buffer %35#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %123 = shli %103#0, %122 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %124 = buffer %28#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %125 = ori %123, %124 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %128 = buffer %114#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %129 = cmpi ult, %128, %127#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %131:2 = fork [2] %130 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %132 = buffer %114#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %133 = subi %132, %127#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %134 = buffer %28#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %135 = ori %121#1, %134 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %136 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %137 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %138 = select %131#1[%136, %137] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %139 = buffer %121#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %140 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %141 = select %131#0[%139, %140] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %142:2 = fork [2] %141 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %143 = buffer %35#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %144 = shli %138, %143 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %145 = shrui %117, %118 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %146 = trunci %145 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %147 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %148 = andi %146, %147 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %149 = extui %148 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %151 = ori %144, %150 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %153:3 = fork [3] %152 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %154 = shli %116#1, %35#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %155 = buffer %28#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %156 = shli %142#1, %155 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %157:2 = fork [2] %156 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %158 = buffer %35#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %159 = shli %142#0, %158 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %160 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %161 = ori %159, %160 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %163:2 = fork [2] %162 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %164 = cmpi ult, %153#2, %163#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %166:2 = fork [2] %165 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %167 = subi %153#1, %163#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %168 = buffer %28#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %169 = buffer %157#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %170 = ori %169, %168 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %171 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %172 = select %166#1[%153#0, %171] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %173 = select %166#0[%157#0, %170] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %174 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i6>
    %175 = addi %174, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i6>
    %177:2 = fork [2] %176 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %178 = trunci %177#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %179 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %180 = cmpi ult, %177#1, %179 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %182:5 = fork [5] %181 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %183 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %trueResult, %falseResult = cond_br %182#1, %183 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %184 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %185 = buffer %182#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %185, %184 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %182#3, %172 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %186 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %182#0, %186 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %187 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %182#4, %187 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %188 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i64>
    %189:2 = fork [2] %188 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %190 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %191 = constant %190 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %192 = shrui %189#1, %191 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %193 = xori %189#0, %192 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %194, %0#2 : <i32>, <>
  }
}

