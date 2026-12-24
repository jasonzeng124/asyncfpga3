module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer114"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = mux %18#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %14 = mux %18#1 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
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
    %45 = buffer %12#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %46 = shrsi %45, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %49 = buffer %12#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %50 = shli %49, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %51 = buffer %12#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %52 = addi %51, %50 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %55 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %56 = addi %55, %54 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %57 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %59 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %60 = select %58[%46, %59] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %61:7 = fork [7] %60 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %62 = trunci %61#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %63 = addi %17#7, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %66 = cmpi eq, %61#6, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %72 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %73 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %74 = andi %73, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %77 = cmpi eq, %74, %76 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %80 = shrsi %61#5, %79 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %83 = buffer %61#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %84 = shli %83, %82 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %85 = buffer %61#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %86 = addi %85, %84 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %89 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %90 = addi %89, %88 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %91 = select %77[%80, %90] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %94:6 = fork [6] %93 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %95 = trunci %94#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %96 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %99 = cmpi eq, %94#5, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %100 = buffer %61#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %101 = select %69#2[%100, %94#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %102 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %103 = select %102[%63, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %106 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %107 = cmpi ne, %106, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %108 = andi %107, %99 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %109 = ori %69#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %115 = andi %95, %114 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %118 = cmpi eq, %115, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %121 = shrsi %94#3, %120 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %124 = shli %94#2, %123 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %125 = addi %94#1, %124 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %128 = addi %125, %127 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %129 = select %118[%121, %128] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %132:6 = fork [6] %131 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %133 = trunci %132#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %134 = addi %17#5, %26 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %137 = cmpi eq, %132#5, %136 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %138 = buffer %132#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %139 = select %112#3[%101, %138] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %140 = select %112#2[%103, %134] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %143 = xori %112#1, %142 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %144 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %146 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %147 = andi %146, %145 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %148 = ori %112#0, %147 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %149:4 = fork [4] %148 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %152 = andi %133, %151 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %155 = cmpi eq, %152, %154 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %158 = shrsi %132#3, %157 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %161 = shli %132#2, %160 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %162 = addi %132#1, %161 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %165 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %166 = addi %165, %164 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %167 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %168 = select %167[%158, %166] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %170:6 = fork [6] %169 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %171 = trunci %170#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %172 = addi %17#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %175 = cmpi eq, %170#5, %174 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %176 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %178 = buffer %149#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %179 = buffer %170#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %180 = select %178[%177, %179] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %181 = select %149#2[%140, %172] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %184 = xori %149#1, %183 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %185 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %187 = andi %184, %186 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %188 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %190 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %192 = ori %189, %191 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %193:4 = fork [4] %192 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %196 = andi %171, %195 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %199 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %200 = cmpi eq, %199, %198 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %203 = shrsi %170#3, %202 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %206 = shli %170#2, %205 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %207 = addi %170#1, %206 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %210 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %211 = addi %210, %209 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %212 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %213 = select %200[%212, %211] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %215:6 = fork [6] %214 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %216 = trunci %215#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %217 = addi %17#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %218 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %219 = constant %218 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %220 = cmpi eq, %215#5, %219 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %221 = buffer %215#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %222 = select %193#3[%180, %221] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %223 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %225 = buffer %193#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %226 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %227 = select %225[%224, %226] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %230 = xori %193#1, %229 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %231 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %232 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %233 = andi %232, %231 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %234 = buffer %193#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %235 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %236 = ori %234, %235 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %237:4 = fork [4] %236 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %240 = andi %216, %239 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %243 = cmpi eq, %240, %242 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %246 = shrsi %215#3, %245 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %249 = shli %215#2, %248 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %250 = addi %215#1, %249 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %253 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %254 = addi %253, %252 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %255 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %257 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %259 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %261 = select %256[%258, %260] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %262:6 = fork [6] %261 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %263 = trunci %262#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %264 = buffer %17#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %265 = addi %264, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %268 = cmpi eq, %262#5, %267 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %269 = select %237#3[%222, %262#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %270 = select %237#2[%227, %265] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %273 = xori %237#1, %272 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %274 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %276 = buffer %273, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %277 = andi %276, %275 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %278 = buffer %237#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %280 = ori %279, %277 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %281:4 = fork [4] %280 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %282 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %283 = constant %282 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %284 = andi %263, %283 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %285 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %286 = constant %285 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %287 = cmpi eq, %284, %286 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %288 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %289 = constant %288 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %290 = shrsi %262#3, %289 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %291 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %292 = constant %291 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %293 = shli %262#2, %292 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %294 = addi %262#1, %293 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %297 = addi %294, %296 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %298 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %300 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i64>
    %301 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i64>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i64>
    %303 = select %299[%300, %302] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %304:6 = fork [6] %303 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %305 = trunci %304#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %306 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %307 = buffer %17#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %308 = addi %307, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %309 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %310 = constant %309 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %311 = buffer %304#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i64>
    %313 = cmpi eq, %312, %310 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %314 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %316 = buffer %281#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %318 = buffer %304#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %320 = select %317[%315, %319] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %321 = buffer %281#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %323 = select %322[%270, %308] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %324 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %325 = constant %324 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %326 = buffer %281#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %328 = xori %327, %325 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %329 = andi %328, %313 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %330 = buffer %281#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %332 = ori %331, %329 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %333:4 = fork [4] %332 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %334 = andi %305, %306 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %335 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %336 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %337 = cmpi eq, %336, %335 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %338 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %339 = constant %338 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %340 = buffer %304#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %341 = shrsi %340, %339 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %342 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %343 = constant %342 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %344 = shli %304#2, %343 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %345 = buffer %304#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i64>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %347 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i64>
    %348 = addi %346, %347 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %349 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %350 = constant %349 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %351 = addi %348, %350 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i64>
    %353 = select %337[%341, %352] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i64>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i64>
    %356:2 = fork [2] %355 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %357 = buffer %17#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %358 = addi %357, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %359 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %360 = constant %359 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %361 = cmpi eq, %356#1, %360 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %362 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %363 = buffer %333#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %365 = buffer %356#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %366 = select %364[%362, %365] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %367 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %368 = buffer %367, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %369 = buffer %333#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %371 = select %370[%368, %358] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %372 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %373 = constant %372 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %374 = xori %333#1, %373 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %376 = buffer %375, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %377 = andi %376, %361 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %378 = buffer %333#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %380 = ori %379, %377 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %381 = buffer %380, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %383:3 = fork [3] %382 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %383#2, %371 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %384 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %385 = buffer %384, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_6, %falseResult_7 = cond_br %383#1, %385 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %383#0, %366 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %386 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %386, %0#1 : <i32>, <>
  }
}

