module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %12 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %13 = mux %12 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %36 = andi %11, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %39 = cmpi eq, %36, %38 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %42 = shrsi %10#3, %41 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %45 = shli %10#2, %44 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %47 = addi %10#1, %46 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %50 = addi %47, %49 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %51 = select %39[%42, %50] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %53:7 = fork [7] %52 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %55 = addi %14#7, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %58 = cmpi eq, %53#6, %57 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %64 = andi %54, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %67 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %68 = cmpi eq, %67, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %71 = shrsi %53#5, %70 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %74 = shli %53#4, %73 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %75 = addi %53#3, %74 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %78 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %79 = addi %78, %77 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %80 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %81 = select %68[%80, %79] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %83:6 = fork [6] %82 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %84 = trunci %83#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %85 = addi %14#6, %21 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %88 = cmpi eq, %83#5, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %89 = select %61#2[%53#2, %83#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %90 = buffer %61#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %91 = select %90[%55, %85] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %94 = cmpi ne, %53#1, %93 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %96 = andi %95, %88 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %98 = ori %61#0, %97 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %102 = andi %84, %101 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %105 = cmpi eq, %102, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %108 = shrsi %83#3, %107 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %111 = shli %83#2, %110 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %112 = addi %83#1, %111 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %115 = addi %112, %114 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %116 = select %105[%108, %115] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %118:6 = fork [6] %117 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %119 = trunci %118#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %120 = addi %14#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %123 = cmpi eq, %118#5, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %124 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %125 = select %99#3[%124, %118#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %126 = buffer %99#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %127 = select %126[%91, %120] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %130 = xori %99#1, %129 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %131 = andi %130, %123 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %132 = ori %99#0, %131 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %135:4 = fork [4] %134 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %138 = andi %119, %137 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %141 = cmpi eq, %138, %140 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %144 = buffer %118#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %145 = shrsi %144, %143 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %148 = shli %118#2, %147 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %149 = addi %118#1, %148 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %152 = addi %149, %151 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %153 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %154 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %156 = select %153[%145, %155] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %158:6 = fork [6] %157 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %159 = trunci %158#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %160 = addi %14#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %163 = cmpi eq, %158#5, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %164 = select %135#3[%125, %158#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %165 = buffer %135#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %166 = select %165[%127, %160] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %169 = xori %135#1, %168 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %170 = andi %169, %163 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %171 = ori %135#0, %170 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %173:4 = fork [4] %172 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %176 = andi %159, %175 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %179 = cmpi eq, %176, %178 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %182 = shrsi %158#3, %181 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %185 = shli %158#2, %184 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %186 = addi %158#1, %185 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %189 = addi %186, %188 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %190 = select %179[%182, %189] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %191:6 = fork [6] %190 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %192 = trunci %191#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %193 = addi %14#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %196 = cmpi eq, %191#5, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %197 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %198 = buffer %191#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %199 = select %173#3[%197, %198] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %200 = select %173#2[%166, %193] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %203 = xori %173#1, %202 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %204 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %205 = andi %203, %204 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %206 = ori %173#0, %205 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %207:4 = fork [4] %206 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %210 = andi %192, %209 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %213 = cmpi eq, %210, %212 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %216 = shrsi %191#3, %215 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %219 = shli %191#2, %218 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %220 = addi %191#1, %219 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %223 = addi %220, %222 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %224 = select %213[%216, %223] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %227:6 = fork [6] %226 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %228 = trunci %227#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %229 = addi %14#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %230 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %231 = constant %230 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %232 = cmpi eq, %227#5, %231 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %233 = select %207#3[%199, %227#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %234 = select %207#2[%200, %229] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %237 = xori %207#1, %236 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %238 = andi %237, %232 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %239 = ori %207#0, %238 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %241:4 = fork [4] %240 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %244 = andi %228, %243 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %245 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %246 = constant %245 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %247 = cmpi eq, %244, %246 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %248 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %249 = constant %248 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %250 = shrsi %227#3, %249 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %253 = shli %227#2, %252 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %254 = addi %227#1, %253 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %257 = addi %254, %256 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %258 = select %247[%250, %257] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %260:6 = fork [6] %259 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %261 = trunci %260#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %262 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %263 = addi %14#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %266 = cmpi eq, %260#5, %265 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %267 = select %241#3[%233, %260#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %268 = buffer %263, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %269 = select %241#2[%234, %268] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %270 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %271 = constant %270 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %272 = xori %241#1, %271 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %273 = andi %272, %266 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %274 = ori %241#0, %273 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %276:4 = fork [4] %275 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %277 = andi %261, %262 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %278 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %279 = cmpi eq, %277, %278 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %282 = shrsi %260#3, %281 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %285 = shli %260#2, %284 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %286 = addi %260#1, %285 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %289 = addi %286, %288 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %290 = select %279[%282, %289] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %291:2 = fork [2] %290 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %292 = buffer %14#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %293 = addi %292, %33 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %294 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %295 = constant %294 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %296 = buffer %291#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %298 = cmpi eq, %297, %295 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %299 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %300 = select %276#3[%299, %291#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %301 = select %276#2[%269, %293] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %302 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %303 = constant %302 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %304 = xori %276#1, %303 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %306 = andi %305, %298 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %307 = buffer %276#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %308 = ori %307, %306 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %309:3 = fork [3] %308 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %310 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %312 = buffer %309#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %312, %311 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %313 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %trueResult_6, %falseResult_7 = cond_br %309#1, %314 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %315 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %309#0, %316 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %317 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %317, %0#1 : <i32>, <>
  }
}

