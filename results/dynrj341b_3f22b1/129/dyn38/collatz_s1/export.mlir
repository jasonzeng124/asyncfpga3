module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer107"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %10 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %12 = mux %11 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %18 = mux %17 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21:8 = fork [8] %20 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22 = buffer %index, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %42 = andi %16, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %45 = cmpi eq, %42, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %48 = shrsi %15#3, %47 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %51 = shli %15#2, %50 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %52 = addi %15#1, %51 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %55 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %56 = addi %55, %54 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %57 = select %45[%48, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %58 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %60:7 = fork [7] %59 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %61 = trunci %60#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %64 = addi %21#7, %63 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %67 = cmpi eq, %60#6, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %72 = andi %61, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %75 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %76 = cmpi eq, %75, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %79 = shrsi %60#5, %78 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %82 = shli %60#4, %81 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %83 = addi %60#3, %82 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %86 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %87 = addi %86, %85 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %88 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %89 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %91 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %93 = select %88[%90, %92] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %94:6 = fork [6] %93 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %95 = trunci %94#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %96 = addi %21#6, %29 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %99 = cmpi eq, %94#5, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %100 = select %69#2[%60#2, %94#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %101 = select %69#1[%64, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %104 = cmpi ne, %60#1, %103 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %105 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %106 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %107 = andi %106, %105 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %108 = ori %69#0, %107 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %114 = andi %95, %113 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %117 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %118 = cmpi eq, %117, %116 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %121 = shrsi %94#3, %120 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %124 = shli %94#2, %123 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %125 = buffer %94#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %126 = addi %125, %124 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %129 = addi %126, %128 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %130 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %132 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %134 = select %118[%131, %133] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %135:6 = fork [6] %134 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %136 = trunci %135#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %137 = addi %21#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %140 = cmpi eq, %135#5, %139 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %141 = select %111#3[%100, %135#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %142 = select %111#2[%101, %137] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %145 = buffer %111#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %147 = xori %146, %144 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %148 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %150 = andi %147, %149 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %151 = ori %111#0, %150 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %155 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %156 = andi %155, %154 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %159 = cmpi eq, %156, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %162 = shrsi %135#3, %161 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %165 = shli %135#2, %164 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %166 = buffer %135#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %167 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %168 = addi %166, %167 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %171 = addi %168, %170 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %172 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %174 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %176 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %178 = select %173[%175, %177] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %179:6 = fork [6] %178 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %181 = addi %21#4, %31 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %184 = cmpi eq, %179#5, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %185 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %187 = select %152#3[%186, %179#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %188 = select %152#2[%142, %181] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %191 = xori %152#1, %190 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %192 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %194 = andi %191, %193 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %195 = buffer %152#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %197 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %199 = ori %196, %198 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %200:4 = fork [4] %199 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %203 = andi %180, %202 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %206 = cmpi eq, %203, %205 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %209 = shrsi %179#3, %208 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %212 = shli %179#2, %211 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %213 = addi %179#1, %212 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %216 = addi %213, %215 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %217 = select %206[%209, %216] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %218:6 = fork [6] %217 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %219 = trunci %218#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %220 = addi %21#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %223 = buffer %218#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %225 = cmpi eq, %224, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %226 = buffer %218#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %228 = select %200#3[%187, %227] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %229 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %231 = select %200#2[%230, %220] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %234 = buffer %200#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %236 = xori %235, %233 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %237 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %238 = andi %236, %237 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %239 = ori %200#0, %238 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %240:4 = fork [4] %239 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %243 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %245 = andi %244, %242 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %248 = cmpi eq, %245, %247 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %249 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %250 = constant %249 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %251 = buffer %218#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %253 = shrsi %252, %250 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %256 = buffer %218#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %258 = shli %257, %255 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %259 = buffer %218#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %261 = addi %260, %258 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %264 = addi %261, %263 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %266 = select %248[%253, %265] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %267:6 = fork [6] %266 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %268 = trunci %267#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %269 = addi %21#2, %35 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %270 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %271 = constant %270 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %272 = buffer %267#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %273 = cmpi eq, %272, %271 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %274 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %276 = select %240#3[%275, %267#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %277 = select %240#2[%231, %269] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %280 = xori %240#1, %279 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %281 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %282 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %283 = andi %282, %281 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %285 = ori %240#0, %284 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %288:4 = fork [4] %287 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %289 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %290 = constant %289 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %291 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %292 = andi %291, %290 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %293 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %294 = constant %293 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %295 = cmpi eq, %292, %294 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %296 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %297 = constant %296 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %298 = buffer %267#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %299 = shrsi %298, %297 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %300 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %301 = constant %300 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %302 = shli %267#2, %301 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %303 = buffer %267#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %304 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %306 = addi %303, %305 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %307 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %308 = constant %307 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %309 = addi %306, %308 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %310 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %312 = buffer %309, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %314 = select %311[%299, %313] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %316:6 = fork [6] %315 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %317 = trunci %316#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %318 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %319 = addi %21#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %320 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %321 = constant %320 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %322 = cmpi eq, %316#5, %321 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %323 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %325 = select %288#3[%324, %316#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %326 = select %288#2[%277, %319] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %327 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %328 = constant %327 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %329 = xori %288#1, %328 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %330 = andi %329, %322 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i1>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %333 = ori %288#0, %332 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %334:4 = fork [4] %333 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %335 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %336 = andi %335, %318 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %337 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %338 = cmpi eq, %336, %337 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %339 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %340 = constant %339 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %341 = shrsi %316#3, %340 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %342 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %343 = constant %342 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %344 = shli %316#2, %343 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %345 = addi %316#1, %344 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %346 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %347 = constant %346 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %348 = addi %345, %347 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %350 = select %338[%341, %349] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %351:2 = fork [2] %350 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %352 = addi %21#0, %39 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %353 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %354 = constant %353 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %355 = buffer %351#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %357 = cmpi eq, %356, %354 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %358 = buffer %334#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %359 = buffer %351#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %360 = select %358[%325, %359] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %361 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %363 = select %334#2[%362, %352] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %364 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %365 = constant %364 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %366 = buffer %334#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %367 = xori %366, %365 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %368 = andi %367, %357 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %369 = buffer %334#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %370 = ori %369, %368 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %371:3 = fork [3] %370 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %372 = buffer %371#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %373 = buffer %372, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %373, %363 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %374 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %371#1, %375 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %376 = buffer %360, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %377 = buffer %371#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %378, %376 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %379 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %379, %0#1 : <i32>, <>
  }
}

