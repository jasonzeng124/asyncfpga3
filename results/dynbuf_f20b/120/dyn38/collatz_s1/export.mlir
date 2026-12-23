module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.037037037000000002 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %53 = addi %52, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %55 = select %42[%45, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %57:7 = fork [7] %56 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %61 = addi %18#7, %60 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %64 = cmpi eq, %57#6, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %69 = andi %58, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %72 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %73 = cmpi eq, %72, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %76 = shrsi %57#5, %75 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %79 = shli %57#4, %78 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %80 = addi %57#3, %79 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %83 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %84 = addi %83, %82 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %86 = select %73[%76, %85] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %88:6 = fork [6] %87 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %90 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %93 = cmpi eq, %88#5, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %94 = select %66#2[%57#2, %88#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %95 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %96 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %97 = select %66#1[%95, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %100 = cmpi ne, %57#1, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %101 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %103 = andi %102, %101 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %104 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %105 = ori %104, %103 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %110 = andi %89, %109 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %113 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %114 = cmpi eq, %113, %112 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %117 = shrsi %88#3, %116 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %120 = shli %88#2, %119 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %121 = addi %88#1, %120 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %125 = addi %124, %123 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %127 = select %114[%117, %126] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %129:6 = fork [6] %128 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %130 = trunci %129#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %131 = addi %18#5, %21 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %134 = cmpi eq, %129#5, %133 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %135 = select %107#3[%94, %129#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %136 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %137 = select %107#2[%97, %136] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %140 = xori %107#1, %139 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %141 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %142 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %143 = andi %142, %141 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %144 = buffer %107#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %145 = ori %144, %143 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %150 = andi %130, %149 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %154 = cmpi eq, %153, %152 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %157 = shrsi %129#3, %156 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %160 = shli %129#2, %159 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %161 = addi %129#1, %160 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %164 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %165 = addi %164, %163 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %167 = select %154[%157, %166] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %169:6 = fork [6] %168 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %170 = trunci %169#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %171 = addi %18#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %174 = cmpi eq, %169#5, %173 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %175 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %176 = select %147#3[%175, %169#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %177 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %178 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %179 = select %147#2[%177, %178] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %182 = xori %147#1, %181 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %183 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %184 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %185 = andi %184, %183 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %186 = buffer %147#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %187 = ori %186, %185 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %189:4 = fork [4] %188 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %192 = andi %170, %191 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %195 = cmpi eq, %192, %194 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %198 = shrsi %169#3, %197 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %201 = shli %169#2, %200 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %202 = addi %169#1, %201 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %205 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %206 = addi %205, %204 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %207 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %208 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %209 = select %207[%198, %208] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %211:6 = fork [6] %210 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %212 = trunci %211#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %213 = addi %18#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %216 = cmpi eq, %211#5, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %217 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %218 = select %189#3[%217, %211#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %219 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %220 = select %189#2[%179, %219] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %223 = xori %189#1, %222 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %224 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %225 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %226 = andi %225, %224 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %227 = buffer %189#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %228 = ori %227, %226 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %230:4 = fork [4] %229 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %233 = andi %212, %232 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %236 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %237 = cmpi eq, %236, %235 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %240 = shrsi %211#3, %239 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %243 = shli %211#2, %242 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %244 = addi %211#1, %243 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %245 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %246 = constant %245 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %247 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %248 = addi %247, %246 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %250 = select %237[%240, %249] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %252:6 = fork [6] %251 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %253 = trunci %252#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %254 = addi %18#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %257 = cmpi eq, %252#5, %256 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %258 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %259 = buffer %252#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %260 = select %230#3[%258, %259] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %261 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %262 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %263 = select %230#2[%261, %262] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %266 = xori %230#1, %265 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %267 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %268 = andi %266, %267 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %269 = buffer %230#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %270 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %271 = ori %269, %270 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %272:4 = fork [4] %271 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %275 = andi %253, %274 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %278 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %279 = cmpi eq, %278, %277 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %282 = shrsi %252#3, %281 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %285 = shli %252#2, %284 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %286 = addi %252#1, %285 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %289 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %290 = addi %289, %288 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %292 = select %279[%282, %291] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %294:6 = fork [6] %293 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %295 = trunci %294#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %296 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %297 = addi %18#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %298 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %299 = constant %298 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %300 = cmpi eq, %294#5, %299 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %301 = select %272#3[%260, %294#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %302 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %303 = select %272#2[%263, %302] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %304 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %305 = constant %304 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %306 = xori %272#1, %305 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %307 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %308 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %309 = andi %308, %307 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %310 = buffer %272#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %311 = ori %310, %309 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %313:4 = fork [4] %312 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %314 = andi %295, %296 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %315 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %316 = cmpi eq, %314, %315 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %317 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %318 = constant %317 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %319 = shrsi %294#3, %318 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %320 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %321 = constant %320 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %322 = shli %294#2, %321 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %323 = addi %294#1, %322 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %324 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %325 = constant %324 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %326 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %327 = addi %326, %325 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %328 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i1>
    %329 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %330 = select %328[%319, %329] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %332:2 = fork [2] %331 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %333 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %334 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %335 = constant %334 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %336 = cmpi eq, %332#1, %335 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %337 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %338 = buffer %332#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %339 = select %313#3[%337, %338] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %340 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %341 = buffer %333, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %342 = select %313#2[%340, %341] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %343 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %344 = constant %343 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %345 = xori %313#1, %344 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %346 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %347 = andi %345, %346 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %348 = buffer %313#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %349 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %350 = ori %348, %349 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %351:3 = fork [3] %350 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %352 = buffer %342, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %351#2, %352 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %353 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %351#1, %353 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %354 = buffer %339, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %351#0, %354 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %355 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %355, %0#1 : <i32>, <>
  }
}

