module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %11 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %12 = mux %10 [%9, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %16 = mux %20#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19:8 = fork [8] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %39 = andi %15, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %42 = cmpi eq, %39, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %45 = shrsi %14#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %48 = shli %14#2, %47 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %49 = addi %14#1, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %52 = addi %49, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %53 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %55 = select %53[%45, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56:7 = fork [7] %55 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %57 = trunci %56#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %60 = addi %19#7, %59 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %63 = buffer %56#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %64 = cmpi eq, %63, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %68 = andi %57, %67 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %71 = cmpi eq, %68, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %74 = shrsi %56#5, %73 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %77 = shli %56#4, %76 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %78 = addi %56#3, %77 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %81 = addi %78, %80 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %82 = select %71[%74, %81] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %84:6 = fork [6] %83 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %85 = trunci %84#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %86 = addi %19#6, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %89 = cmpi eq, %84#5, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %90 = select %65#2[%56#2, %84#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %91 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %92 = select %91[%60, %86] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %95 = cmpi ne, %56#1, %94 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %96 = buffer %95, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %97 = andi %96, %89 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %98 = ori %65#0, %97 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %103 = andi %85, %102 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %106 = cmpi eq, %103, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %109 = shrsi %84#3, %108 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %112 = shli %84#2, %111 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %113 = addi %84#1, %112 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %116 = addi %113, %115 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %117 = select %106[%109, %116] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %119:6 = fork [6] %118 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %121 = addi %19#5, %22 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %124 = cmpi eq, %119#5, %123 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %125 = select %100#3[%90, %119#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %126 = buffer %100#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %127 = select %126[%92, %121] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %130 = xori %100#1, %129 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %131 = andi %130, %124 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %132 = ori %100#0, %131 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %137 = andi %120, %136 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %140 = cmpi eq, %137, %139 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %143 = shrsi %119#3, %142 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %146 = shli %119#2, %145 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %147 = addi %119#1, %146 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %150 = addi %147, %149 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %151 = select %140[%143, %150] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %153:6 = fork [6] %152 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %154 = trunci %153#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %155 = addi %19#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %158 = cmpi eq, %153#5, %157 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %159 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %160 = select %134#3[%159, %153#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %161 = buffer %134#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %162 = select %161[%127, %155] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %165 = xori %134#1, %164 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %166 = andi %165, %158 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %167 = buffer %134#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %168 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %169 = ori %167, %168 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %170:4 = fork [4] %169 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %173 = andi %154, %172 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %176 = cmpi eq, %173, %175 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %179 = shrsi %153#3, %178 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %182 = shli %153#2, %181 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %183 = addi %153#1, %182 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %186 = addi %183, %185 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %187 = select %176[%179, %186] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %189:6 = fork [6] %188 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %190 = trunci %189#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %191 = addi %19#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %194 = buffer %189#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %195 = cmpi eq, %194, %193 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %196 = buffer %189#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %197 = select %170#3[%160, %196] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %198 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %199 = select %170#2[%198, %191] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %202 = xori %170#1, %201 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %203 = andi %202, %195 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %204 = ori %170#0, %203 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %205:4 = fork [4] %204 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %208 = andi %190, %207 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %211 = cmpi eq, %208, %210 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %214 = shrsi %189#3, %213 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %217 = shli %189#2, %216 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %218 = addi %189#1, %217 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %221 = addi %218, %220 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %222 = select %211[%214, %221] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %224:6 = fork [6] %223 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %225 = trunci %224#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %226 = addi %19#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %229 = cmpi eq, %224#5, %228 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %230 = select %205#3[%197, %224#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %231 = select %205#2[%199, %226] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %234 = xori %205#1, %233 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %235 = andi %234, %229 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %236 = ori %205#0, %235 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %238:4 = fork [4] %237 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %241 = andi %225, %240 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %244 = cmpi eq, %241, %243 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %245 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %246 = constant %245 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %247 = shrsi %224#3, %246 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %248 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %249 = constant %248 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %250 = shli %224#2, %249 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %251 = addi %224#1, %250 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %252 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %253 = constant %252 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %254 = addi %251, %253 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %255 = select %244[%247, %254] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %257:6 = fork [6] %256 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %258 = trunci %257#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %259 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %260 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %261 = addi %260, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %264 = cmpi eq, %257#5, %263 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %265 = select %238#3[%230, %257#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %266 = select %238#2[%231, %261] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %267 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %268 = constant %267 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %269 = xori %238#1, %268 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %270 = andi %269, %264 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %271 = ori %238#0, %270 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %272:4 = fork [4] %271 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %273 = andi %258, %259 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %274 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %275 = cmpi eq, %273, %274 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %278 = shrsi %257#3, %277 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %279 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %280 = constant %279 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %281 = shli %257#2, %280 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %282 = addi %257#1, %281 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %285 = addi %282, %284 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %286 = select %275[%278, %285] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %287:2 = fork [2] %286 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %288 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %289 = addi %288, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %290 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %291 = constant %290 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %292 = cmpi eq, %287#1, %291 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %293 = select %272#3[%265, %287#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %294 = select %272#2[%266, %289] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %297 = xori %272#1, %296 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %298 = andi %297, %292 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %299 = buffer %272#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %300 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %301 = ori %299, %300 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %302:3 = fork [3] %301 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %303 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %302#2, %303 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %304 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %302#1, %304 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %305 = buffer %293, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %302#0, %305 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %306 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %306, %0#1 : <i32>, <>
  }
}

