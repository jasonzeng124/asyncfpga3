module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %14 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %15 = mux %19#1 [%13, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <>
    %result, %index = control_merge [%18, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %40 = buffer %17#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %41 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %42 = andi %40, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %43:5 = fork [5] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %46 = cmpi eq, %43#4, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %47 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %49 = addi %12#6, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %52 = addi %43#3, %51 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %53 = andi %43#2, %52 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %58 = cmpi eq, %55#3, %57 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %59 = buffer %48#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %60 = select %59[%36, %49] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %61 = select %48#1[%43#1, %55#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %64 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %65 = cmpi ne, %64, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %66 = andi %65, %58 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %67 = ori %48#0, %66 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %70 = addi %12#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %73 = addi %55#1, %72 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %74 = andi %55#0, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %76:4 = fork [4] %75 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %79 = cmpi eq, %76#3, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %80 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %81 = buffer %69#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %82 = select %81[%80, %70] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %83 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %84 = select %69#2[%83, %76#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %87 = xori %69#1, %86 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %88 = andi %87, %79 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %89 = ori %69#0, %88 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %92 = addi %12#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %95 = addi %76#1, %94 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %96 = andi %76#0, %95 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %98:4 = fork [4] %97 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %101 = cmpi eq, %98#3, %100 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %102 = buffer %91#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %103 = select %102[%82, %92] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %104 = select %91#2[%84, %98#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %107 = xori %91#1, %106 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %108 = andi %107, %101 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %109 = ori %91#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %112 = addi %12#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %115 = addi %98#1, %114 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %116 = andi %98#0, %115 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %118:4 = fork [4] %117 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %121 = cmpi eq, %118#3, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %122 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %123 = select %111#3[%122, %112] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %124 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %125 = select %111#2[%124, %118#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %126 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %127 = constant %126 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %128 = xori %111#1, %127 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %129 = andi %128, %121 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %130 = ori %111#0, %129 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %132:4 = fork [4] %131 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %133 = buffer %12#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %134 = addi %133, %31 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %137 = addi %118#1, %136 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %138 = andi %118#0, %137 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %140:4 = fork [4] %139 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %143 = cmpi eq, %140#3, %142 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %144 = select %132#3[%123, %134] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %145 = select %132#2[%125, %140#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %148 = xori %132#1, %147 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %149 = andi %148, %143 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %150 = ori %132#0, %149 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %153 = buffer %12#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %154 = addi %153, %33 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %157 = addi %140#1, %156 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %158 = andi %140#0, %157 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %160:4 = fork [4] %159 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %163 = cmpi eq, %160#3, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %164 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %165 = select %152#3[%164, %154] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %166 = select %152#2[%145, %160#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %169 = xori %152#1, %168 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %170 = andi %169, %163 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %171 = ori %152#0, %170 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %173:4 = fork [4] %172 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %174 = addi %12#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %177 = addi %160#1, %176 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %178 = andi %160#0, %177 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %180:2 = fork [2] %179 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %183 = cmpi eq, %180#1, %182 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %184 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %185 = select %173#3[%165, %184] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %186 = select %173#2[%166, %180#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %189 = xori %173#1, %188 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %190 = andi %189, %183 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %191 = ori %173#0, %190 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %192:3 = fork [3] %191 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %193 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %194 = buffer %192#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %194, %193 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %195 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %196 = buffer %192#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %196, %195 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %192#0, %186 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %197 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %197, %0#1 : <i32>, <>
  }
}

