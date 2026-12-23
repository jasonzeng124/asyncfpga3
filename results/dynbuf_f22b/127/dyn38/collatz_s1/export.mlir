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
    %8 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer93"} : <i1>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %10 = mux %19#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = mux %19#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %38 = andi %14, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %41 = cmpi eq, %38, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %44 = shrsi %13#3, %43 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %47 = shli %13#2, %46 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %48 = addi %13#1, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %51 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %53 = addi %52, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %54 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %56 = select %55[%44, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %59:7 = fork [7] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %63 = addi %18#7, %62 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %66 = cmpi eq, %59#6, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %67 = buffer %66, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %71 = andi %60, %70 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %74 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %75 = cmpi eq, %74, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %78 = shrsi %59#5, %77 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %81 = shli %59#4, %80 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %82 = addi %59#3, %81 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %85 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %86 = addi %85, %84 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %88 = select %75[%78, %87] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %91:6 = fork [6] %90 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %92 = trunci %91#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %93 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %96 = cmpi eq, %91#5, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %97 = buffer %91#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %98 = select %68#2[%59#2, %97] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %99 = select %68#1[%63, %93] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %102 = cmpi ne, %59#1, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %104 = andi %103, %96 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %107 = ori %68#0, %106 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %111 = andi %92, %110 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %114 = cmpi eq, %111, %113 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %117 = shrsi %91#3, %116 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %120 = shli %91#2, %119 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %121 = addi %91#1, %120 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %126 = addi %125, %123 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %127 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %128 = select %127[%117, %126] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %131:6 = fork [6] %130 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %132 = trunci %131#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %133 = addi %18#5, %21 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %136 = cmpi eq, %131#5, %135 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %137 = buffer %108#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %138 = select %137[%98, %131#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %139 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %140 = select %108#2[%139, %133] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %143 = xori %108#1, %142 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %146 = andi %145, %136 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %147 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %148 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %149 = ori %147, %148 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %155 = buffer %132, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %156 = andi %155, %154 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %159 = cmpi eq, %156, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %162 = shrsi %131#3, %161 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %165 = shli %131#2, %164 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %166 = addi %131#1, %165 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %169 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %170 = addi %169, %168 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %172 = select %159[%162, %171] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %175:6 = fork [6] %174 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %176 = trunci %175#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %177 = addi %18#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %180 = cmpi eq, %175#5, %179 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %181 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %183 = select %152#3[%182, %175#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %184 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %186 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %187 = select %152#2[%185, %186] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %190 = xori %152#1, %189 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %191 = andi %190, %180 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %192 = ori %152#0, %191 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %195:4 = fork [4] %194 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %198 = andi %176, %197 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %201 = cmpi eq, %198, %200 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %204 = shrsi %175#3, %203 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %207 = shli %175#2, %206 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %208 = addi %175#1, %207 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %212 = addi %211, %210 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %213 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %214 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %216 = select %213[%214, %215] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %218:6 = fork [6] %217 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %219 = trunci %218#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %220 = buffer %18#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %221 = addi %220, %29 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %224 = cmpi eq, %218#5, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %225 = buffer %218#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %226 = select %195#3[%183, %225] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %227 = select %195#2[%187, %221] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %230 = xori %195#1, %229 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %231 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %232 = andi %230, %231 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %233 = ori %195#0, %232 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %236:4 = fork [4] %235 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %239 = andi %219, %238 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %242 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %243 = cmpi eq, %242, %241 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %246 = shrsi %218#3, %245 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %249 = shli %218#2, %248 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %250 = addi %218#1, %249 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %253 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %255 = addi %254, %252 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %256 = select %243[%246, %255] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %259:6 = fork [6] %258 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %260 = trunci %259#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %261 = addi %18#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %264 = cmpi eq, %259#5, %263 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %265 = select %236#3[%226, %259#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %266 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %268 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %269 = select %236#2[%267, %268] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %270 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %271 = constant %270 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %272 = xori %236#1, %271 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %273 = andi %272, %264 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %274 = ori %236#0, %273 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %277:4 = fork [4] %276 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %280 = andi %260, %279 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %283 = cmpi eq, %280, %282 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %284 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %285 = constant %284 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %286 = shrsi %259#3, %285 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %289 = shli %259#2, %288 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %290 = addi %259#1, %289 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %291 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %292 = constant %291 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %293 = addi %290, %292 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %294 = buffer %283, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %295 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %297 = select %294[%286, %296] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %300:6 = fork [6] %299 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %301 = trunci %300#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %302 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %303 = addi %18#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %304 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %305 = constant %304 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %306 = cmpi eq, %300#5, %305 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %307 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %309 = select %277#3[%308, %300#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %310 = buffer %303, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %311 = select %277#2[%269, %310] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %312 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %313 = constant %312 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %314 = xori %277#1, %313 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %315 = andi %314, %306 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %316 = ori %277#0, %315 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %319:4 = fork [4] %318 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %320 = andi %301, %302 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %321 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %322 = buffer %320, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %323 = cmpi eq, %322, %321 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %324 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %325 = constant %324 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %326 = shrsi %300#3, %325 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %327 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %328 = constant %327 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %329 = shli %300#2, %328 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %330 = addi %300#1, %329 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %331 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %332 = constant %331 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %333 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %335 = addi %334, %332 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %336 = select %323[%326, %335] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %339:2 = fork [2] %338 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %340 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %341 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %342 = constant %341 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %343 = cmpi eq, %339#1, %342 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %344 = buffer %309, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %346 = buffer %319#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %347 = buffer %339#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %348 = select %346[%345, %347] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %349 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %351 = buffer %319#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %352 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i32>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i32>
    %354 = select %351[%350, %353] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %355 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %356 = constant %355 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %357 = xori %319#1, %356 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %358 = andi %357, %343 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %359 = ori %319#0, %358 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i1>
    %362:3 = fork [3] %361 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %362#2, %354 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %363 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %362#1, %364 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %362#0, %348 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %365 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i1>
    %366 = mux %365 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %366, %0#1 : <i32>, <>
  }
}

