module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %11 = mux %20#0 [%falseResult_3, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %15 = mux %20#1 [%7, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %19 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <>
    %result, %index = control_merge [%falseResult_1, %19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %39 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i1>
    %40 = andi %39, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %44 = cmpi eq, %43, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %47 = shrsi %12#3, %46 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %50 = shli %12#2, %49 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %51 = addi %12#1, %50 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %54 = addi %51, %53 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %55 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %56 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %58 = select %44[%55, %57] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %59:7 = fork [7] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %63 = addi %18#7, %62 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %66 = cmpi eq, %59#6, %65 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %70 = andi %60, %69 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %73 = cmpi eq, %70, %72 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %76 = shrsi %59#5, %75 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %79 = shli %59#4, %78 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %80 = buffer %59#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %81 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %82 = addi %80, %81 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %85 = addi %82, %84 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %86 = select %73[%76, %85] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %88:6 = fork [6] %87 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %90 = addi %18#6, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %93 = buffer %88#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %94 = cmpi eq, %93, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %95 = buffer %67#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %97 = buffer %88#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %98 = select %96[%59#2, %97] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %99 = buffer %67#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %100 = select %99[%63, %90] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %103 = buffer %59#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %105 = cmpi ne, %104, %102 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %106 = andi %105, %94 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %107 = buffer %67#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %109 = ori %108, %106 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %115 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %116 = andi %115, %114 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %119 = cmpi eq, %116, %118 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %122 = buffer %88#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %123 = shrsi %122, %121 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %126 = buffer %88#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %127 = shli %126, %125 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %128 = buffer %88#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %129 = addi %128, %127 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %132 = addi %129, %131 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %133 = select %119[%123, %132] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %136:6 = fork [6] %135 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %137 = trunci %136#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %138 = addi %18#5, %22 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %141 = cmpi eq, %136#5, %140 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %142 = select %112#3[%98, %136#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %143 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %144 = buffer %112#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %145 = select %144[%143, %138] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %148 = xori %112#1, %147 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %149 = andi %148, %141 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %150 = ori %112#0, %149 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %151 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %153 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %154 = constant %153 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %155 = andi %137, %154 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %158 = cmpi eq, %155, %157 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %161 = shrsi %136#3, %160 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %164 = shli %136#2, %163 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %165 = addi %136#1, %164 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %168 = addi %165, %167 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %169 = select %158[%161, %168] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %170:6 = fork [6] %169 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %172 = addi %18#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %175 = buffer %170#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %177 = cmpi eq, %176, %174 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %178 = buffer %152#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %179 = buffer %170#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %180 = select %178[%142, %179] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %181 = buffer %152#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %183 = select %182[%145, %172] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %184 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %185 = constant %184 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %186 = xori %152#1, %185 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %187 = andi %186, %177 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %188 = buffer %152#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %190 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %192 = ori %189, %191 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %193:4 = fork [4] %192 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %196 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %198 = andi %197, %195 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %201 = cmpi eq, %198, %200 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %204 = shrsi %170#3, %203 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %207 = shli %170#2, %206 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %208 = buffer %170#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %210 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %212 = addi %209, %211 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %215 = addi %212, %214 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %216 = select %201[%204, %215] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %219:6 = fork [6] %218 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %221 = addi %18#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %224 = cmpi eq, %219#5, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %225 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %227 = select %193#3[%226, %219#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %228 = select %193#2[%183, %221] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %231 = xori %193#1, %230 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %232 = andi %231, %224 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %233 = ori %193#0, %232 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %234:4 = fork [4] %233 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %237 = andi %220, %236 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %240 = cmpi eq, %237, %239 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %243 = shrsi %219#3, %242 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %246 = shli %219#2, %245 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %247 = buffer %219#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %248 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %249 = addi %247, %248 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %252 = addi %249, %251 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %253 = select %240[%243, %252] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %254:6 = fork [6] %253 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %255 = trunci %254#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %256 = addi %18#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %259 = cmpi eq, %254#5, %258 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %260 = buffer %234#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %261 = buffer %254#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %262 = select %260[%227, %261] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %263 = select %234#2[%228, %256] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %266 = xori %234#1, %265 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %267 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %268 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %269 = andi %268, %267 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %270 = buffer %234#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %271 = buffer %270, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %272 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %273 = ori %271, %272 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %274:4 = fork [4] %273 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %277 = andi %255, %276 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %280 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %281 = cmpi eq, %280, %279 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %282 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %283 = constant %282 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %284 = buffer %254#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %286 = shrsi %285, %283 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %289 = shli %254#2, %288 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %290 = buffer %254#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %292 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %293 = addi %291, %292 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %294 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %295 = constant %294 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %296 = addi %293, %295 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %297 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %298 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %299 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %300 = select %297[%298, %299] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %301:6 = fork [6] %300 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %302 = trunci %301#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %303 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %304 = addi %18#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %305 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %306 = constant %305 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %307 = cmpi eq, %301#5, %306 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %308 = select %274#3[%262, %301#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %309 = buffer %304, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %310 = select %274#2[%263, %309] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %311 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %312 = constant %311 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %313 = xori %274#1, %312 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %314 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %315 = buffer %313, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i1>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %317 = andi %316, %314 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %318 = buffer %274#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %319 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %320 = ori %318, %319 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %321:4 = fork [4] %320 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %322 = andi %302, %303 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %323 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %324 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %325 = cmpi eq, %324, %323 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %326 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %327 = constant %326 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %328 = shrsi %301#3, %327 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %329 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %330 = constant %329 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %331 = shli %301#2, %330 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %332 = addi %301#1, %331 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %333 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %334 = constant %333 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %335 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %336 = addi %335, %334 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %337 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %338 = select %325[%337, %336] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %339:2 = fork [2] %338 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %340 = addi %18#0, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %341 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %342 = constant %341 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %343 = buffer %339#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %344 = cmpi eq, %343, %342 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %345 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %346 = buffer %339#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %347 = select %321#3[%345, %346] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %348 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %350 = buffer %340, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %351 = select %321#2[%349, %350] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %352 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %353 = constant %352 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %354 = xori %321#1, %353 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %355 = andi %354, %344 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %356 = ori %321#0, %355 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %357:3 = fork [3] %356 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %357#2, %351 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %358 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %359 = buffer %357#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %359, %358 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %357#0, %347 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %360 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %360, %0#1 : <i32>, <>
  }
}

