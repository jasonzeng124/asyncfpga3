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
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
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
    %85 = select %60#1[%56, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %88 = cmpi ne, %52#1, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %89 = andi %88, %83 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %90 = ori %60#0, %89 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %94 = andi %79, %93 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %97 = cmpi eq, %94, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %100 = shrsi %78#3, %99 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %103 = shli %78#2, %102 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %104 = addi %78#1, %103 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %107 = addi %104, %106 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %108 = select %97[%100, %107] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %109:6 = fork [6] %108 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %110 = trunci %109#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %111 = addi %15#5, %18 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %114 = cmpi eq, %109#5, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %115 = select %91#3[%84, %109#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %116 = select %91#2[%85, %111] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %119 = xori %91#1, %118 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %120 = andi %119, %114 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %121 = ori %91#0, %120 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %125 = andi %110, %124 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %128 = cmpi eq, %125, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %131 = shrsi %109#3, %130 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %134 = shli %109#2, %133 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %135 = addi %109#1, %134 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %138 = addi %135, %137 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %139 = select %128[%131, %138] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %140:6 = fork [6] %139 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %141 = trunci %140#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %142 = addi %15#4, %24 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %145 = cmpi eq, %140#5, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %146 = select %122#3[%115, %140#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %147 = select %122#2[%116, %142] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %150 = xori %122#1, %149 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %151 = andi %150, %145 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %152 = ori %122#0, %151 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %154:4 = fork [4] %153 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %157 = andi %141, %156 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %160 = cmpi eq, %157, %159 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %163 = shrsi %140#3, %162 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %166 = shli %140#2, %165 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %167 = addi %140#1, %166 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %170 = addi %167, %169 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %171 = select %160[%163, %170] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %173:6 = fork [6] %172 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %174 = trunci %173#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %175 = addi %15#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %178 = cmpi eq, %173#5, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %179 = select %154#3[%146, %173#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %180 = select %154#2[%147, %175] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %183 = xori %154#1, %182 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %184 = andi %183, %178 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %185 = ori %154#0, %184 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %186:4 = fork [4] %185 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %189 = andi %174, %188 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %192 = cmpi eq, %189, %191 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %195 = shrsi %173#3, %194 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %198 = shli %173#2, %197 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %199 = addi %173#1, %198 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %202 = addi %199, %201 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %203 = select %192[%195, %202] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %204:6 = fork [6] %203 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %205 = trunci %204#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %206 = addi %15#2, %28 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %209 = cmpi eq, %204#5, %208 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %210 = select %186#3[%179, %204#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %211 = select %186#2[%180, %206] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %214 = xori %186#1, %213 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %215 = andi %214, %209 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %216 = ori %186#0, %215 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %217:4 = fork [4] %216 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %218 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %219 = constant %218 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %220 = andi %205, %219 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %223 = cmpi eq, %220, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %226 = shrsi %204#3, %225 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %229 = shli %204#2, %228 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %230 = addi %204#1, %229 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %233 = addi %230, %232 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %234 = select %223[%226, %233] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %235:6 = fork [6] %234 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %236 = trunci %235#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %237 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %238 = addi %15#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %241 = cmpi eq, %235#5, %240 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %242 = select %217#3[%210, %235#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %243 = select %217#2[%211, %238] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %246 = xori %217#1, %245 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %247 = andi %246, %241 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %248 = ori %217#0, %247 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %249:4 = fork [4] %248 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %250 = andi %236, %237 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %251 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %252 = cmpi eq, %250, %251 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %255 = shrsi %235#3, %254 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %256 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %257 = constant %256 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %258 = shli %235#2, %257 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %259 = addi %235#1, %258 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %262 = addi %259, %261 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %263 = select %252[%255, %262] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %264:2 = fork [2] %263 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %265 = addi %15#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %268 = cmpi eq, %264#1, %267 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %269 = select %249#3[%242, %264#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %270 = select %249#2[%243, %265] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %273 = xori %249#1, %272 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %274 = andi %273, %268 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %275 = ori %249#0, %274 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %276:3 = fork [3] %275 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %276#2, %270 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %277 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %276#1, %278 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %276#0, %269 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %279 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %279, %0#1 : <i32>, <>
  }
}

