module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %7 = mux %23#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %23#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = buffer %23#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %16 = mux %15 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i5>
    %18 = mux %23#0 [%5, %17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %21 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %22 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <>
    %result, %index = control_merge [%0#3, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %36 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %37 = shli %36, %35#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %38 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %40 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %41 = andi %39, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %43 = ori %37, %42 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %46 = shli %9#1, %35#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %48 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %49 = trunci %48 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %50 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %51 = buffer %14#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %52 = shli %51, %28#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %54 = shli %14#0, %35#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %55 = ori %54, %28#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %58 = cmpi ult, %45#2, %57#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %60 = buffer %57#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %61 = subi %45#1, %60 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %62 = buffer %28#9, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %63 = buffer %53#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %64 = ori %63, %62 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %65 = select %59#1[%45#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %66 = buffer %59#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %67 = select %66[%53#0, %64] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %69 = buffer %35#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %70 = shli %65, %69 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %71 = shrui %49, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %72 = trunci %71 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %73 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %74 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i2>
    %75 = buffer %73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i2>
    %76 = andi %74, %75 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %77 = extui %76 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %78 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %79 = ori %78, %77 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %82 = shli %47#1, %35#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %84 = trunci %83#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %85 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %86 = buffer %28#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %87 = shli %68#1, %86 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %89 = buffer %35#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %90 = shli %68#0, %89 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %91 = buffer %28#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %92 = ori %90, %91 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %95 = cmpi ult, %81#2, %94#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %97 = subi %81#1, %94#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %98 = buffer %28#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %99 = buffer %88#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %100 = ori %99, %98 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %101 = select %96#1[%81#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %102 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %103 = select %96#0[%102, %100] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %105 = buffer %35#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %106 = shli %101, %105 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %107 = shrui %84, %85 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %108 = trunci %107 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %109 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %110 = andi %108, %109 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i2>
    %112 = extui %111 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %113 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %114 = ori %113, %112 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %115:3 = fork [3] %114 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %116 = shli %83#1, %35#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %117:2 = fork [2] %116 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %118 = trunci %117#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %119 = constant %32#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %120 = buffer %28#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %121 = shli %104#1, %120 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %123:2 = fork [2] %122 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %124 = buffer %35#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %125 = shli %104#0, %124 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %126 = buffer %28#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %127 = ori %125, %126 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %129:2 = fork [2] %128 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %130 = buffer %115#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %131 = cmpi ult, %130, %129#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %132:2 = fork [2] %131 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %133 = buffer %115#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %134 = subi %133, %129#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %135 = buffer %28#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %136 = ori %123#1, %135 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %137 = select %132#1[%115#0, %134] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %138 = select %132#0[%123#0, %136] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %139:2 = fork [2] %138 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %140 = buffer %35#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %141 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %142 = shli %141, %140 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %143 = shrui %118, %119 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %144 = trunci %143 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %145 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %146 = andi %144, %145 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %147 = extui %146 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %149 = ori %142, %148 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %150:3 = fork [3] %149 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %151 = shli %117#1, %35#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %152 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %153 = shli %139#1, %152 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %154:2 = fork [2] %153 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %155 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %156 = shli %139#0, %155 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %157 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %158 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %159 = ori %158, %157 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %160:2 = fork [2] %159 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %161 = cmpi ult, %150#2, %160#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %162:2 = fork [2] %161 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %163 = subi %150#1, %160#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %164 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %165 = buffer %154#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %166 = ori %165, %164 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %167 = buffer %150#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %168 = buffer %162#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %169 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %170 = select %168[%167, %169] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %171 = buffer %154#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %172 = select %162#0[%171, %166] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %173 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i6>
    %175:2 = fork [2] %174 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %176 = trunci %175#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %177 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %178 = cmpi ult, %175#1, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %179:5 = fork [5] %178 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %180 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %trueResult, %falseResult = cond_br %179#1, %180 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %181 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %182 = buffer %179#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %182, %181 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %183 = buffer %179#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %183, %170 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %179#0, %176 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %184 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %179#4, %184 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %185:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %186 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %187 = constant %186 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %188 = shrui %185#1, %187 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %189 = xori %185#0, %188 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %190 = trunci %189 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %190, %0#2 : <i32>, <>
  }
}

