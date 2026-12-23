module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.250000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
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
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %45 = addi %12#6, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %48 = addi %39#3, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %49 = buffer %39#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %50 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %51 = andi %49, %50 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %52:4 = fork [4] %51 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %55 = cmpi eq, %52#3, %54 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %56 = buffer %44#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %57 = select %56[%34, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %58 = select %44#1[%39#1, %52#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %61 = cmpi ne, %39#0, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %63 = andi %62, %55 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %64 = ori %44#0, %63 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %67 = addi %12#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %70 = addi %52#1, %69 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %71 = andi %52#0, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %76 = cmpi eq, %73#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %77 = buffer %66#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %78 = select %77[%57, %67] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %79 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %80 = select %66#2[%79, %73#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %83 = xori %66#1, %82 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %84 = andi %83, %76 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %85 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %86 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %87 = ori %85, %86 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %89 = addi %12#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %92 = addi %73#1, %91 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %93 = buffer %73#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %95 = andi %93, %94 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %96:4 = fork [4] %95 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %99 = cmpi eq, %96#3, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %100 = buffer %88#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %101 = select %100[%78, %89] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %102 = select %88#2[%80, %96#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %105 = xori %88#1, %104 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %106 = andi %105, %99 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %107 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %108 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %109 = ori %107, %108 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %111 = addi %12#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %114 = addi %96#1, %113 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %115 = andi %96#0, %114 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %117:4 = fork [4] %116 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %120 = cmpi eq, %117#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %121 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %122 = select %110#3[%121, %111] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %123 = select %110#2[%102, %117#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %126 = xori %110#1, %125 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %127 = andi %126, %120 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %128 = ori %110#0, %127 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %131 = buffer %12#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %132 = addi %131, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %135 = addi %117#1, %134 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %136 = andi %117#0, %135 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %138:4 = fork [4] %137 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %141 = cmpi eq, %138#3, %140 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %142 = select %130#3[%122, %132] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %143 = select %130#2[%123, %138#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %146 = xori %130#1, %145 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %147 = andi %146, %141 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %148 = ori %130#0, %147 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %150:4 = fork [4] %149 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %151 = addi %12#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %154 = addi %138#1, %153 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %155 = andi %138#0, %154 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %157:4 = fork [4] %156 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %160 = cmpi eq, %157#3, %159 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %161 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %162 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %163 = select %150#3[%161, %162] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %164 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %165 = select %150#2[%164, %157#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %168 = xori %150#1, %167 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %169 = andi %168, %160 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %170 = ori %150#0, %169 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %172:4 = fork [4] %171 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %173 = addi %12#0, %33 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %176 = addi %157#1, %175 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %177 = andi %157#0, %176 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %179:2 = fork [2] %178 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %182 = cmpi eq, %179#1, %181 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %183 = buffer %173, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %184 = select %172#3[%163, %183] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %185 = select %172#2[%165, %179#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %188 = xori %172#1, %187 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %189 = andi %188, %182 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %190 = ori %172#0, %189 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %191:3 = fork [3] %190 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %191#2, %184 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %192 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %191#1, %192 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %191#0, %185 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %193 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %193, %0#1 : <i32>, <>
  }
}

