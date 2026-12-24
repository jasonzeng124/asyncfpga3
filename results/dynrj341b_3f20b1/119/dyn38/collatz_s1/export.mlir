module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.035714285999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %10 = mux %19#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = mux %19#1 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %38 = andi %14, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %41 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %42 = cmpi eq, %41, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %45 = shrsi %13#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %48 = shli %13#2, %47 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %49 = addi %13#1, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %53 = addi %52, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %54 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %55 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %56 = select %54[%45, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %58:7 = fork [7] %57 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %59 = trunci %58#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %62 = addi %18#7, %61 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %65 = cmpi eq, %58#6, %64 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %70 = andi %59, %69 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %73 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %74 = cmpi eq, %73, %72 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %77 = shrsi %58#5, %76 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %80 = shli %58#4, %79 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %81 = addi %58#3, %80 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %85 = addi %84, %83 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %86 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %87 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %88 = select %86[%77, %87] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %90:6 = fork [6] %89 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %91 = trunci %90#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %92 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %95 = cmpi eq, %90#5, %94 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %96 = select %67#2[%58#2, %90#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %97 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %98 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %99 = select %67#1[%97, %98] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %102 = cmpi ne, %58#1, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %103 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %105 = andi %104, %103 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %106 = buffer %67#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %107 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %108 = ori %106, %107 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %113 = andi %91, %112 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %116 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %117 = cmpi eq, %116, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %120 = shrsi %90#3, %119 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %123 = shli %90#2, %122 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %124 = addi %90#1, %123 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %127 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %128 = addi %127, %126 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %129 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %130 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %131 = select %129[%120, %130] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %133:6 = fork [6] %132 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %134 = trunci %133#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %135 = addi %18#5, %21 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %138 = cmpi eq, %133#5, %137 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %139 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %140 = select %110#3[%139, %133#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %141 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %142 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %143 = select %110#2[%141, %142] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %146 = xori %110#1, %145 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %147 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %148 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %149 = andi %148, %147 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %150 = buffer %110#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %152 = ori %150, %151 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %154:4 = fork [4] %153 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %157 = andi %134, %156 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %160 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %161 = cmpi eq, %160, %159 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %164 = shrsi %133#3, %163 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %167 = shli %133#2, %166 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %168 = addi %133#1, %167 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %171 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %172 = addi %171, %170 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %173 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %175 = select %173[%164, %174] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %177:6 = fork [6] %176 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %178 = trunci %177#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %179 = addi %18#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %182 = cmpi eq, %177#5, %181 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %183 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %184 = select %154#3[%183, %177#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %185 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %186 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %187 = select %154#2[%185, %186] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %190 = xori %154#1, %189 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %191 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %192 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %193 = andi %192, %191 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %194 = buffer %154#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %196 = ori %194, %195 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %198:4 = fork [4] %197 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %201 = andi %178, %200 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %204 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %205 = cmpi eq, %204, %203 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %208 = shrsi %177#3, %207 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %211 = shli %177#2, %210 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %212 = addi %177#1, %211 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %216 = addi %215, %214 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %217 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %218 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %219 = select %217[%208, %218] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %221:6 = fork [6] %220 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %222 = trunci %221#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %223 = addi %18#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %226 = cmpi eq, %221#5, %225 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %227 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %228 = select %198#3[%227, %221#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %229 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %230 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %231 = select %198#2[%229, %230] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %234 = xori %198#1, %233 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %235 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %236 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %237 = andi %236, %235 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %238 = buffer %198#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %239 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %240 = ori %238, %239 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %242:4 = fork [4] %241 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %245 = andi %222, %244 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %248 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %249 = cmpi eq, %248, %247 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %252 = shrsi %221#3, %251 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %255 = shli %221#2, %254 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %256 = addi %221#1, %255 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %259 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %260 = addi %259, %258 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %261 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %262 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %263 = select %261[%252, %262] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %265:6 = fork [6] %264 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %266 = trunci %265#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %267 = addi %18#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %270 = cmpi eq, %265#5, %269 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %271 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %272 = select %242#3[%271, %265#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %273 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %274 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %275 = select %242#2[%273, %274] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %278 = xori %242#1, %277 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %279 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %280 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %281 = andi %280, %279 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %282 = buffer %242#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %283 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %284 = ori %282, %283 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %286:4 = fork [4] %285 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %289 = andi %266, %288 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %290 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %291 = constant %290 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %292 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %293 = cmpi eq, %292, %291 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %294 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %295 = constant %294 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %296 = shrsi %265#3, %295 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %297 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %298 = constant %297 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %299 = shli %265#2, %298 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %300 = addi %265#1, %299 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %301 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %302 = constant %301 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %303 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %304 = addi %303, %302 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %305 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %306 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %307 = select %305[%296, %306] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %309:6 = fork [6] %308 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %310 = trunci %309#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %311 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %312 = addi %18#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %313 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %314 = constant %313 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %315 = cmpi eq, %309#5, %314 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %316 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %317 = select %286#3[%316, %309#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %318 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %319 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %320 = select %286#2[%318, %319] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %321 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %322 = constant %321 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %323 = xori %286#1, %322 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %324 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %325 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %326 = andi %325, %324 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %327 = buffer %286#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %328 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %329 = ori %327, %328 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %331:4 = fork [4] %330 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %332 = andi %310, %311 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %333 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %334 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i1>
    %335 = cmpi eq, %334, %333 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %336 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %337 = constant %336 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %338 = shrsi %309#3, %337 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %339 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %340 = constant %339 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %341 = shli %309#2, %340 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %342 = addi %309#1, %341 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %343 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %344 = constant %343 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %345 = buffer %342, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %346 = addi %345, %344 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %347 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i1>
    %348 = buffer %346, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %349 = select %347[%338, %348] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %351:2 = fork [2] %350 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %352 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %353 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %354 = constant %353 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %355 = cmpi eq, %351#1, %354 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %356 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %357 = select %331#3[%356, %351#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %358 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %359 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %360 = select %331#2[%358, %359] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %361 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %362 = constant %361 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %363 = xori %331#1, %362 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %364 = buffer %355, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %365 = buffer %363, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %366 = andi %365, %364 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %367 = buffer %331#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i1>
    %368 = buffer %366, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %369 = ori %367, %368 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %371:3 = fork [3] %370 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %372 = buffer %360, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %371#2, %372 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %373 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %371#1, %373 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %374 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %371#0, %374 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %375 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %375, %0#1 : <i32>, <>
  }
}

