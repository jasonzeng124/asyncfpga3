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
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %53:7 = fork [7] %52 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %57 = addi %17#7, %56 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %60 = cmpi eq, %53#6, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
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
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %81:6 = fork [6] %80 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %83 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %86 = cmpi eq, %81#5, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %87 = buffer %81#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %88 = select %62#2[%53#2, %87] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %89 = buffer %62#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %90 = select %89[%57, %83] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %93 = cmpi ne, %53#1, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %94 = buffer %93, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %95 = andi %94, %86 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %97 = ori %62#0, %96 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %98:4 = fork [4] %97 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %101 = andi %82, %100 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %104 = cmpi eq, %101, %103 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %107 = shrsi %81#3, %106 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %110 = shli %81#2, %109 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %111 = addi %81#1, %110 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %114 = addi %111, %113 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %115 = select %104[%107, %114] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %117:6 = fork [6] %116 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %118 = trunci %117#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %119 = addi %17#5, %20 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %122 = cmpi eq, %117#5, %121 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %123 = select %98#3[%88, %117#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %124 = buffer %98#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %125 = select %124[%90, %119] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %128 = xori %98#1, %127 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %129 = andi %128, %122 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %130 = ori %98#0, %129 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %132:4 = fork [4] %131 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %135 = andi %118, %134 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %138 = cmpi eq, %135, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %141 = shrsi %117#3, %140 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %144 = shli %117#2, %143 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %145 = addi %117#1, %144 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %148 = addi %145, %147 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %149 = select %138[%141, %148] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %151:6 = fork [6] %150 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %152 = trunci %151#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %153 = addi %17#4, %26 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %156 = cmpi eq, %151#5, %155 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %157 = select %132#3[%123, %151#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %158 = buffer %132#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %159 = select %158[%125, %153] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %162 = xori %132#1, %161 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %163 = andi %162, %156 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %164 = ori %132#0, %163 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %166:4 = fork [4] %165 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %169 = andi %152, %168 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %172 = cmpi eq, %169, %171 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %175 = shrsi %151#3, %174 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %178 = shli %151#2, %177 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %179 = addi %151#1, %178 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %182 = addi %179, %181 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %183 = select %172[%175, %182] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %185:6 = fork [6] %184 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %186 = trunci %185#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %187 = addi %17#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %190 = cmpi eq, %185#5, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %191 = select %166#3[%157, %185#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %192 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %193 = select %166#2[%192, %187] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %196 = xori %166#1, %195 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %197 = andi %196, %190 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %198 = ori %166#0, %197 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %200:4 = fork [4] %199 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %203 = andi %186, %202 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %206 = cmpi eq, %203, %205 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %209 = shrsi %185#3, %208 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %212 = shli %185#2, %211 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %213 = addi %185#1, %212 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %216 = addi %213, %215 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %217 = select %206[%209, %216] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %219:6 = fork [6] %218 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %221 = buffer %17#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %222 = addi %221, %30 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %225 = cmpi eq, %219#5, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %226 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %227 = select %200#3[%226, %219#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %228 = select %200#2[%193, %222] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %231 = xori %200#1, %230 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %232 = andi %231, %225 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %233 = ori %200#0, %232 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %235:4 = fork [4] %234 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %236 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %237 = constant %236 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %238 = andi %220, %237 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %241 = cmpi eq, %238, %240 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %244 = shrsi %219#3, %243 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %245 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %246 = constant %245 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %247 = shli %219#2, %246 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %248 = addi %219#1, %247 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %249 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %250 = constant %249 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %251 = addi %248, %250 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %252 = select %241[%244, %251] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %254:6 = fork [6] %253 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %255 = trunci %254#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %256 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %257 = buffer %17#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %258 = addi %257, %32 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %259 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %260 = constant %259 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %261 = cmpi eq, %254#5, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %262 = select %235#3[%227, %254#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %263 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %264 = select %235#2[%263, %258] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %267 = xori %235#1, %266 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %268 = andi %267, %261 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %269 = ori %235#0, %268 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %271:4 = fork [4] %270 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %272 = andi %255, %256 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %273 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %274 = cmpi eq, %272, %273 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %277 = shrsi %254#3, %276 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %280 = shli %254#2, %279 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %281 = addi %254#1, %280 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %282 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %283 = constant %282 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %284 = addi %281, %283 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %285 = select %274[%277, %284] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %287:2 = fork [2] %286 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %288 = addi %17#0, %34 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %289 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %290 = constant %289 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %291 = cmpi eq, %287#1, %290 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %292 = select %271#3[%262, %287#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %293 = buffer %288, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %294 = select %271#2[%264, %293] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %297 = xori %271#1, %296 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %298 = andi %297, %291 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %299 = ori %271#0, %298 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %300:3 = fork [3] %299 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %300#2, %294 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %301 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %300#1, %301 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %300#0, %292 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %302 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %302, %0#1 : <i32>, <>
  }
}

