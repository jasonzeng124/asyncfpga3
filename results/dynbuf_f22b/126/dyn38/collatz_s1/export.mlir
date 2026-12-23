module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = mux %16#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = mux %16#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:8 = fork [8] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %35 = andi %11, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %38 = cmpi eq, %35, %37 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %41 = shrsi %10#3, %40 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %44 = shli %10#2, %43 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %45 = addi %10#1, %44 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %48 = addi %45, %47 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %49 = select %38[%41, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %50 = buffer %49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %52:7 = fork [7] %51 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %53 = trunci %52#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %56 = addi %15#7, %55 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %59 = cmpi eq, %52#6, %58 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %63 = andi %53, %62 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %66 = cmpi eq, %63, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %69 = shrsi %52#5, %68 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %72 = shli %52#4, %71 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %73 = addi %52#3, %72 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %76 = addi %73, %75 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %77 = select %66[%69, %76] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %78:6 = fork [6] %77 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %79 = trunci %78#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %80 = addi %15#6, %22 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %83 = cmpi eq, %78#5, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %84 = select %60#2[%52#2, %78#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %85 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %86 = select %85[%56, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %89 = cmpi ne, %52#1, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %90 = andi %89, %83 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %91 = ori %60#0, %90 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %96 = andi %79, %95 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %99 = cmpi eq, %96, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %102 = shrsi %78#3, %101 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %105 = shli %78#2, %104 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %106 = addi %78#1, %105 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %109 = addi %106, %108 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %110 = select %99[%102, %109] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %111:6 = fork [6] %110 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %112 = trunci %111#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %113 = addi %15#5, %18 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %116 = cmpi eq, %111#5, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %117 = buffer %111#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %118 = select %93#3[%84, %117] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %119 = buffer %93#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %120 = select %119[%86, %113] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %123 = xori %93#1, %122 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %124 = andi %123, %116 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %125 = ori %93#0, %124 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %131 = andi %112, %130 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %134 = cmpi eq, %131, %133 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %137 = shrsi %111#3, %136 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %140 = shli %111#2, %139 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %141 = addi %111#1, %140 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %144 = addi %141, %143 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %145 = select %134[%137, %144] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %148:6 = fork [6] %147 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %149 = trunci %148#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %150 = addi %15#4, %24 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %153 = cmpi eq, %148#5, %152 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %154 = select %128#3[%118, %148#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %155 = buffer %128#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %156 = select %155[%120, %150] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %159 = xori %128#1, %158 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %160 = andi %159, %153 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %161 = ori %128#0, %160 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %162 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %166 = andi %149, %165 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %169 = cmpi eq, %166, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %172 = shrsi %148#3, %171 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %175 = shli %148#2, %174 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %176 = buffer %148#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %177 = buffer %175, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %178 = addi %176, %177 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %181 = addi %178, %180 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %182 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %183 = select %182[%172, %181] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %185:6 = fork [6] %184 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %186 = trunci %185#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %187 = addi %15#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %190 = cmpi eq, %185#5, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %191 = select %163#3[%154, %185#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %192 = select %163#2[%156, %187] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %195 = buffer %163#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %196 = xori %195, %194 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %197 = andi %196, %190 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %198 = ori %163#0, %197 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %199:4 = fork [4] %198 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %202 = andi %186, %201 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %205 = cmpi eq, %202, %204 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %208 = shrsi %185#3, %207 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %211 = shli %185#2, %210 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %212 = addi %185#1, %211 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %215 = addi %212, %214 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %216 = select %205[%208, %215] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %217:6 = fork [6] %216 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %218 = trunci %217#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %219 = addi %15#2, %28 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %222 = cmpi eq, %217#5, %221 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %223 = select %199#3[%191, %217#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %224 = select %199#2[%192, %219] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %227 = xori %199#1, %226 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %228 = andi %227, %222 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %229 = ori %199#0, %228 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %230:4 = fork [4] %229 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %233 = andi %218, %232 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %236 = cmpi eq, %233, %235 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %239 = shrsi %217#3, %238 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %242 = shli %217#2, %241 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %243 = addi %217#1, %242 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %246 = addi %243, %245 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %247 = select %236[%239, %246] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %249:6 = fork [6] %248 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %250 = trunci %249#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %251 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %252 = addi %15#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %255 = cmpi eq, %249#5, %254 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %256 = select %230#3[%223, %249#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %257 = select %230#2[%224, %252] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %260 = buffer %230#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %261 = xori %260, %259 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %262 = andi %261, %255 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %263 = ori %230#0, %262 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %264:4 = fork [4] %263 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %265 = andi %250, %251 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %266 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %267 = cmpi eq, %265, %266 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %270 = shrsi %249#3, %269 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %273 = shli %249#2, %272 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %274 = addi %249#1, %273 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %277 = addi %274, %276 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %278 = select %267[%270, %277] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %279:2 = fork [2] %278 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %280 = addi %15#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %283 = cmpi eq, %279#1, %282 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %284 = select %264#3[%256, %279#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %285 = select %264#2[%257, %280] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %288 = xori %264#1, %287 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %289 = andi %288, %283 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %290 = ori %264#0, %289 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %292:3 = fork [3] %291 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %293 = buffer %285, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %292#2, %293 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %294 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %292#1, %295 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %296 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %292#0, %296 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %297 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %297, %0#1 : <i32>, <>
  }
}

