module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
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
    %9 = mux %18#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = mux %18#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %37 = andi %13, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %40 = cmpi eq, %37, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %43 = shrsi %12#3, %42 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %46 = shli %12#2, %45 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %47 = addi %12#1, %46 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %50 = addi %47, %49 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %51 = select %40[%43, %50] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %52:7 = fork [7] %51 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %53 = trunci %52#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %56 = addi %17#7, %55 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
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
    %80 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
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
    %111 = addi %17#5, %20 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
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
    %142 = addi %17#4, %26 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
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
    %153:4 = fork [4] %152 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %156 = andi %141, %155 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %159 = cmpi eq, %156, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %162 = shrsi %140#3, %161 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %165 = shli %140#2, %164 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %166 = addi %140#1, %165 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %169 = addi %166, %168 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %170 = select %159[%162, %169] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %171:6 = fork [6] %170 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %172 = trunci %171#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %173 = addi %17#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %176 = cmpi eq, %171#5, %175 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %177 = select %153#3[%146, %171#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %178 = select %153#2[%147, %173] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %181 = xori %153#1, %180 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %182 = andi %181, %176 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %183 = ori %153#0, %182 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %184:4 = fork [4] %183 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %187 = andi %172, %186 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %190 = cmpi eq, %187, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %193 = shrsi %171#3, %192 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %196 = shli %171#2, %195 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %197 = addi %171#1, %196 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %200 = addi %197, %199 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %201 = select %190[%193, %200] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %202:6 = fork [6] %201 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %203 = trunci %202#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %204 = addi %17#2, %30 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %207 = cmpi eq, %202#5, %206 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %208 = select %184#3[%177, %202#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %209 = select %184#2[%178, %204] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %212 = xori %184#1, %211 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %213 = andi %212, %207 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %214 = ori %184#0, %213 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %215:4 = fork [4] %214 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %218 = andi %203, %217 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %221 = cmpi eq, %218, %220 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %224 = shrsi %202#3, %223 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %227 = shli %202#2, %226 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %228 = addi %202#1, %227 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %231 = addi %228, %230 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %232 = select %221[%224, %231] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %233:6 = fork [6] %232 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %234 = trunci %233#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %235 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %236 = addi %17#1, %32 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %239 = cmpi eq, %233#5, %238 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %240 = select %215#3[%208, %233#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %241 = select %215#2[%209, %236] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %244 = xori %215#1, %243 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %245 = andi %244, %239 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %246 = ori %215#0, %245 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %247:4 = fork [4] %246 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %248 = andi %234, %235 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %249 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %250 = cmpi eq, %248, %249 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %253 = shrsi %233#3, %252 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %256 = shli %233#2, %255 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %257 = addi %233#1, %256 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %260 = addi %257, %259 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %261 = select %250[%253, %260] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %262:2 = fork [2] %261 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %263 = addi %17#0, %34 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %266 = cmpi eq, %262#1, %265 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %267 = select %247#3[%240, %262#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %268 = select %247#2[%241, %263] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %271 = xori %247#1, %270 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %272 = andi %271, %266 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %273 = ori %247#0, %272 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %274:3 = fork [3] %273 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %274#2, %268 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %275 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %274#1, %276 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %274#0, %267 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %277 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %278 = buffer %result_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer8"} : <>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer9"} : <>
    sink %279 {handshake.name = "sink2"} : <>
    %280 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %281, %0#1 : <i32>, <>
  }
}

