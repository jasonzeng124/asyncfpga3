module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %18#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %14 = mux %18#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %39 = andi %13, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %42 = cmpi eq, %39, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %45 = shrsi %12#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %48 = shli %12#2, %47 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %49 = addi %12#1, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %52 = addi %49, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %53 = select %42[%45, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %54:7 = fork [7] %53 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %55 = trunci %54#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %56 = addi %17#7, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %59 = cmpi eq, %54#6, %58 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %63 = andi %55, %62 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %66 = cmpi eq, %63, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %69 = shrsi %54#5, %68 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %72 = shli %54#4, %71 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %73 = addi %54#3, %72 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %76 = addi %73, %75 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %77 = select %66[%69, %76] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %78:6 = fork [6] %77 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %79 = trunci %78#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %80 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %83 = cmpi eq, %78#5, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %84 = select %60#2[%54#2, %78#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %85 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %86 = select %85[%56, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %89 = cmpi ne, %54#1, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %90 = andi %89, %83 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %91 = ori %60#0, %90 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %95 = andi %79, %94 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %98 = cmpi eq, %95, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %101 = shrsi %78#3, %100 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %104 = shli %78#2, %103 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %105 = addi %78#1, %104 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %108 = addi %105, %107 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %109 = select %98[%101, %108] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %110:6 = fork [6] %109 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %111 = trunci %110#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %112 = addi %17#5, %26 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %115 = cmpi eq, %110#5, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %116 = select %92#3[%84, %110#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %117 = buffer %92#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %118 = select %117[%86, %112] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %121 = xori %92#1, %120 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %122 = andi %121, %115 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %123 = ori %92#0, %122 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %125:4 = fork [4] %124 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %128 = andi %111, %127 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %131 = cmpi eq, %128, %130 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %134 = shrsi %110#3, %133 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %137 = shli %110#2, %136 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %138 = addi %110#1, %137 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %141 = addi %138, %140 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %142 = select %131[%134, %141] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %144:6 = fork [6] %143 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %145 = trunci %144#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %146 = addi %17#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %149 = cmpi eq, %144#5, %148 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %150 = select %125#3[%116, %144#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %151 = select %125#2[%118, %146] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %154 = xori %125#1, %153 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %155 = andi %154, %149 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %156 = ori %125#0, %155 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %157:4 = fork [4] %156 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %160 = andi %145, %159 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %163 = cmpi eq, %160, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %166 = shrsi %144#3, %165 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %169 = shli %144#2, %168 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %170 = addi %144#1, %169 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %173 = addi %170, %172 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %174 = select %163[%166, %173] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %175:6 = fork [6] %174 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %176 = trunci %175#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %177 = addi %17#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %180 = cmpi eq, %175#5, %179 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %181 = select %157#3[%150, %175#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %182 = select %157#2[%151, %177] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %185 = xori %157#1, %184 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %186 = andi %185, %180 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %187 = ori %157#0, %186 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %188:4 = fork [4] %187 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %191 = andi %176, %190 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %194 = cmpi eq, %191, %193 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %197 = shrsi %175#3, %196 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %200 = shli %175#2, %199 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %201 = addi %175#1, %200 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %204 = addi %201, %203 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %205 = select %194[%197, %204] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %206:6 = fork [6] %205 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %207 = trunci %206#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %208 = addi %17#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %211 = cmpi eq, %206#5, %210 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %212 = select %188#3[%181, %206#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %213 = select %188#2[%182, %208] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %216 = xori %188#1, %215 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %217 = andi %216, %211 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %218 = ori %188#0, %217 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %222 = andi %207, %221 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %225 = cmpi eq, %222, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %228 = shrsi %206#3, %227 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %231 = shli %206#2, %230 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %232 = addi %206#1, %231 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %235 = addi %232, %234 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %236 = select %225[%228, %235] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %237:6 = fork [6] %236 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %238 = trunci %237#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %239 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %240 = addi %17#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %243 = cmpi eq, %237#5, %242 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %244 = select %219#3[%212, %237#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %245 = select %219#2[%213, %240] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %248 = xori %219#1, %247 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %249 = andi %248, %243 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %250 = ori %219#0, %249 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %251:4 = fork [4] %250 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %252 = andi %238, %239 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %253 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %254 = cmpi eq, %252, %253 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %257 = shrsi %237#3, %256 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %260 = shli %237#2, %259 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %261 = addi %237#1, %260 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %264 = addi %261, %263 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %265 = select %254[%257, %264] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %266:2 = fork [2] %265 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %267 = addi %17#0, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %270 = cmpi eq, %266#1, %269 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %271 = select %251#3[%244, %266#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %272 = select %251#2[%245, %267] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %275 = xori %251#1, %274 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %276 = andi %275, %270 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %277 = ori %251#0, %276 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %278:3 = fork [3] %277 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %278#2, %272 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %279 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %278#1, %279 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %278#0, %271 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %280 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %280, %0#1 : <i32>, <>
  }
}

