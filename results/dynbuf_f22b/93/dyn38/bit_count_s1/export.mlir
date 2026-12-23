module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %19#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %19#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %14 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %16 = mux %13 [%falseResult_3, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%falseResult_1, %18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %36 = addi %12#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %39 = addi %17#1, %38 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %40 = andi %17#0, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %41:5 = fork [5] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %44 = cmpi eq, %41#4, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %46 = addi %12#6, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %49 = addi %41#3, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %50 = andi %41#2, %49 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %54 = cmpi eq, %51#3, %53 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %55 = buffer %45#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %56 = select %55[%36, %46] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %57 = select %45#1[%41#1, %51#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %60 = cmpi ne, %41#0, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %61 = andi %60, %54 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %62 = ori %45#0, %61 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %64 = addi %12#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %67 = addi %51#1, %66 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %68 = andi %51#0, %67 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %72 = cmpi eq, %69#3, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %73 = buffer %63#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %74 = select %73[%56, %64] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %75 = select %63#2[%57, %69#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %78 = xori %63#1, %77 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %79 = andi %78, %72 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %80 = ori %63#0, %79 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %84 = addi %12#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %87 = addi %69#1, %86 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %88 = andi %69#0, %87 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %94 = cmpi eq, %91#3, %93 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %95 = select %83#3[%74, %84] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %96 = select %83#2[%75, %91#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %99 = xori %83#1, %98 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %100 = andi %99, %94 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %101 = ori %83#0, %100 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %103 = addi %12#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %106 = addi %91#1, %105 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %107 = andi %91#0, %106 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %111 = cmpi eq, %108#3, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %112 = select %102#3[%95, %103] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %113 = select %102#2[%96, %108#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %116 = xori %102#1, %115 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %117 = andi %116, %111 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %118 = ori %102#0, %117 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %119:4 = fork [4] %118 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %120 = addi %12#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %123 = addi %108#1, %122 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %124 = andi %108#0, %123 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %125:4 = fork [4] %124 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %128 = cmpi eq, %125#3, %127 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %129 = select %119#3[%112, %120] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %130 = select %119#2[%113, %125#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %133 = xori %119#1, %132 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %134 = andi %133, %128 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %135 = ori %119#0, %134 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %137 = addi %12#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %140 = addi %125#1, %139 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %141 = andi %125#0, %140 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %142:4 = fork [4] %141 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %145 = cmpi eq, %142#3, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %146 = select %136#3[%129, %137] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %147 = select %136#2[%130, %142#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %150 = xori %136#1, %149 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %151 = andi %150, %145 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %152 = ori %136#0, %151 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %153:4 = fork [4] %152 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %154 = addi %12#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %157 = addi %142#1, %156 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %158 = andi %142#0, %157 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %159:2 = fork [2] %158 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %162 = cmpi eq, %159#1, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %163 = select %153#3[%146, %154] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %164 = select %153#2[%147, %159#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %167 = xori %153#1, %166 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %168 = andi %167, %162 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %169 = ori %153#0, %168 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %170:3 = fork [3] %169 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %170#2, %163 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %171 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %trueResult_6, %falseResult_7 = cond_br %170#1, %171 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %170#0, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %172 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %172, %0#1 : <i32>, <>
  }
}

