module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %22#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %22#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %22#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %22#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i5>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %21 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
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
    %38 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %40 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %41 = andi %39, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %43 = ori %37, %42 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %46 = shli %9#1, %34#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %48 = trunci %47#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %49 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %50 = shli %15#1, %27#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = shli %15#0, %34#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %53 = ori %52, %27#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %56 = cmpi ult, %45#2, %55#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %58 = subi %45#1, %55#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %59 = ori %51#1, %27#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %60 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %61 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %62 = select %60[%45#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %63 = buffer %59, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %64 = select %57#0[%51#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %67 = buffer %34#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %68 = shli %62, %67 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %69 = shrui %48, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %70 = trunci %69 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %71 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %72 = andi %70, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %73 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i2>
    %74 = extui %73 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %75 = ori %68, %74 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %77:3 = fork [3] %76 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %78 = shli %47#1, %34#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %80 = trunci %79#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %81 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %82 = buffer %27#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %83 = shli %66#1, %82 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %84:2 = fork [2] %83 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %85 = buffer %34#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %86 = shli %66#0, %85 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %87 = buffer %27#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %88 = ori %86, %87 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %91 = cmpi ult, %77#2, %90#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %92:2 = fork [2] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %93 = subi %77#1, %90#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %94 = buffer %27#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %95 = ori %84#1, %94 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %96 = buffer %92#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %97 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %98 = select %96[%77#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %99 = buffer %95, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %100 = select %92#0[%84#0, %99] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %103 = buffer %34#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %104 = shli %98, %103 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %105 = shrui %80, %81 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %106 = trunci %105 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %107 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %108 = andi %106, %107 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %109 = extui %108 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %110 = buffer %109, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %111 = ori %104, %110 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %113:3 = fork [3] %112 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %114 = shli %79#1, %34#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %116 = trunci %115#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %117 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %118 = buffer %27#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %119 = buffer %102#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %120 = shli %119, %118 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %122 = buffer %34#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %123 = shli %102#0, %122 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %124 = buffer %27#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %125 = ori %123, %124 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %128 = cmpi ult, %113#2, %127#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %129:2 = fork [2] %128 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %130 = subi %113#1, %127#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %131 = buffer %27#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %132 = ori %121#1, %131 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %133 = buffer %129#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %134 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %135 = select %133[%113#0, %134] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %136 = select %129#0[%121#0, %132] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %138:2 = fork [2] %137 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %139 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %140 = shli %135, %139 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %141 = shrui %116, %117 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %142 = trunci %141 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %143 = buffer %29#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %145 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i2>
    %146 = andi %145, %144 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %147 = extui %146 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %148 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %149 = ori %140, %148 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %151:3 = fork [3] %150 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %152 = shli %115#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %153 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %154 = shli %138#1, %153 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %155:2 = fork [2] %154 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %156 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %157 = shli %138#0, %156 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %158 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %159 = ori %157, %158 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %161:2 = fork [2] %160 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %162 = cmpi ult, %151#2, %161#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %164:2 = fork [2] %163 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %165 = subi %151#1, %161#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %166 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %167 = ori %155#1, %166 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %168 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %169 = select %164#1[%151#0, %168] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %170 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %171 = select %164#0[%155#0, %170] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %172 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i6>
    %174:2 = fork [2] %173 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %175 = trunci %174#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %176 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %177 = cmpi ult, %174#1, %176 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %178:5 = fork [5] %177 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %179 = buffer %152, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %trueResult, %falseResult = cond_br %178#1, %179 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %178#2, %171 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %178#3, %169 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %178#0, %175 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %180 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %178#4, %180 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %181 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i64>
    %182:2 = fork [2] %181 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %183 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %184 = constant %183 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %185 = shrui %182#1, %184 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %186 = xori %182#0, %185 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %187 = trunci %186 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %187, %0#2 : <i32>, <>
  }
}

