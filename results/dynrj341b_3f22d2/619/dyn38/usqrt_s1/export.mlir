module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %8 = mux %30#1 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %13 = constant %39#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %14 = buffer %30#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %15 = mux %14 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %19 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %20 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %22 = mux %19 [%3#1, %21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %23 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i5>
    %24 = mux %30#0 [%5, %23] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %26 = extui %25 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %27 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %28 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <>
    %result, %index = control_merge [%0#3, %29]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %35:6 = fork [6] %34 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %42:6 = fork [6] %41 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %43 = shli %22, %42#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %44 = shrui %12, %13 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %45 = trunci %44 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %46 = constant %37#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %47 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i2>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i2>
    %49 = andi %48, %46 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %50 = extui %49 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %51 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %53 = ori %52, %50 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %57 = shli %11#1, %42#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %61 = trunci %60#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %62 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %64 = shli %18#1, %35#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %66 = buffer %42#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %67 = shli %18#0, %66 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %68 = ori %67, %35#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %72 = cmpi ult, %56#2, %71#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %75 = subi %56#1, %71#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %76 = buffer %35#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %77 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %79 = ori %78, %76 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %80 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %81 = select %74#1[%56#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %82 = select %74#0[%65#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %86 = buffer %42#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %87 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %89 = shli %88, %86 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %90 = shrui %61, %63 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %91 = trunci %90 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %92 = constant %37#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %93 = andi %91, %92 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i2>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i2>
    %96 = extui %95 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %97 = ori %89, %96 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %100:3 = fork [3] %99 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %101 = buffer %42#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %102 = shli %60#1, %101 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %103 = buffer %35#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %104 = shli %85#1, %103 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %105:2 = fork [2] %104 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %106 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %107 = shli %85#0, %106 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %108 = buffer %35#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %109 = ori %107, %108 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %112:2 = fork [2] %111 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %113 = cmpi ult, %100#2, %112#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %117 = subi %100#1, %112#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %118 = buffer %35#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %119 = buffer %105#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %121 = ori %120, %118 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %122 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %124 = select %116#1[%100#0, %123] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %125 = select %116#0[%105#0, %121] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %126 = addi %26, %27 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i6>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i6>
    %129:2 = fork [2] %128 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %130 = buffer %129#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i6>
    %131 = trunci %130 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %132 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %133 = cmpi ult, %129#1, %132 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %135:5 = fork [5] %134 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %135#1, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %136 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %138 = buffer %135#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %138, %137 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %139 = buffer %135#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %139, %124 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %135#0, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %140 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %135#4, %140 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %141:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %142 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %143 = constant %142 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %144 = shrui %141#1, %143 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i64>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i64>
    %147 = xori %141#0, %146 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %148, %0#2 : <i32>, <>
  }
}

