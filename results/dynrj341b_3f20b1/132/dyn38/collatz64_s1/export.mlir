module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.058823528999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %11 = mux %19#0 [%10, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %15 = mux %19#1 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %40 = andi %14, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = cmpi eq, %40, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %46 = shrsi %13#3, %45 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %49 = shli %13#2, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %50 = addi %13#1, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %53 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %54 = addi %53, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %55 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %56 = select %55[%46, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %58:7 = fork [7] %57 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %59 = trunci %58#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %60 = addi %18#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %63 = buffer %58#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %64 = cmpi eq, %63, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %68 = andi %59, %67 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %71 = buffer %68, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %72 = cmpi eq, %71, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %75 = shrsi %58#5, %74 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %78 = shli %58#4, %77 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %79 = addi %58#3, %78 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %82 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %83 = addi %82, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %84 = select %72[%75, %83] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %86:6 = fork [6] %85 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %87 = trunci %86#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %88 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %91 = cmpi eq, %86#5, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %92 = select %65#2[%58#2, %86#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %93 = select %65#1[%60, %88] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %96 = buffer %58#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %97 = cmpi ne, %96, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %98 = andi %97, %91 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %99 = ori %65#0, %98 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %101:4 = fork [4] %100 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %104 = andi %87, %103 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %107 = cmpi eq, %104, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %110 = shrsi %86#3, %109 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %113 = shli %86#2, %112 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %114 = addi %86#1, %113 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %117 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %118 = addi %117, %116 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %119 = buffer %107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %120 = select %119[%110, %118] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %122:6 = fork [6] %121 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %123 = trunci %122#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %124 = addi %18#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %127 = cmpi eq, %122#5, %126 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %128 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %129 = select %101#3[%128, %122#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %130 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %131 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %132 = select %101#2[%130, %131] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %135 = xori %101#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %136 = andi %135, %127 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %137 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %138 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %139 = ori %137, %138 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %140:4 = fork [4] %139 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %143 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %144 = andi %143, %142 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %147 = cmpi eq, %144, %146 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %150 = shrsi %122#3, %149 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %153 = shli %122#2, %152 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %154 = addi %122#1, %153 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %157 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %158 = addi %157, %156 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %159 = select %147[%150, %158] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %161:6 = fork [6] %160 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %162 = buffer %161#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %163 = trunci %162 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %164 = addi %18#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %167 = cmpi eq, %161#5, %166 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %168 = buffer %140#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %169 = select %168[%129, %161#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %170 = buffer %164, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %171 = select %140#2[%132, %170] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %174 = xori %140#1, %173 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %176 = andi %175, %167 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %177 = buffer %140#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %178 = ori %177, %176 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %183 = andi %163, %182 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %186 = cmpi eq, %183, %185 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %189 = shrsi %161#3, %188 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %192 = shli %161#2, %191 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %193 = addi %161#1, %192 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %196 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %197 = addi %196, %195 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %198 = select %186[%189, %197] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %200:6 = fork [6] %199 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %201 = trunci %200#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %202 = addi %18#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %205 = cmpi eq, %200#5, %204 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %206 = select %180#3[%169, %200#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %207 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %208 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %209 = select %180#2[%207, %208] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %212 = xori %180#1, %211 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %213 = andi %212, %205 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %214 = ori %180#0, %213 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %216:4 = fork [4] %215 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %219 = buffer %201, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %220 = andi %219, %218 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %223 = cmpi eq, %220, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %226 = shrsi %200#3, %225 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %229 = shli %200#2, %228 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %230 = addi %200#1, %229 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %233 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %234 = addi %233, %232 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %235 = select %223[%226, %234] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %237:6 = fork [6] %236 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %238 = trunci %237#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %239 = addi %18#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %242 = cmpi eq, %237#5, %241 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %243 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %244 = select %216#3[%243, %237#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %245 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %246 = select %216#2[%209, %245] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %249 = xori %216#1, %248 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %250 = andi %249, %242 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %251 = ori %216#0, %250 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %253:4 = fork [4] %252 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %256 = buffer %238, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %257 = andi %256, %255 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %260 = cmpi eq, %257, %259 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %261 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %262 = constant %261 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %263 = shrsi %237#3, %262 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %266 = shli %237#2, %265 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %267 = addi %237#1, %266 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %270 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %271 = addi %270, %269 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %272 = select %260[%263, %271] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %274:6 = fork [6] %273 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %275 = trunci %274#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %276 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %277 = addi %18#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %280 = cmpi eq, %274#5, %279 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %281 = select %253#3[%244, %274#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %282 = buffer %277, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %283 = select %253#2[%246, %282] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %284 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %285 = constant %284 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %286 = xori %253#1, %285 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %287 = andi %286, %280 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %288 = ori %253#0, %287 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %290:4 = fork [4] %289 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %291 = andi %275, %276 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %292 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %293 = buffer %291, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %294 = cmpi eq, %293, %292 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %297 = shrsi %274#3, %296 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %298 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %299 = constant %298 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %300 = shli %274#2, %299 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %301 = addi %274#1, %300 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %302 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %303 = constant %302 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %304 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %305 = addi %304, %303 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %306 = select %294[%297, %305] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %307 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %308:2 = fork [2] %307 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %309 = buffer %18#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %310 = addi %309, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %311 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %312 = constant %311 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %313 = cmpi eq, %308#1, %312 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %314 = select %290#3[%281, %308#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %315 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %316 = select %290#2[%315, %310] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %317 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %318 = constant %317 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %319 = xori %290#1, %318 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %320 = andi %319, %313 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %321 = ori %290#0, %320 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %323:3 = fork [3] %322 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %324 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %323#2, %324 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %325 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %323#1, %325 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %326 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %323#0, %326 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %327 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %327, %0#1 : <i32>, <>
  }
}

