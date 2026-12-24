module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %39:5 = fork [5] %38 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %42 = cmpi eq, %39#4, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %44 = addi %12#6, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %47 = addi %39#3, %46 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %48 = andi %39#2, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %52 = cmpi eq, %49#3, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %53 = buffer %43#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %54 = select %53[%34, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %55 = select %43#1[%39#1, %49#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %58 = cmpi ne, %39#0, %57 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %59 = andi %58, %52 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %60 = ori %43#0, %59 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %62:4 = fork [4] %61 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %63 = addi %12#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %66 = addi %49#1, %65 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %67 = andi %49#0, %66 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %72 = cmpi eq, %69#3, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %73 = buffer %62#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %74 = select %73[%54, %63] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %75 = select %62#2[%55, %69#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %78 = xori %62#1, %77 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %79 = andi %78, %72 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %80 = ori %62#0, %79 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %82 = addi %12#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %85 = addi %69#1, %84 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %86 = andi %69#0, %85 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %90 = cmpi eq, %87#3, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %91 = buffer %81#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %92 = select %91[%74, %82] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %93 = select %81#2[%75, %87#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %96 = xori %81#1, %95 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %97 = andi %96, %90 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %98 = ori %81#0, %97 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %101 = addi %12#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %104 = addi %87#1, %103 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %105 = andi %87#0, %104 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %110 = cmpi eq, %107#3, %109 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %111 = select %100#3[%92, %101] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %112 = select %100#2[%93, %107#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %115 = xori %100#1, %114 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %116 = andi %115, %110 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %117 = ori %100#0, %116 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %119 = addi %12#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %122 = addi %107#1, %121 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %123 = andi %107#0, %122 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %127 = cmpi eq, %124#3, %126 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %128 = select %118#3[%111, %119] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %129 = select %118#2[%112, %124#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %132 = xori %118#1, %131 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %133 = andi %132, %127 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %134 = ori %118#0, %133 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %135:4 = fork [4] %134 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %136 = addi %12#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %139 = addi %124#1, %138 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %140 = andi %124#0, %139 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %141:4 = fork [4] %140 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %144 = cmpi eq, %141#3, %143 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %145 = select %135#3[%128, %136] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %146 = select %135#2[%129, %141#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %149 = xori %135#1, %148 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %150 = andi %149, %144 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %151 = ori %135#0, %150 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %153 = addi %12#0, %33 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %156 = addi %141#1, %155 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %157 = andi %141#0, %156 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %158:2 = fork [2] %157 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %161 = cmpi eq, %158#1, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %162 = select %152#3[%145, %153] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %163 = select %152#2[%146, %158#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %166 = xori %152#1, %165 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %167 = andi %166, %161 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %168 = ori %152#0, %167 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %169:3 = fork [3] %168 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %169#2, %162 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %170 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %169#1, %170 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %169#0, %163 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %171 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %171, %0#1 : <i32>, <>
  }
}

