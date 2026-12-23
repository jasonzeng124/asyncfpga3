module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer87"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer88"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = mux %24#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %16 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %17 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %19 = mux %16 [%9, %18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %22:8 = fork [8] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %23 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <>
    %result, %index = control_merge [%falseResult_1, %23]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %45 = andi %15, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %48 = buffer %45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %49 = cmpi eq, %48, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %52 = shrsi %14#3, %51 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %55 = shli %14#2, %54 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %56 = addi %14#1, %55 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %59 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %61 = addi %60, %58 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %62 = select %49[%52, %61] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %65:7 = fork [7] %64 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %66 = trunci %65#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %67 = addi %22#7, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %70 = cmpi eq, %65#6, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %76 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %77 = andi %76, %75 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %80 = cmpi eq, %77, %79 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %83 = shrsi %65#5, %82 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %86 = shli %65#4, %85 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %87 = addi %65#3, %86 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %90 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %92 = addi %91, %89 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %93 = select %80[%83, %92] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %96:6 = fork [6] %95 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %97 = trunci %96#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %98 = addi %22#6, %30 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %101 = cmpi eq, %96#5, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %102 = select %73#2[%65#2, %96#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %103 = buffer %73#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %104 = select %103[%67, %98] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %107 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %108 = cmpi ne, %107, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %109 = andi %108, %101 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %110 = ori %73#0, %109 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %113:4 = fork [4] %112 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %116 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %117 = andi %116, %115 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %120 = cmpi eq, %117, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %123 = shrsi %96#3, %122 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %126 = shli %96#2, %125 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %127 = addi %96#1, %126 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %130 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %132 = addi %131, %129 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %133 = select %120[%123, %132] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %136:6 = fork [6] %135 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %137 = trunci %136#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %138 = addi %22#5, %32 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %141 = cmpi eq, %136#5, %140 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %142 = select %113#3[%102, %136#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %143 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %144 = buffer %113#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %145 = select %144[%143, %138] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %148 = xori %113#1, %147 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %149 = andi %148, %141 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %150 = ori %113#0, %149 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %153:4 = fork [4] %152 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %156 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %157 = andi %156, %155 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %160 = cmpi eq, %157, %159 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %163 = shrsi %136#3, %162 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %166 = shli %136#2, %165 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %167 = addi %136#1, %166 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %170 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %172 = addi %171, %169 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %173 = select %160[%163, %172] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %176:6 = fork [6] %175 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %177 = trunci %176#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %178 = addi %22#4, %34 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %181 = cmpi eq, %176#5, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %182 = select %153#3[%142, %176#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %183 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %185 = buffer %153#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %186 = select %185[%184, %178] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %189 = xori %153#1, %188 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %190 = andi %189, %181 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %191 = ori %153#0, %190 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %194:4 = fork [4] %193 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %197 = andi %177, %196 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %200 = buffer %197, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %201 = cmpi eq, %200, %199 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %204 = shrsi %176#3, %203 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %207 = shli %176#2, %206 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %208 = addi %176#1, %207 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %213 = addi %212, %210 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %214 = select %201[%204, %213] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %217:6 = fork [6] %216 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %218 = buffer %217#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %219 = trunci %218 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %220 = addi %22#3, %36 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %223 = cmpi eq, %217#5, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %224 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %226 = select %194#3[%225, %217#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %227 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %228 = select %194#2[%227, %220] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %231 = xori %194#1, %230 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %232 = andi %231, %223 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %233 = ori %194#0, %232 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %236:4 = fork [4] %235 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %237 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %238 = constant %237 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %239 = andi %219, %238 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %242 = cmpi eq, %239, %241 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %245 = shrsi %217#3, %244 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %248 = shli %217#2, %247 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %249 = addi %217#1, %248 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %252 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %254 = addi %253, %251 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %255 = select %242[%245, %254] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %258:6 = fork [6] %257 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %259 = buffer %258#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %260 = trunci %259 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %261 = buffer %22#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %262 = addi %261, %38 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %263 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %264 = constant %263 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %265 = cmpi eq, %258#5, %264 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %266 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %268 = select %236#3[%267, %258#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %269 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %271 = select %236#2[%270, %262] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %274 = xori %236#1, %273 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %275 = andi %274, %265 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %276 = ori %236#0, %275 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %279:4 = fork [4] %278 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %282 = andi %260, %281 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %285 = cmpi eq, %282, %284 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %288 = shrsi %258#3, %287 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %289 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %290 = constant %289 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %291 = shli %258#2, %290 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %292 = addi %258#1, %291 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %293 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %294 = constant %293 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %295 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %297 = addi %296, %294 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %298 = select %285[%288, %297] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i64>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i64>
    %301:6 = fork [6] %300 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %302 = trunci %301#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %303 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %304 = addi %22#1, %40 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %305 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %306 = constant %305 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %307 = cmpi eq, %301#5, %306 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %308 = select %279#3[%268, %301#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %309 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %311 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %312 = select %279#2[%310, %311] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %313 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %314 = constant %313 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %315 = xori %279#1, %314 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %316 = andi %315, %307 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %317 = ori %279#0, %316 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %320:4 = fork [4] %319 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %321 = andi %302, %303 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %322 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %323 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %324 = cmpi eq, %323, %322 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %325 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %326 = constant %325 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %327 = shrsi %301#3, %326 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %328 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %329 = constant %328 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %330 = shli %301#2, %329 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %331 = addi %301#1, %330 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %332 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %333 = constant %332 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %334 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %336 = addi %335, %333 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %337 = select %324[%327, %336] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %340:2 = fork [2] %339 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %341 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %342 = addi %341, %42 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %343 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %344 = constant %343 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %345 = cmpi eq, %340#1, %344 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %346 = select %320#3[%308, %340#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %347 = select %320#2[%312, %342] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %348 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %349 = constant %348 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %350 = xori %320#1, %349 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %351 = andi %350, %345 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %352 = ori %320#0, %351 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %355:3 = fork [3] %354 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %356 = buffer %347, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %355#2, %356 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %357 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %355#1, %357 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %358 = buffer %346, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %355#0, %359 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %360 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %361 = mux %360 [%10, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %361, %0#1 : <i32>, <>
  }
}

