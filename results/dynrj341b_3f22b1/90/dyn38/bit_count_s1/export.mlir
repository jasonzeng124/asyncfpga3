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
    %9 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %10 = mux %19#0 [%7, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13:8 = fork [8] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %15 = mux %19#1 [%falseResult_3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <>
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
    %36 = addi %13#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %39 = addi %17#1, %38 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %40 = andi %17#0, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %41:5 = fork [5] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %44 = buffer %41#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %45 = cmpi eq, %44, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %47 = addi %13#6, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %50 = addi %41#3, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %51 = buffer %41#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %53 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %55 = andi %52, %54 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %56:4 = fork [4] %55 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %59 = cmpi eq, %56#3, %58 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %60 = buffer %46#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %61 = select %60[%36, %47] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %62 = select %46#1[%41#1, %56#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %65 = cmpi ne, %41#0, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %67 = andi %66, %59 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %68 = ori %46#0, %67 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %70 = addi %13#5, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %73 = addi %56#1, %72 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %74 = andi %56#0, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %75:4 = fork [4] %74 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %78 = cmpi eq, %75#3, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %79 = buffer %69#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %80 = select %79[%61, %70] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %81 = select %69#2[%62, %75#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %84 = xori %69#1, %83 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %85 = andi %84, %78 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %86 = ori %69#0, %85 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %87 = buffer %86, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %89:4 = fork [4] %88 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %90 = addi %13#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %93 = addi %75#1, %92 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %94 = andi %75#0, %93 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %95 = buffer %94, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %100 = cmpi eq, %97#3, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %101 = buffer %89#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %102 = select %101[%80, %90] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %103 = select %89#2[%81, %97#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %106 = xori %89#1, %105 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %107 = andi %106, %100 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %108 = ori %89#0, %107 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %111 = addi %13#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %114 = addi %97#1, %113 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %115 = andi %97#0, %114 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %117:4 = fork [4] %116 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %120 = cmpi eq, %117#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %121 = select %110#3[%102, %111] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %122 = select %110#2[%103, %117#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %125 = xori %110#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %126 = andi %125, %120 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %127 = ori %110#0, %126 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %129 = addi %13#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %132 = addi %117#1, %131 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %133 = andi %117#0, %132 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %137 = cmpi eq, %134#3, %136 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %138 = select %128#3[%121, %129] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %139 = select %128#2[%122, %134#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %142 = xori %128#1, %141 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %143 = andi %142, %137 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %144 = ori %128#0, %143 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %148 = buffer %13#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %149 = addi %148, %33 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %152 = addi %134#1, %151 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %153 = andi %134#0, %152 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %154 = buffer %153, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %156:4 = fork [4] %155 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %159 = cmpi eq, %156#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %160 = select %147#3[%138, %149] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %161 = select %147#2[%139, %156#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %164 = xori %147#1, %163 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %165 = andi %164, %159 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %166 = ori %147#0, %165 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %167:4 = fork [4] %166 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %168 = addi %13#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %171 = addi %156#1, %170 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %172 = andi %156#0, %171 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %173:2 = fork [2] %172 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %176 = cmpi eq, %173#1, %175 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %177 = buffer %168, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %178 = select %167#3[%160, %177] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %179 = select %167#2[%161, %173#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %182 = xori %167#1, %181 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %183 = andi %182, %176 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %184 = ori %167#0, %183 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %185#2, %178 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %186 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %185#1, %187 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %185#0, %179 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %188 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %188, %0#1 : <i32>, <>
  }
}

