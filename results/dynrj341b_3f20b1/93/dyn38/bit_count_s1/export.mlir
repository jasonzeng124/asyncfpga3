module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %16#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %16#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %33 = addi %12#7, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %36 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %37 = addi %36, %35 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %38 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %39 = andi %38, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %41:5 = fork [5] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %44 = cmpi eq, %41#4, %43 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %45 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %47 = addi %12#6, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %50 = addi %41#3, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %51 = andi %41#2, %50 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %56 = cmpi eq, %53#3, %55 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %57 = select %46#2[%33, %47] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %58 = select %46#1[%41#1, %53#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %61 = cmpi ne, %41#0, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %62 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %63 = andi %62, %56 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %64 = ori %46#0, %63 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %67 = addi %12#5, %22 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %70 = addi %53#1, %69 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %71 = andi %53#0, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %76 = cmpi eq, %73#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %77 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %78 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %79 = select %66#3[%77, %78] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %80 = select %66#2[%58, %73#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %83 = xori %66#1, %82 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %84 = andi %83, %76 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %85 = ori %66#0, %84 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %88 = addi %12#4, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %91 = addi %73#1, %90 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %92 = andi %73#0, %91 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %97 = cmpi eq, %94#3, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %98 = buffer %88, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %99 = select %87#3[%79, %98] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %100 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %101 = select %87#2[%100, %94#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %104 = xori %87#1, %103 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %105 = andi %104, %97 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %106 = ori %87#0, %105 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %109 = addi %12#3, %26 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %112 = addi %94#1, %111 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %113 = andi %94#0, %112 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %115:4 = fork [4] %114 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %118 = cmpi eq, %115#3, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %119 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %120 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %121 = select %108#3[%119, %120] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %122 = select %108#2[%101, %115#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %125 = xori %108#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %126 = andi %125, %118 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %127 = ori %108#0, %126 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %129:4 = fork [4] %128 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %130 = addi %12#2, %28 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %133 = addi %115#1, %132 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %134 = andi %115#0, %133 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %136:4 = fork [4] %135 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %137 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %138 = constant %137 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %139 = cmpi eq, %136#3, %138 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %140 = buffer %130, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %141 = select %129#3[%121, %140] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %142 = select %129#2[%122, %136#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %145 = xori %129#1, %144 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %146 = andi %145, %139 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %147 = ori %129#0, %146 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %149:4 = fork [4] %148 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %150 = addi %12#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %153 = addi %136#1, %152 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %154 = andi %136#0, %153 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %156:4 = fork [4] %155 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %159 = cmpi eq, %156#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %160 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %161 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %162 = select %149#3[%160, %161] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %163 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %164 = select %149#2[%163, %156#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %167 = xori %149#1, %166 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %168 = andi %167, %159 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %169 = ori %149#0, %168 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %171:4 = fork [4] %170 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %172 = addi %12#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %175 = addi %156#1, %174 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %176 = andi %156#0, %175 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %178:2 = fork [2] %177 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %181 = cmpi eq, %178#1, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %182 = buffer %172, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %183 = select %171#3[%162, %182] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %184 = select %171#2[%164, %178#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %187 = xori %171#1, %186 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %188 = andi %187, %181 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %189 = buffer %171#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %190 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %191 = ori %189, %190 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %192:3 = fork [3] %191 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %193 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %192#2, %193 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %194 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %192#1, %194 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %195 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %192#0, %195 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %196 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %196, %0#1 : <i32>, <>
  }
}

