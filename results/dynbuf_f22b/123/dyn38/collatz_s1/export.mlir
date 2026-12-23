module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer241"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer242"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer243"} : <i1>
    %11 = extui %10 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %12 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer239"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer240"} : <i32>
    %14 = mux %28#0 [%falseResult_3, %13] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17:4 = fork [4] %16 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %18 = trunci %17#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %19 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer235"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer236"} : <i32>
    %21 = mux %28#1 [%9, %20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %24:8 = fork [8] %23 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %25 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer237"} : <>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer238"} : <>
    %result, %index = control_merge [%falseResult_1, %26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %47 = andi %18, %46 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %50 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %52 = cmpi eq, %51, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %55 = shrsi %17#3, %54 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %58 = shli %17#2, %57 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %59 = buffer %17#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %60 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %62 = addi %59, %61 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %65 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %67 = addi %66, %64 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %68 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %70 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %72 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %74 = select %69[%71, %73] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %77:7 = fork [7] %76 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %78 = trunci %77#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %81 = addi %24#7, %80 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %84 = cmpi eq, %77#6, %83 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %87:3 = fork [3] %86 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %90 = andi %78, %89 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %95 = cmpi eq, %94, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %98 = shrsi %77#5, %97 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %101 = shli %77#4, %100 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %102 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %105 = addi %102, %104 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %108 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %110 = addi %109, %107 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %111 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %113 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %115 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %117 = select %112[%114, %116] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %120:6 = fork [6] %119 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %121 = trunci %120#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %122 = addi %24#6, %34 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %125 = cmpi eq, %120#5, %124 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %126 = select %87#2[%77#2, %120#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %127 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %129 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %131 = select %87#1[%128, %130] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %134 = cmpi ne, %77#1, %133 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %135 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %137 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %139 = andi %138, %136 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %140 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %141 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %143 = ori %140, %142 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %149 = andi %121, %148 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %154 = cmpi eq, %153, %151 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %157 = shrsi %120#3, %156 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %160 = shli %120#2, %159 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %161 = buffer %120#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %162 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %164 = addi %161, %163 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %167 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %169 = addi %168, %166 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %170 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %172 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %174 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %176 = select %171[%173, %175] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %179:6 = fork [6] %178 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %181 = addi %24#5, %30 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %184 = cmpi eq, %179#5, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %185 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %187 = select %146#3[%186, %179#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %188 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %190 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %192 = select %146#2[%189, %191] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %195 = xori %146#1, %194 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %196 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %198 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %200 = andi %199, %197 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %201 = buffer %146#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %202 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %204 = ori %201, %203 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %207:4 = fork [4] %206 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %210 = andi %180, %209 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %213 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %215 = cmpi eq, %214, %212 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %218 = shrsi %179#3, %217 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %221 = shli %179#2, %220 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %222 = buffer %179#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %223 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %225 = addi %222, %224 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %228 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %230 = addi %229, %227 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %231 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %233 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %235 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %237 = select %232[%234, %236] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %240:6 = fork [6] %239 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %241 = trunci %240#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %242 = addi %24#4, %36 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %245 = cmpi eq, %240#5, %244 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %246 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %248 = select %207#3[%247, %240#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %249 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %251 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %253 = select %207#2[%250, %252] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %256 = xori %207#1, %255 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %257 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %259 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %261 = andi %260, %258 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %262 = buffer %207#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %263 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %265 = ori %262, %264 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %268:4 = fork [4] %267 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %271 = andi %241, %270 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %274 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %276 = cmpi eq, %275, %273 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %277 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %278 = constant %277 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %279 = shrsi %240#3, %278 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %282 = shli %240#2, %281 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %283 = buffer %240#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %284 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %286 = addi %283, %285 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %289 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i32>
    %291 = addi %290, %288 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %292 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %294 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i32>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i32>
    %296 = buffer %291, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i32>
    %298 = select %293[%295, %297] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i32>
    %301:6 = fork [6] %300 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %302 = trunci %301#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %303 = addi %24#3, %38 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %304 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %305 = constant %304 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %306 = cmpi eq, %301#5, %305 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %307 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %309 = select %268#3[%308, %301#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %310 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %312 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i32>
    %314 = select %268#2[%311, %313] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %315 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %316 = constant %315 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %317 = xori %268#1, %316 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %318 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i1>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i1>
    %320 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i1>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i1>
    %322 = andi %321, %319 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %323 = buffer %268#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %324 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i1>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i1>
    %326 = ori %323, %325 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <i1>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer145"} : <i1>
    %329:4 = fork [4] %328 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %330 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %331 = constant %330 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %332 = andi %302, %331 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %333 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %334 = constant %333 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %335 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer147"} : <i1>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer148"} : <i1>
    %337 = cmpi eq, %336, %334 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %338 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %339 = constant %338 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %340 = shrsi %301#3, %339 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %341 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %342 = constant %341 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %343 = shli %301#2, %342 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %344 = buffer %301#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %345 = buffer %343, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer153"} : <i32>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer154"} : <i32>
    %347 = addi %344, %346 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %348 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %349 = constant %348 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %350 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer155"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer156"} : <i32>
    %352 = addi %351, %349 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %353 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer149"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer150"} : <i1>
    %355 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer151"} : <i32>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer152"} : <i32>
    %357 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer157"} : <i32>
    %358 = buffer %357, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer158"} : <i32>
    %359 = select %354[%356, %358] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer159"} : <i32>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer160"} : <i32>
    %362:6 = fork [6] %361 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %363 = trunci %362#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %364 = addi %24#2, %40 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %365 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %366 = constant %365 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %367 = cmpi eq, %362#5, %366 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %368 = buffer %309, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i32>
    %369 = buffer %368, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i32>
    %370 = select %329#3[%369, %362#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %371 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i32>
    %372 = buffer %371, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i32>
    %373 = buffer %364, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer162"} : <i32>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer163"} : <i32>
    %375 = select %329#2[%372, %374] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %376 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %377 = constant %376 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %378 = xori %329#1, %377 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %379 = buffer %367, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer164"} : <i1>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer165"} : <i1>
    %381 = buffer %378, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer170"} : <i1>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer171"} : <i1>
    %383 = andi %382, %380 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %384 = buffer %329#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer146"} : <i1>
    %385 = buffer %383, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer172"} : <i1>
    %386 = buffer %385, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer173"} : <i1>
    %387 = ori %384, %386 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %388 = buffer %387, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer174"} : <i1>
    %389 = buffer %388, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer175"} : <i1>
    %390:4 = fork [4] %389 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %391 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %392 = constant %391 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %393 = andi %363, %392 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %394 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %395 = constant %394 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %396 = buffer %393, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer177"} : <i1>
    %397 = buffer %396, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer178"} : <i1>
    %398 = cmpi eq, %397, %395 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %399 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %400 = constant %399 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %401 = shrsi %362#3, %400 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %402 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %403 = constant %402 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %404 = shli %362#2, %403 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %405 = buffer %362#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer161"} : <i32>
    %406 = buffer %404, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer183"} : <i32>
    %407 = buffer %406, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer184"} : <i32>
    %408 = addi %405, %407 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %409 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %410 = constant %409 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %411 = buffer %408, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer185"} : <i32>
    %412 = buffer %411, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer186"} : <i32>
    %413 = addi %412, %410 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %414 = buffer %398, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer179"} : <i1>
    %415 = buffer %414, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer180"} : <i1>
    %416 = buffer %401, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer181"} : <i32>
    %417 = buffer %416, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer182"} : <i32>
    %418 = buffer %413, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer187"} : <i32>
    %419 = buffer %418, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer188"} : <i32>
    %420 = select %415[%417, %419] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %421 = buffer %420, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer189"} : <i32>
    %422 = buffer %421, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer190"} : <i32>
    %423:6 = fork [6] %422 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %424 = trunci %423#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %425 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %426 = addi %24#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %427 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %428 = constant %427 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %429 = cmpi eq, %423#5, %428 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %430 = buffer %370, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer166"} : <i32>
    %431 = buffer %430, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer167"} : <i32>
    %432 = select %390#3[%431, %423#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %433 = buffer %375, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer168"} : <i32>
    %434 = buffer %433, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer169"} : <i32>
    %435 = buffer %426, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer192"} : <i32>
    %436 = buffer %435, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer193"} : <i32>
    %437 = select %390#2[%434, %436] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %438 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %439 = constant %438 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %440 = xori %390#1, %439 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %441 = buffer %429, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer194"} : <i1>
    %442 = buffer %441, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer195"} : <i1>
    %443 = buffer %440, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer200"} : <i1>
    %444 = buffer %443, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer201"} : <i1>
    %445 = andi %444, %442 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %446 = buffer %390#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer176"} : <i1>
    %447 = buffer %445, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer202"} : <i1>
    %448 = buffer %447, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer203"} : <i1>
    %449 = ori %446, %448 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %450 = buffer %449, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer204"} : <i1>
    %451 = buffer %450, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer205"} : <i1>
    %452:4 = fork [4] %451 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %453 = andi %424, %425 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %454 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %455 = buffer %453, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer207"} : <i1>
    %456 = buffer %455, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer208"} : <i1>
    %457 = cmpi eq, %456, %454 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %458 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %459 = constant %458 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %460 = shrsi %423#3, %459 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %461 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %462 = constant %461 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %463 = shli %423#2, %462 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %464 = buffer %423#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer191"} : <i32>
    %465 = buffer %463, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer213"} : <i32>
    %466 = buffer %465, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer214"} : <i32>
    %467 = addi %464, %466 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %468 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %469 = constant %468 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %470 = buffer %467, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer215"} : <i32>
    %471 = buffer %470, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer216"} : <i32>
    %472 = addi %471, %469 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %473 = buffer %457, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer209"} : <i1>
    %474 = buffer %473, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer210"} : <i1>
    %475 = buffer %460, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer211"} : <i32>
    %476 = buffer %475, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer212"} : <i32>
    %477 = buffer %472, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer217"} : <i32>
    %478 = buffer %477, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer218"} : <i32>
    %479 = select %474[%476, %478] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %480 = buffer %479, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer219"} : <i32>
    %481 = buffer %480, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer220"} : <i32>
    %482:2 = fork [2] %481 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %483 = addi %24#0, %44 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %484 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %485 = constant %484 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %486 = cmpi eq, %482#1, %485 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %487 = buffer %432, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer196"} : <i32>
    %488 = buffer %487, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer197"} : <i32>
    %489 = select %452#3[%488, %482#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %490 = buffer %437, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer198"} : <i32>
    %491 = buffer %490, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer199"} : <i32>
    %492 = buffer %483, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer221"} : <i32>
    %493 = buffer %492, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer222"} : <i32>
    %494 = select %452#2[%491, %493] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %495 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %496 = constant %495 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %497 = xori %452#1, %496 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %498 = buffer %486, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer223"} : <i1>
    %499 = buffer %498, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer224"} : <i1>
    %500 = buffer %497, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer229"} : <i1>
    %501 = buffer %500, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer230"} : <i1>
    %502 = andi %501, %499 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %503 = buffer %452#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer206"} : <i1>
    %504 = buffer %502, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer231"} : <i1>
    %505 = buffer %504, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer232"} : <i1>
    %506 = ori %503, %505 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %507 = buffer %506, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer233"} : <i1>
    %508 = buffer %507, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer234"} : <i1>
    %509:3 = fork [3] %508 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %510 = buffer %494, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer227"} : <i32>
    %511 = buffer %510, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer228"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %509#2, %511 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %512 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %509#1, %512 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %513 = buffer %489, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer225"} : <i32>
    %514 = buffer %513, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer226"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %509#0, %514 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %515 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer244"} : <i32>
    %516 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer246"} : <i1>
    %517 = buffer %516, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer247"} : <i1>
    %518 = mux %517 [%515, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %519 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer245"} : <>
    %result_10, %index_11 = control_merge [%519, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %518, %0#1 : <i32>, <>
  }
}

