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
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %53:7 = fork [7] %52 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %57 = addi %17#7, %56 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %60 = cmpi eq, %53#6, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = buffer %60, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %65 = andi %54, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %68 = cmpi eq, %65, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %71 = shrsi %53#5, %70 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %74 = shli %53#4, %73 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %75 = addi %53#3, %74 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %78 = addi %75, %77 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %79 = select %68[%71, %78] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %81:6 = fork [6] %80 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %83 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %86 = cmpi eq, %81#5, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %87 = select %62#2[%53#2, %81#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %88 = buffer %62#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %89 = select %88[%57, %83] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %92 = cmpi ne, %53#1, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %93 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %94 = andi %93, %86 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %95 = ori %62#0, %94 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %100 = andi %82, %99 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %103 = cmpi eq, %100, %102 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %106 = shrsi %81#3, %105 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %109 = shli %81#2, %108 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %110 = addi %81#1, %109 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %113 = addi %110, %112 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %114 = select %103[%106, %113] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %116:6 = fork [6] %115 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %117 = trunci %116#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %118 = addi %17#5, %20 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %121 = cmpi eq, %116#5, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %122 = select %97#3[%87, %116#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %123 = buffer %97#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %124 = select %123[%89, %118] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %127 = xori %97#1, %126 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %128 = andi %127, %121 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %129 = ori %97#0, %128 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %131:4 = fork [4] %130 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %134 = andi %117, %133 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %137 = cmpi eq, %134, %136 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %140 = shrsi %116#3, %139 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %143 = shli %116#2, %142 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %144 = addi %116#1, %143 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %147 = addi %144, %146 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %148 = select %137[%140, %147] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %150:6 = fork [6] %149 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %151 = trunci %150#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %152 = addi %17#4, %26 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %155 = cmpi eq, %150#5, %154 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %156 = buffer %150#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %157 = select %131#3[%122, %156] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %158 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %159 = buffer %131#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %160 = select %159[%158, %152] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %163 = xori %131#1, %162 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %164 = andi %163, %155 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %165 = ori %131#0, %164 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %167:4 = fork [4] %166 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %170 = andi %151, %169 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %173 = cmpi eq, %170, %172 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %176 = shrsi %150#3, %175 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %179 = shli %150#2, %178 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %180 = addi %150#1, %179 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %183 = addi %180, %182 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %184 = select %173[%176, %183] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %186:6 = fork [6] %185 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %188 = addi %17#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %191 = cmpi eq, %186#5, %190 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %192 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %193 = select %167#3[%192, %186#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %194 = select %167#2[%160, %188] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %197 = xori %167#1, %196 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %198 = andi %197, %191 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %199 = ori %167#0, %198 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %201:4 = fork [4] %200 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %204 = andi %187, %203 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %207 = cmpi eq, %204, %206 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %210 = shrsi %186#3, %209 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %213 = shli %186#2, %212 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %214 = addi %186#1, %213 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %217 = addi %214, %216 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %218 = select %207[%210, %217] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %220:6 = fork [6] %219 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %221 = trunci %220#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %222 = addi %17#2, %30 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %225 = cmpi eq, %220#5, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %226 = select %201#3[%193, %220#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %227 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %228 = buffer %222, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %229 = select %201#2[%227, %228] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %230 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %231 = constant %230 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %232 = xori %201#1, %231 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %233 = andi %232, %225 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %234 = ori %201#0, %233 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %236:4 = fork [4] %235 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %239 = andi %221, %238 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %242 = cmpi eq, %239, %241 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %245 = shrsi %220#3, %244 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %248 = shli %220#2, %247 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %249 = addi %220#1, %248 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %252 = addi %249, %251 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %253 = select %242[%245, %252] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %255:6 = fork [6] %254 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %256 = trunci %255#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %257 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %258 = addi %17#1, %32 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %259 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %260 = constant %259 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %261 = cmpi eq, %255#5, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %262 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %263 = select %236#3[%262, %255#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %264 = buffer %258, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %265 = select %236#2[%229, %264] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %268 = xori %236#1, %267 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %269 = andi %268, %261 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %270 = ori %236#0, %269 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %272:4 = fork [4] %271 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %273 = andi %256, %257 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %274 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %275 = cmpi eq, %273, %274 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %278 = shrsi %255#3, %277 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %279 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %280 = constant %279 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %281 = shli %255#2, %280 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %282 = addi %255#1, %281 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %285 = addi %282, %284 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %286 = select %275[%278, %285] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %289 = addi %17#0, %34 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %290 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %291 = constant %290 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %292 = cmpi eq, %288#1, %291 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %293 = select %272#3[%263, %288#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %294 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %295 = buffer %289, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %296 = select %272#2[%294, %295] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %297 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %298 = constant %297 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %299 = xori %272#1, %298 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %300 = andi %299, %292 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %301 = ori %272#0, %300 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %302:3 = fork [3] %301 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %302#2, %296 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %303 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %302#1, %303 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %302#0, %293 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %304 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %304, %0#1 : <i32>, <>
  }
}

