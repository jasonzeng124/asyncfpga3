module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %19#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = mux %19#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = mux %19#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %19#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %18 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %24:12 = fork [12] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %31:12 = fork [12] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %32 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %34 = buffer %31#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %35 = shli %33, %34 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %36 = shrui %9, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %38 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %35, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = shli %8#1, %31#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %46 = trunci %45#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %47 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %48 = shli %13#1, %24#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = shli %13#0, %31#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %51 = ori %50, %24#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %54 = cmpi ult, %43#2, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = subi %43#1, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %57 = ori %49#1, %24#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %58 = select %55#1[%43#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %60 = select %55#0[%49#0, %59] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %63 = buffer %31#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %64 = shli %58, %63 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %65 = shrui %46, %47 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %66 = trunci %65 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %67 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %68 = andi %66, %67 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %69 = buffer %68, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i2>
    %70 = extui %69 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %71 = ori %64, %70 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %74 = shli %45#1, %31#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %76 = trunci %75#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %77 = constant %28#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %78 = buffer %24#8, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %79 = shli %62#1, %78 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %81 = buffer %31#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %82 = shli %62#0, %81 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %83 = buffer %24#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %84 = ori %82, %83 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %86 = cmpi ult, %73#2, %85#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %88 = subi %73#1, %85#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %89 = buffer %24#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %90 = ori %80#1, %89 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %91 = select %87#1[%73#0, %88] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %92 = select %87#0[%80#0, %90] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %95 = buffer %31#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %96 = shli %91, %95 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %97 = shrui %76, %77 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %98 = trunci %97 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %99 = constant %26#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %100 = andi %98, %99 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %101 = extui %100 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %103 = ori %96, %102 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %106 = shli %75#1, %31#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %107:2 = fork [2] %106 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %108 = trunci %107#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %109 = constant %28#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %110 = buffer %24#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %111 = shli %94#1, %110 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %112:2 = fork [2] %111 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %113 = buffer %31#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %114 = shli %94#0, %113 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %115 = buffer %24#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %116 = ori %114, %115 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %117:2 = fork [2] %116 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %118 = cmpi ult, %105#2, %117#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %119:2 = fork [2] %118 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %120 = subi %105#1, %117#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %121 = buffer %24#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %122 = ori %112#1, %121 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %123 = select %119#1[%105#0, %120] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %124 = select %119#0[%112#0, %122] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %125:2 = fork [2] %124 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %126 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %127 = shli %123, %126 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %128 = shrui %108, %109 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %129 = trunci %128 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %130 = constant %26#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %131 = andi %129, %130 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %132 = extui %131 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %133 = buffer %132, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %134 = ori %127, %133 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %136 = shli %107#1, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %137 = buffer %24#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %138 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %139 = shli %138, %137 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %140:2 = fork [2] %139 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %141 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %142 = shli %125#0, %141 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %143 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %144 = ori %142, %143 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %147 = buffer %135#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %148 = cmpi ult, %147, %146#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %149:2 = fork [2] %148 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %150 = buffer %135#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %151 = subi %150, %146#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %152 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %153 = ori %140#1, %152 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %154 = buffer %135#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %155 = select %149#1[%154, %151] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %156 = select %149#0[%140#0, %153] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %157 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i6>
    %159:2 = fork [2] %158 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %160 = trunci %159#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %161 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %162 = cmpi ult, %159#1, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %163:5 = fork [5] %162 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %164 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %trueResult, %falseResult = cond_br %163#1, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %163#2, %156 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %163#3, %155 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %163#0, %160 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %165 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %163#4, %165 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %166:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %167 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %168 = constant %167 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %169 = shrui %166#1, %168 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %170 = xori %166#0, %169 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %171, %0#2 : <i32>, <>
  }
}

