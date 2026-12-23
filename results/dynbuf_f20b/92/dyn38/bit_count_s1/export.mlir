module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %17#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %17#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %34 = addi %12#7, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %37 = addi %16#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %38 = andi %16#0, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %40:5 = fork [5] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %43 = cmpi eq, %40#4, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %45 = addi %12#6, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %48 = addi %40#3, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %49 = andi %40#2, %48 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %53 = cmpi eq, %50#3, %52 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %54 = select %44#2[%34, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %55 = select %44#1[%40#1, %50#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %58 = cmpi ne, %40#0, %57 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %59 = andi %58, %53 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %60 = ori %44#0, %59 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %61:4 = fork [4] %60 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %62 = addi %12#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %65 = addi %50#1, %64 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %66 = andi %50#0, %65 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %70 = cmpi eq, %67#3, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %71 = select %61#3[%54, %62] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %72 = select %61#2[%55, %67#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %75 = xori %61#1, %74 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %76 = andi %75, %70 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %77 = ori %61#0, %76 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %79 = addi %12#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %82 = addi %67#1, %81 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %83 = andi %67#0, %82 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %87 = cmpi eq, %84#3, %86 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %88 = select %78#3[%71, %79] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %89 = select %78#2[%72, %84#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %92 = xori %78#1, %91 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %93 = andi %92, %87 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %94 = ori %78#0, %93 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %95:4 = fork [4] %94 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %96 = addi %12#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %99 = addi %84#1, %98 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %100 = andi %84#0, %99 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %101:4 = fork [4] %100 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %104 = cmpi eq, %101#3, %103 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %105 = select %95#3[%88, %96] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %106 = select %95#2[%89, %101#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %109 = xori %95#1, %108 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %110 = andi %109, %104 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %111 = ori %95#0, %110 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %113 = addi %12#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %116 = addi %101#1, %115 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %117 = andi %101#0, %116 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %121 = cmpi eq, %118#3, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %122 = select %112#3[%105, %113] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %123 = select %112#2[%106, %118#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %126 = xori %112#1, %125 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %127 = andi %126, %121 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %128 = ori %112#0, %127 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %129:4 = fork [4] %128 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %130 = addi %12#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %133 = addi %118#1, %132 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %134 = andi %118#0, %133 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %135:4 = fork [4] %134 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %138 = cmpi eq, %135#3, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %139 = select %129#3[%122, %130] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %140 = select %129#2[%123, %135#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %143 = xori %129#1, %142 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %144 = andi %143, %138 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %145 = ori %129#0, %144 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %147 = addi %12#0, %33 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %150 = addi %135#1, %149 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %151 = andi %135#0, %150 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %152:2 = fork [2] %151 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %155 = cmpi eq, %152#1, %154 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %156 = select %146#3[%139, %147] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %157 = select %146#2[%140, %152#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %160 = xori %146#1, %159 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %161 = andi %160, %155 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %162 = ori %146#0, %161 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %163:3 = fork [3] %162 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %163#2, %156 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %164 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %163#1, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %163#0, %157 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %165 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %165, %0#1 : <i32>, <>
  }
}

