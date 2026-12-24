module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer142"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer143"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %11 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %12 = mux %23#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i32>
    %18 = mux %23#1 [%9, %17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21:8 = fork [8] %20 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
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
    %45 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %47 = cmpi eq, %46, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %50 = shrsi %15#3, %49 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %53 = shli %15#2, %52 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %54 = addi %15#1, %53 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %57 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %59 = addi %58, %56 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %61 = select %47[%50, %60] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %64:7 = fork [7] %63 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %68 = addi %21#7, %67 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %71 = cmpi eq, %64#6, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %74:3 = fork [3] %73 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %77 = andi %65, %76 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %80 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %82 = cmpi eq, %81, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %85 = shrsi %64#5, %84 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %88 = shli %64#4, %87 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %89 = addi %64#3, %88 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %92 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %94 = addi %93, %91 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %96 = select %82[%85, %95] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %99:6 = fork [6] %98 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %100 = trunci %99#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %101 = addi %21#6, %29 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %104 = cmpi eq, %99#5, %103 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %105 = select %74#2[%64#2, %99#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %106 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %108 = select %74#1[%106, %107] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %111 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %112 = cmpi ne, %111, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %113 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %115 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %117 = andi %116, %114 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %118 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %119 = ori %118, %117 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %125 = andi %100, %124 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %128 = cmpi eq, %125, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %131 = shrsi %99#3, %130 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %134 = shli %99#2, %133 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %135 = addi %99#1, %134 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %138 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %140 = addi %139, %137 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %141 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %143 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %144 = select %142[%131, %143] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %147:6 = fork [6] %146 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %148 = trunci %147#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %149 = addi %21#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %152 = cmpi eq, %147#5, %151 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %153 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %155 = select %122#3[%154, %147#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %156 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %158 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %160 = select %122#2[%157, %159] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %163 = xori %122#1, %162 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %164 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %166 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %167 = andi %166, %165 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %168 = buffer %122#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %169 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %171 = ori %168, %170 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %172:4 = fork [4] %171 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %175 = andi %148, %174 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %178 = cmpi eq, %175, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %181 = shrsi %147#3, %180 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %184 = shli %147#2, %183 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %185 = addi %147#1, %184 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %188 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %190 = addi %189, %187 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %191 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %193 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %194 = select %192[%181, %193] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %197:6 = fork [6] %196 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %198 = trunci %197#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %199 = addi %21#4, %31 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %202 = cmpi eq, %197#5, %201 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %203 = select %172#3[%155, %197#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %204 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %205 = select %172#2[%160, %204] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %208 = xori %172#1, %207 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %209 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %213 = andi %212, %210 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %214 = buffer %172#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %216 = ori %215, %213 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %222 = andi %198, %221 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %225 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %227 = cmpi eq, %226, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %230 = shrsi %197#3, %229 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %233 = shli %197#2, %232 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %234 = addi %197#1, %233 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %237 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %239 = addi %238, %236 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %241 = select %227[%230, %240] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %244:6 = fork [6] %243 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %245 = trunci %244#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %246 = addi %21#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %249 = cmpi eq, %244#5, %248 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %250 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %252 = select %219#3[%251, %244#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %253 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %255 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %257 = select %219#2[%254, %256] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %260 = buffer %219#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %261 = xori %260, %259 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %262 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %264 = andi %261, %263 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %265 = buffer %219#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %266 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %268 = ori %265, %267 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %269:4 = fork [4] %268 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %270 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %271 = constant %270 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %272 = andi %245, %271 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %275 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %277 = cmpi eq, %276, %274 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %280 = shrsi %244#3, %279 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %283 = shli %244#2, %282 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %284 = addi %244#1, %283 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %285 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %286 = constant %285 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %287 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %289 = addi %288, %286 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %291 = select %277[%280, %290] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %294:6 = fork [6] %293 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %295 = trunci %294#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %296 = addi %21#2, %35 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %297 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %298 = constant %297 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %299 = cmpi eq, %294#5, %298 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %300 = select %269#3[%252, %294#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %301 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %302 = select %269#2[%257, %301] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %303 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %304 = constant %303 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %305 = xori %269#1, %304 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %306 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %307 = buffer %306, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %308 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %310 = andi %309, %307 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %311 = buffer %269#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %313 = ori %312, %310 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %316:4 = fork [4] %315 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %317 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %318 = constant %317 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %319 = andi %295, %318 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %320 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %321 = constant %320 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %322 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i1>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i1>
    %324 = cmpi eq, %323, %321 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %325 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %326 = constant %325 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %327 = shrsi %294#3, %326 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %328 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %329 = constant %328 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %330 = shli %294#2, %329 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %331 = addi %294#1, %330 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %332 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %333 = constant %332 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %334 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %336 = addi %335, %333 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %338 = select %324[%327, %337] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %341:6 = fork [6] %340 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %342 = trunci %341#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %343 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %344 = addi %21#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %345 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %346 = constant %345 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %347 = cmpi eq, %341#5, %346 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %348 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %350 = select %316#3[%349, %341#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %351 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %353 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i32>
    %355 = select %316#2[%352, %354] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %356 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %357 = constant %356 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %358 = xori %316#1, %357 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %359 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %360 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %361 = andi %360, %359 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %362 = buffer %316#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %363 = buffer %361, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %365 = ori %362, %364 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %366:4 = fork [4] %365 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %367 = andi %342, %343 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %368 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %369 = cmpi eq, %367, %368 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %370 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %371 = constant %370 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %372 = shrsi %341#3, %371 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %373 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %374 = constant %373 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %375 = shli %341#2, %374 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %376 = addi %341#1, %375 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %377 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %378 = constant %377 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %379 = buffer %376, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %381 = addi %380, %378 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %382 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i1>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i1>
    %384 = buffer %381, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i32>
    %385 = select %383[%372, %384] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %386 = buffer %385, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i32>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i32>
    %388:2 = fork [2] %387 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %389 = addi %21#0, %39 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %390 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %391 = constant %390 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %392 = cmpi eq, %388#1, %391 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %393 = select %366#3[%350, %388#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %394 = buffer %389, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %395 = select %366#2[%355, %394] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %396 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %397 = constant %396 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %398 = xori %366#1, %397 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %399 = buffer %392, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i1>
    %400 = buffer %398, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i1>
    %401 = buffer %400, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i1>
    %402 = andi %401, %399 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %403 = buffer %366#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i1>
    %404 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i1>
    %405 = ori %403, %404 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i1>
    %407 = buffer %406, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i1>
    %408:3 = fork [3] %407 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %409 = buffer %395, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i32>
    %410 = buffer %409, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %408#2, %410 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %411 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %412 = buffer %411, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %408#1, %412 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %413 = buffer %393, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %414 = buffer %413, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %408#0, %414 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %415 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer144"} : <i32>
    %416 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer145"} : <i1>
    %417 = mux %416 [%415, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %417, %0#1 : <i32>, <>
  }
}

