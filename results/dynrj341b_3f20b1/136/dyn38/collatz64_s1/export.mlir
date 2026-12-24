module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.250000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %19#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %13 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %14 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %15 = mux %13 [%7, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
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
    %40 = andi %12, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %44 = cmpi eq, %43, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %47 = buffer %11#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %48 = shrsi %47, %46 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %51 = shli %11#2, %50 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %52 = addi %11#1, %51 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %55 = addi %52, %54 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %57 = select %44[%48, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58:7 = fork [7] %57 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %59 = trunci %58#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %60 = addi %18#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %63 = buffer %58#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %64 = cmpi eq, %63, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %69 = andi %59, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %72 = cmpi eq, %69, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %75 = shrsi %58#5, %74 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %78 = shli %58#4, %77 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %79 = addi %58#3, %78 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %82 = addi %79, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %83 = select %72[%75, %82] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %85:6 = fork [6] %84 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %86 = trunci %85#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %87 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %90 = cmpi eq, %85#5, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %91 = buffer %66#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %92 = select %91[%58#2, %85#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %93 = select %66#1[%60, %87] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %96 = cmpi ne, %58#1, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %97 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %98 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %99 = andi %98, %97 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %100 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %101 = ori %100, %99 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %105 = andi %86, %104 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %108 = cmpi eq, %105, %107 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %111 = shrsi %85#3, %110 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %114 = shli %85#2, %113 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %115 = addi %85#1, %114 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %118 = addi %115, %117 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %119 = select %108[%111, %118] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %121:6 = fork [6] %120 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %122 = trunci %121#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %123 = addi %18#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %126 = cmpi eq, %121#5, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %127 = select %102#3[%92, %121#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %128 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %129 = select %102#2[%93, %128] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %132 = xori %102#1, %131 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %133 = andi %132, %126 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %134 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %135 = ori %102#0, %134 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %136 = buffer %135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %137:4 = fork [4] %136 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %140 = andi %122, %139 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %143 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %144 = cmpi eq, %143, %142 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %147 = shrsi %121#3, %146 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %150 = shli %121#2, %149 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %151 = addi %121#1, %150 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %154 = addi %151, %153 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %156 = select %144[%147, %155] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %157:6 = fork [6] %156 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %158 = trunci %157#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %159 = buffer %18#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %160 = addi %159, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %163 = buffer %157#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %164 = cmpi eq, %163, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %165 = select %137#3[%127, %157#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %166 = select %137#2[%129, %160] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %169 = xori %137#1, %168 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %171 = andi %170, %164 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %172 = buffer %137#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %173 = ori %172, %171 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %178 = andi %158, %177 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %181 = cmpi eq, %178, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %184 = shrsi %157#3, %183 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %187 = shli %157#2, %186 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %188 = addi %157#1, %187 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %191 = addi %188, %190 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %192 = select %181[%184, %191] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %194:6 = fork [6] %193 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %195 = trunci %194#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %196 = addi %18#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %199 = cmpi eq, %194#5, %198 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %200 = buffer %194#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %201 = select %175#3[%165, %200] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %202 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %203 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %204 = select %175#2[%202, %203] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %207 = xori %175#1, %206 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %208 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %209 = andi %207, %208 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %210 = ori %175#0, %209 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %211:4 = fork [4] %210 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %214 = andi %195, %213 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %217 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %218 = cmpi eq, %217, %216 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %221 = shrsi %194#3, %220 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %224 = shli %194#2, %223 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %225 = addi %194#1, %224 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %228 = addi %225, %227 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %230 = select %218[%221, %229] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %231:6 = fork [6] %230 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %232 = trunci %231#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %233 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %234 = addi %233, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %237 = cmpi eq, %231#5, %236 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %238 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %239 = select %211#3[%238, %231#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %240 = select %211#2[%204, %234] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %243 = xori %211#1, %242 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %244 = andi %243, %237 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %245 = ori %211#0, %244 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %247:4 = fork [4] %246 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %248 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %249 = constant %248 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %250 = andi %232, %249 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %253 = cmpi eq, %250, %252 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %256 = shrsi %231#3, %255 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %259 = shli %231#2, %258 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %260 = addi %231#1, %259 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %261 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %262 = constant %261 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %263 = addi %260, %262 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %264 = select %253[%256, %263] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %266:6 = fork [6] %265 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %267 = trunci %266#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %268 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %269 = buffer %18#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %270 = addi %269, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %273 = cmpi eq, %266#5, %272 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %274 = buffer %266#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %275 = select %247#3[%239, %274] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %276 = select %247#2[%240, %270] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %277 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %278 = constant %277 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %279 = xori %247#1, %278 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %280 = andi %279, %273 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %281 = ori %247#0, %280 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %282:4 = fork [4] %281 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %283 = andi %267, %268 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %284 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %285 = cmpi eq, %283, %284 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %288 = shrsi %266#3, %287 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %289 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %290 = constant %289 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %291 = shli %266#2, %290 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %292 = addi %266#1, %291 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %293 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %294 = constant %293 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %295 = addi %292, %294 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %296 = select %285[%288, %295] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %297:2 = fork [2] %296 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %298 = buffer %18#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %299 = addi %298, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %300 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %301 = constant %300 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %302 = cmpi eq, %297#1, %301 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %303 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %304 = buffer %282#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %305 = buffer %297#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %306 = select %304[%303, %305] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %307 = buffer %282#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %308 = select %307[%276, %299] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %309 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %310 = constant %309 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %311 = xori %282#1, %310 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %312 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %313 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %314 = andi %313, %312 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %315 = buffer %282#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %316 = ori %315, %314 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %317:3 = fork [3] %316 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %317#2, %308 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %318 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %317#1, %318 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %317#0, %306 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %319 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %319, %0#1 : <i32>, <>
  }
}

