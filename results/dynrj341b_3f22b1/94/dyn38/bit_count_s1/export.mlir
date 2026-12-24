module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer116"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer117"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %13 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %15 = mux %12 [%9, %14] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %19 = buffer %23#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %20 = mux %19 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %40 = addi %18#7, %25 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %43 = addi %22#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %44 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %46 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %48 = andi %45, %47 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %49:5 = fork [5] %48 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %52 = buffer %49#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %53 = cmpi eq, %52, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %57 = addi %18#6, %27 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %60 = addi %49#3, %59 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %61 = buffer %49#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %62 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %64 = andi %61, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %68 = buffer %65#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %69 = cmpi eq, %68, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %70 = buffer %56#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %71 = select %70[%40, %57] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %72 = buffer %65#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %73 = select %56#1[%49#1, %72] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %76 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %78 = cmpi ne, %77, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %79 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %80 = andi %78, %79 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %81 = ori %56#0, %80 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %82:4 = fork [4] %81 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %83 = addi %18#5, %29 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %86 = addi %65#1, %85 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %87 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %90 = andi %87, %89 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %95 = cmpi eq, %92#3, %94 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %96 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %98 = buffer %82#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %100 = select %99[%97, %83] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %101 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %103 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %105 = buffer %92#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %106 = select %104[%102, %105] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %109 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %111 = xori %110, %108 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %113 = andi %112, %95 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %114 = buffer %82#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %116 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %118 = ori %115, %117 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %119:4 = fork [4] %118 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %120 = addi %18#4, %31 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %123 = addi %92#1, %122 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %124 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %125 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %126 = andi %124, %125 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %127:4 = fork [4] %126 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %130 = cmpi eq, %127#3, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %131 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %132 = buffer %119#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %133 = select %132[%131, %120] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %134 = select %119#2[%106, %127#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %137 = xori %119#1, %136 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %138 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %140 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %142 = andi %141, %139 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %143 = buffer %119#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %144 = ori %143, %142 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %145:4 = fork [4] %144 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %146 = addi %18#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %149 = addi %127#1, %148 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %150 = buffer %127#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i64>
    %154 = andi %151, %153 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %158 = cmpi eq, %155#3, %157 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %159 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %161 = buffer %145#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %162 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %163 = select %162[%160, %146] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %164 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %165 = select %145#2[%164, %155#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %168 = xori %145#1, %167 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %169 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %171 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %173 = andi %172, %170 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %174 = buffer %145#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %176 = ori %175, %173 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %179:4 = fork [4] %178 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %180 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %181 = addi %180, %35 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %184 = addi %155#1, %183 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %185 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %186 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %187 = buffer %186, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %188 = andi %185, %187 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %189 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %191:4 = fork [4] %190 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %194 = buffer %191#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i64>
    %195 = cmpi eq, %194, %193 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %196 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %198 = select %179#3[%197, %181] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %199 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %201 = buffer %191#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i64>
    %202 = select %179#2[%200, %201] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %205 = xori %179#1, %204 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %207 = andi %206, %195 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %208 = ori %179#0, %207 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %210:4 = fork [4] %209 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %211 = addi %18#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %214 = addi %191#1, %213 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %215 = buffer %191#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i64>
    %216 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i64>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %218 = andi %215, %217 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i64>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i64>
    %221:4 = fork [4] %220 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %224 = cmpi eq, %221#3, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %225 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %227 = buffer %210#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %228 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %230 = select %227[%226, %229] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %231 = buffer %210#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %232 = select %231[%202, %221#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %235 = buffer %210#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %236 = xori %235, %234 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %237 = andi %236, %224 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %238 = buffer %210#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %239 = ori %238, %237 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %240:4 = fork [4] %239 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %241 = buffer %18#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %242 = addi %241, %39 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %245 = addi %221#1, %244 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %246 = andi %221#0, %245 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i64>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i64>
    %249:2 = fork [2] %248 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %252 = cmpi eq, %249#1, %251 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %253 = buffer %240#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %255 = select %254[%230, %242] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %256 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i64>
    %257 = buffer %240#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %259 = buffer %249#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %260 = select %258[%256, %259] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %261 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %262 = constant %261 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %263 = buffer %240#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %265 = xori %264, %262 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %266 = andi %265, %252 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %267 = buffer %240#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %269 = ori %268, %266 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %272:3 = fork [3] %271 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %272#2, %255 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %273 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %272#1, %274 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %275 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i64>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %272#0, %276 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %277 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer118"} : <i1>
    %278 = mux %277 [%10, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %278, %0#1 : <i32>, <>
  }
}

