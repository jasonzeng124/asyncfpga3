module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %17#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %13 = mux %17#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16:8 = fork [8] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %38 = andi %12, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %41 = cmpi eq, %38, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %44 = shrsi %11#3, %43 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %47 = shli %11#2, %46 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %48 = addi %11#1, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %51 = addi %48, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %52 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %53 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %54 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %55 = select %52[%53, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %56:7 = fork [7] %55 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %57 = trunci %56#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %58 = addi %16#7, %19 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %61 = cmpi eq, %56#6, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %65 = andi %57, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %68 = cmpi eq, %65, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %71 = shrsi %56#5, %70 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %74 = shli %56#4, %73 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %75 = addi %56#3, %74 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %78 = addi %75, %77 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %79 = select %68[%71, %78] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %80:6 = fork [6] %79 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %82 = addi %16#6, %23 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %85 = cmpi eq, %80#5, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %86 = select %62#2[%56#2, %80#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %87 = buffer %62#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %88 = select %87[%58, %82] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %91 = cmpi ne, %56#1, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %92 = andi %91, %85 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %93 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %95 = ori %93, %94 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %96:4 = fork [4] %95 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %99 = andi %81, %98 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %102 = cmpi eq, %99, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %105 = shrsi %80#3, %104 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %108 = shli %80#2, %107 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %109 = addi %80#1, %108 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %112 = addi %109, %111 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %113 = select %102[%105, %112] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %114:6 = fork [6] %113 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %115 = trunci %114#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %116 = addi %16#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %119 = buffer %114#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %120 = cmpi eq, %119, %118 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %121 = buffer %114#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %122 = select %96#3[%86, %121] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %123 = buffer %96#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %124 = select %123[%88, %116] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %127 = xori %96#1, %126 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %128 = andi %127, %120 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %129 = ori %96#0, %128 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %133 = andi %115, %132 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %136 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %137 = cmpi eq, %136, %135 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %140 = shrsi %114#3, %139 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %143 = shli %114#2, %142 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %144 = addi %114#1, %143 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %147 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %148 = addi %147, %146 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %149 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %150 = select %137[%149, %148] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %151:6 = fork [6] %150 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %152 = trunci %151#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %153 = addi %16#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %156 = cmpi eq, %151#5, %155 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %157 = select %130#3[%122, %151#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %158 = buffer %130#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %159 = select %158[%124, %153] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %162 = xori %130#1, %161 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %163 = andi %162, %156 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %164 = ori %130#0, %163 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %165:4 = fork [4] %164 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %168 = andi %152, %167 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %171 = cmpi eq, %168, %170 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %174 = shrsi %151#3, %173 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %177 = shli %151#2, %176 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %178 = addi %151#1, %177 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %181 = addi %178, %180 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %182 = select %171[%174, %181] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %183:6 = fork [6] %182 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %184 = trunci %183#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %185 = addi %16#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %188 = cmpi eq, %183#5, %187 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %189 = select %165#3[%157, %183#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %190 = buffer %165#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %191 = select %190[%159, %185] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %194 = xori %165#1, %193 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %195 = andi %194, %188 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %196 = ori %165#0, %195 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %198:4 = fork [4] %197 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %201 = andi %184, %200 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %204 = cmpi eq, %201, %203 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %207 = buffer %183#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %208 = shrsi %207, %206 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %211 = shli %183#2, %210 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %212 = addi %183#1, %211 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %215 = addi %212, %214 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %216 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %217 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %218 = select %216[%208, %217] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %219:6 = fork [6] %218 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %220 = trunci %219#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %221 = addi %16#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %224 = cmpi eq, %219#5, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %225 = select %198#3[%189, %219#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %226 = select %198#2[%191, %221] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %229 = xori %198#1, %228 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %230 = andi %229, %224 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %231 = ori %198#0, %230 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %232:4 = fork [4] %231 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %235 = andi %220, %234 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %236 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %237 = constant %236 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %238 = cmpi eq, %235, %237 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %241 = shrsi %219#3, %240 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %244 = shli %219#2, %243 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %245 = addi %219#1, %244 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %248 = addi %245, %247 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %249 = select %238[%241, %248] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %250:6 = fork [6] %249 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %251 = trunci %250#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %252 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %253 = addi %16#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %256 = cmpi eq, %250#5, %255 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %257 = select %232#3[%225, %250#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %258 = select %232#2[%226, %253] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %259 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %260 = constant %259 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %261 = xori %232#1, %260 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %262 = andi %261, %256 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %263 = ori %232#0, %262 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %264:4 = fork [4] %263 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %265 = andi %251, %252 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %266 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %267 = cmpi eq, %265, %266 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %270 = shrsi %250#3, %269 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %273 = shli %250#2, %272 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %274 = addi %250#1, %273 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %277 = addi %274, %276 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %278 = select %267[%270, %277] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %279:2 = fork [2] %278 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %280 = addi %16#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %283 = cmpi eq, %279#1, %282 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %284 = select %264#3[%257, %279#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %285 = select %264#2[%258, %280] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %288 = xori %264#1, %287 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %289 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %290 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %291 = andi %290, %289 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %292 = buffer %264#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %293 = ori %292, %291 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %294:3 = fork [3] %293 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %295 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %294#2, %295 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %296 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %294#1, %296 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %297 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %294#0, %297 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %298 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %298, %0#1 : <i32>, <>
  }
}

