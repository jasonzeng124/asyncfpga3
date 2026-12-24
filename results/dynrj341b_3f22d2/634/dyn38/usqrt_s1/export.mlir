module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %16#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %9 = constant %25#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %10 = mux %16#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %12 = mux %16#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %16#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %15 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %21:12 = fork [12] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %28:12 = fork [12] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %29 = shli %12, %28#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %30 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %32 = shrui %31, %9 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %33 = trunci %32 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %34 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %35 = andi %33, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i2>
    %37 = extui %36 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %38 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %39 = ori %38, %37 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %41:3 = fork [3] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %42 = buffer %7#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %44 = buffer %28#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %46 = shli %43, %45 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %48 = trunci %47#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %49 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %50 = shli %11#1, %21#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = shli %11#0, %28#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %53 = buffer %21#10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %54 = ori %52, %53 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %58 = buffer %41#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %59 = cmpi ult, %58, %57#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %61 = buffer %41#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %62 = subi %61, %57#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %63 = buffer %21#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %64 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %66 = ori %65, %63 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %67 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %68 = select %60#1[%67, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %69 = select %60#0[%51#0, %66] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %73 = buffer %28#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %74 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %75 = shli %74, %73 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %76 = shrui %48, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %77 = trunci %76 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %78 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %79 = andi %77, %78 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %80 = extui %79 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %82 = ori %75, %81 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %85:3 = fork [3] %84 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %86 = buffer %28#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %87 = shli %47#1, %86 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %90 = trunci %89#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %91 = constant %25#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %92 = buffer %21#8, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %93 = shli %72#1, %92 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %95 = buffer %28#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %96 = shli %72#0, %95 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %97 = buffer %21#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %98 = ori %96, %97 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %100 = cmpi ult, %85#2, %99#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %101:2 = fork [2] %100 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %102 = subi %85#1, %99#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %103 = buffer %21#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %104 = ori %94#1, %103 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %105 = select %101#1[%85#0, %102] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %106 = select %101#0[%94#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %109:2 = fork [2] %108 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %110 = buffer %28#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %112 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %114 = shli %113, %111 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %115 = shrui %90, %91 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %116 = trunci %115 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %117 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %118 = andi %116, %117 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %119 = extui %118 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %122 = ori %114, %121 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %123:3 = fork [3] %122 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %124 = buffer %28#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %125 = shli %89#1, %124 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %127 = trunci %126#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %128 = constant %25#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %129 = buffer %21#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %130 = shli %109#1, %129 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %131:2 = fork [2] %130 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %132 = buffer %28#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %133 = shli %109#0, %132 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %134 = buffer %21#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %135 = ori %133, %134 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %136:2 = fork [2] %135 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %137 = cmpi ult, %123#2, %136#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %138:2 = fork [2] %137 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %139 = subi %123#1, %136#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %140 = buffer %21#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %141 = ori %131#1, %140 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %142 = select %138#1[%123#0, %139] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %143 = select %138#0[%131#0, %141] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %146:2 = fork [2] %145 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %147 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %148 = shli %142, %147 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %149 = shrui %127, %128 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %150 = trunci %149 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %151 = constant %23#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %152 = andi %150, %151 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i2>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i2>
    %155 = extui %154 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %156 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %158 = ori %157, %155 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %159:3 = fork [3] %158 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %160 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %161 = buffer %126#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %162 = shli %161, %160 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %163 = buffer %21#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %164 = shli %146#1, %163 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %165:2 = fork [2] %164 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %166 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %167 = shli %146#0, %166 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %168 = buffer %21#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %169 = ori %167, %168 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %170:2 = fork [2] %169 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %171 = cmpi ult, %159#2, %170#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %172:2 = fork [2] %171 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %173 = subi %159#1, %170#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %174 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %175 = ori %165#1, %174 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %176 = select %172#1[%159#0, %173] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %177 = select %172#0[%165#0, %175] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %178 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i6>
    %180:2 = fork [2] %179 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %181 = trunci %180#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %182 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %183 = cmpi ult, %180#1, %182 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %186:5 = fork [5] %185 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %186#1, %162 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %187 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %186#2, %188 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %189 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %trueResult_2, %falseResult_3 = cond_br %186#3, %190 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %191 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %186#0, %191 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %192 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %186#4, %193 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %194:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %195 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %196 = constant %195 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %197 = shrui %194#1, %196 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %198 = xori %194#0, %197 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %199, %0#2 : <i32>, <>
  }
}

