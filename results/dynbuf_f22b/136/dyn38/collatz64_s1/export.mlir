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
    %12 = mux %15#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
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
    %46 = addi %10#1, %45 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %49 = addi %46, %48 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %50 = select %39[%42, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %53:7 = fork [7] %52 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %55 = addi %14#7, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %58 = cmpi eq, %53#6, %57 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %62 = andi %54, %61 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %65 = cmpi eq, %62, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %68 = shrsi %53#5, %67 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %71 = shli %53#4, %70 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %73 = addi %53#3, %72 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %76 = addi %73, %75 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %77 = select %65[%68, %76] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %78:6 = fork [6] %77 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %79 = trunci %78#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %80 = addi %14#6, %21 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %83 = cmpi eq, %78#5, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %84 = select %59#2[%53#2, %78#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %85 = select %59#1[%55, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %88 = cmpi ne, %53#1, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %89 = andi %88, %83 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %90 = ori %59#0, %89 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %94 = andi %79, %93 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %97 = cmpi eq, %94, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %100 = shrsi %78#3, %99 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %103 = shli %78#2, %102 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %104 = addi %78#1, %103 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %107 = addi %104, %106 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %108 = select %97[%100, %107] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %109:6 = fork [6] %108 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %110 = trunci %109#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %111 = addi %14#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %114 = cmpi eq, %109#5, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %115 = select %91#3[%84, %109#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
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
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %131 = shrsi %109#3, %130 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %134 = shli %109#2, %133 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %135 = addi %109#1, %134 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %138 = addi %135, %137 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %139 = select %128[%131, %138] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %141:6 = fork [6] %140 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %142 = trunci %141#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %143 = addi %14#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %146 = cmpi eq, %141#5, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %147 = select %122#3[%115, %141#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %148 = select %122#2[%116, %143] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %151 = xori %122#1, %150 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %152 = andi %151, %146 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %153 = ori %122#0, %152 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %158 = andi %142, %157 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %161 = cmpi eq, %158, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %164 = buffer %141#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %165 = shrsi %164, %163 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %168 = shli %141#2, %167 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %169 = buffer %141#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %170 = addi %169, %168 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %173 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %175 = addi %174, %172 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %176 = select %161[%165, %175] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %177:6 = fork [6] %176 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %178 = trunci %177#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %179 = addi %14#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %182 = cmpi eq, %177#5, %181 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %183 = select %155#3[%147, %177#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %184 = select %155#2[%148, %179] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %187 = xori %155#1, %186 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %188 = andi %187, %182 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %189 = ori %155#0, %188 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %191:4 = fork [4] %190 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %194 = andi %178, %193 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %197 = cmpi eq, %194, %196 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %200 = shrsi %177#3, %199 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %203 = shli %177#2, %202 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %204 = addi %177#1, %203 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %207 = addi %204, %206 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %208 = select %197[%200, %207] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %210:6 = fork [6] %209 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %211 = trunci %210#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %212 = buffer %14#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %213 = addi %212, %29 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %216 = cmpi eq, %210#5, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %217 = select %191#3[%183, %210#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %218 = select %191#2[%184, %213] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %221 = xori %191#1, %220 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %222 = andi %221, %216 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %223 = ori %191#0, %222 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %224:4 = fork [4] %223 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %227 = andi %211, %226 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %230 = cmpi eq, %227, %229 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %233 = shrsi %210#3, %232 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %236 = shli %210#2, %235 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %237 = addi %210#1, %236 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %240 = addi %237, %239 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %241 = select %230[%233, %240] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %242:6 = fork [6] %241 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %243 = trunci %242#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %244 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %245 = addi %14#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %248 = cmpi eq, %242#5, %247 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %249 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %250 = select %224#3[%249, %242#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %251 = buffer %245, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %252 = select %224#2[%218, %251] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %255 = xori %224#1, %254 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %256 = andi %255, %248 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %257 = ori %224#0, %256 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %258:4 = fork [4] %257 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %259 = andi %243, %244 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %260 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %261 = cmpi eq, %259, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %264 = shrsi %242#3, %263 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %267 = shli %242#2, %266 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %268 = addi %242#1, %267 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %271 = addi %268, %270 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %272 = select %261[%264, %271] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %273:2 = fork [2] %272 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %274 = buffer %14#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %275 = addi %274, %33 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %278 = cmpi eq, %273#1, %277 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %279 = select %258#3[%250, %273#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %280 = select %258#2[%252, %275] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %283 = xori %258#1, %282 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %284 = andi %283, %278 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %285 = ori %258#0, %284 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %287:3 = fork [3] %286 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %288 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %287#2, %288 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %289 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %287#1, %290 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %291 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %287#0, %291 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %292 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %292, %0#1 : <i32>, <>
  }
}

