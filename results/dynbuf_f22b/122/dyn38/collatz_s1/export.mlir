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
    %9 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %10 = mux %21#0 [%falseResult_3, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %15 = mux %21#1 [%7, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %19 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <>
    %result, %index = control_merge [%falseResult_1, %19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20 = buffer %index, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %40 = andi %13, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = cmpi eq, %40, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %46 = shrsi %12#3, %45 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %49 = shli %12#2, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %50 = addi %12#1, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %53 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %54 = addi %53, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %55 = select %43[%46, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %57:7 = fork [7] %56 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %61 = addi %18#7, %60 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %64 = cmpi eq, %57#6, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %65 = buffer %64, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %69 = andi %58, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %72 = cmpi eq, %69, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %75 = shrsi %57#5, %74 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %78 = shli %57#4, %77 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %79 = addi %57#3, %78 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %82 = addi %79, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %83 = select %72[%75, %82] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %84 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %86:6 = fork [6] %85 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %87 = trunci %86#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %88 = addi %18#6, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %91 = cmpi eq, %86#5, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %92 = select %66#2[%57#2, %86#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %93 = buffer %66#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %94 = select %93[%61, %88] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %97 = cmpi ne, %57#1, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %99 = andi %98, %91 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %100 = ori %66#0, %99 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %106 = andi %87, %105 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %109 = cmpi eq, %106, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %112 = shrsi %86#3, %111 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %115 = shli %86#2, %114 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %116 = addi %86#1, %115 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %119 = addi %116, %118 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %120 = select %109[%112, %119] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %123:6 = fork [6] %122 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %124 = trunci %123#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %125 = addi %18#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %128 = cmpi eq, %123#5, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %129 = select %103#3[%92, %123#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %130 = buffer %103#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %131 = select %130[%94, %125] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %134 = xori %103#1, %133 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %135 = andi %134, %128 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %136 = ori %103#0, %135 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %137 = buffer %136, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %138:4 = fork [4] %137 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %141 = andi %124, %140 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %144 = cmpi eq, %141, %143 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %147 = shrsi %123#3, %146 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %150 = shli %123#2, %149 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %151 = addi %123#1, %150 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %154 = addi %151, %153 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %155 = select %144[%147, %154] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %156 = buffer %155, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %157:6 = fork [6] %156 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %158 = trunci %157#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %159 = addi %18#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %162 = cmpi eq, %157#5, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %163 = select %138#3[%129, %157#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %164 = buffer %138#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %165 = select %164[%131, %159] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %168 = xori %138#1, %167 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %169 = andi %168, %162 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %170 = ori %138#0, %169 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %173:4 = fork [4] %172 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %176 = andi %158, %175 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %179 = cmpi eq, %176, %178 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %182 = shrsi %157#3, %181 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %185 = shli %157#2, %184 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %186 = addi %157#1, %185 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %189 = addi %186, %188 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %190 = select %179[%182, %189] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %193:6 = fork [6] %192 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %194 = trunci %193#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %195 = addi %18#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %198 = cmpi eq, %193#5, %197 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %199 = select %173#3[%163, %193#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %200 = select %173#2[%165, %195] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %203 = xori %173#1, %202 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %204 = andi %203, %198 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %205 = ori %173#0, %204 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %206:4 = fork [4] %205 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %209 = andi %194, %208 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %212 = cmpi eq, %209, %211 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %215 = shrsi %193#3, %214 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %218 = shli %193#2, %217 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %219 = addi %193#1, %218 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %222 = addi %219, %221 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %223 = select %212[%215, %222] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %224:6 = fork [6] %223 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %225 = trunci %224#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %226 = addi %18#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %229 = cmpi eq, %224#5, %228 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %230 = select %206#3[%199, %224#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %231 = select %206#2[%200, %226] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %234 = xori %206#1, %233 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %235 = andi %234, %229 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %236 = ori %206#0, %235 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %237:4 = fork [4] %236 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %240 = andi %225, %239 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %243 = cmpi eq, %240, %242 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %246 = shrsi %224#3, %245 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %249 = shli %224#2, %248 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %250 = addi %224#1, %249 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %253 = addi %250, %252 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %254 = select %243[%246, %253] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %256:6 = fork [6] %255 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %257 = trunci %256#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %258 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %259 = addi %18#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %262 = cmpi eq, %256#5, %261 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %263 = select %237#3[%230, %256#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %264 = select %237#2[%231, %259] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %267 = buffer %237#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %268 = xori %267, %266 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %269 = andi %268, %262 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %270 = buffer %237#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %271 = ori %270, %269 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %273:4 = fork [4] %272 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %274 = andi %257, %258 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %275 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %276 = buffer %274, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %277 = cmpi eq, %276, %275 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %280 = shrsi %256#3, %279 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %283 = buffer %256#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %284 = shli %283, %282 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %285 = addi %256#1, %284 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %288 = buffer %285, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %289 = addi %288, %287 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %290 = select %277[%280, %289] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %293 = buffer %18#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %294 = addi %293, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %297 = cmpi eq, %292#1, %296 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %298 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %299 = buffer %292#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %300 = select %273#3[%298, %299] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %301 = select %273#2[%264, %294] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %302 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %303 = constant %302 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %304 = xori %273#1, %303 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %305 = buffer %297, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %306 = andi %304, %305 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %307 = ori %273#0, %306 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %308 = buffer %307, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %309:3 = fork [3] %308 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %310 = buffer %301, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %309#2, %310 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %311 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %312 = buffer %309#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %312, %311 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %313 = buffer %300, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %309#0, %313 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %314 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %314, %0#1 : <i32>, <>
  }
}

