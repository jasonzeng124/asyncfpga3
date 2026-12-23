module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %7 = mux %23#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %13 = mux %23#2 [%3#0, %12] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = mux %23#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i5>
    %18 = mux %23#0 [%5, %17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %20 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %21 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <>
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
    %36 = shli %15, %35#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %37 = shrui %9, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %39 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %36, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = buffer %8#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %45 = shli %44, %35#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %48 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %49 = shli %14#1, %28#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %51 = shli %14#0, %35#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %52 = ori %51, %28#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %54 = cmpi ult, %43#2, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = subi %43#1, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %57 = ori %50#1, %28#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %58 = select %55#1[%43#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = select %55#0[%50#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %61 = buffer %35#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %62 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %63 = shli %62, %61 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %64 = shrui %47, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %65 = trunci %64 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %66 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %67 = andi %65, %66 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %68 = extui %67 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %69 = ori %63, %68 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %72:3 = fork [3] %71 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %73 = shli %46#1, %35#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %75 = trunci %74#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %76 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %77 = buffer %28#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %78 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %80 = shli %79, %77 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %81:2 = fork [2] %80 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %82 = shli %60#0, %35#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %83 = buffer %28#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %86 = ori %85, %83 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %88 = cmpi ult, %72#2, %87#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %90 = subi %72#1, %87#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %91 = buffer %28#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %92 = ori %81#1, %91 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %93 = select %89#1[%72#0, %90] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %94 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %95 = select %89#0[%81#0, %94] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %97 = buffer %35#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %98 = buffer %93, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %99 = shli %98, %97 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %100 = shrui %75, %76 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %101 = trunci %100 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %102 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %103 = andi %101, %102 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i2>
    %105 = extui %104 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %106 = ori %99, %105 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %108 = shli %74#1, %35#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %111 = trunci %110#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %112 = constant %32#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %113 = buffer %28#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %114 = shli %96#1, %113 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %116 = buffer %35#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %117 = shli %96#0, %116 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %118 = buffer %28#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %119 = ori %117, %118 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %120:2 = fork [2] %119 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %121 = cmpi ult, %107#2, %120#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %122:2 = fork [2] %121 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %123 = subi %107#1, %120#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %124 = buffer %28#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %125 = ori %115#1, %124 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %126 = select %122#1[%107#0, %123] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %127 = select %122#0[%115#0, %125] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %129:2 = fork [2] %128 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %130 = buffer %35#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %131 = shli %126, %130 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %132 = shrui %111, %112 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %133 = trunci %132 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %134 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %135 = andi %133, %134 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %136 = buffer %135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i2>
    %137 = extui %136 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %138 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %139 = ori %138, %137 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %140:3 = fork [3] %139 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %141 = shli %110#1, %35#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %142 = buffer %28#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %143 = shli %129#1, %142 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %144:2 = fork [2] %143 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %145 = buffer %35#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %146 = shli %129#0, %145 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %147 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %148 = ori %146, %147 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %149:2 = fork [2] %148 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %150 = cmpi ult, %140#2, %149#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %151:2 = fork [2] %150 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %152 = subi %140#1, %149#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %153 = buffer %28#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %154 = ori %144#1, %153 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %155 = select %151#1[%140#0, %152] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %156 = select %151#0[%144#0, %154] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %157 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %158:2 = fork [2] %157 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %159 = buffer %158#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i6>
    %160 = trunci %159 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %161 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %162 = cmpi ult, %158#1, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %163:5 = fork [5] %162 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %163#1, %141 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %164 = buffer %163#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %164, %156 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %165 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %167 = buffer %163#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %167, %166 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %168 = buffer %163#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %168, %160 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %163#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %169:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %170 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %171 = constant %170 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %172 = shrui %169#1, %171 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %173 = xori %169#0, %172 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %174, %0#2 : <i32>, <>
  }
}

