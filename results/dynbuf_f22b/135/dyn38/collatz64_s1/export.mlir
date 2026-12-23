module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer144"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer145"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = mux %21#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %16 = mux %21#1 [%9, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19:8 = fork [8] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %42 = andi %15, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %45 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %47 = cmpi eq, %46, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %50 = shrsi %14#3, %49 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %53 = shli %14#2, %52 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %54 = addi %14#1, %53 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %57 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %59 = addi %58, %56 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %61 = select %47[%50, %60] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %64:7 = fork [7] %63 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %65 = trunci %64#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %66 = addi %19#7, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %69 = cmpi eq, %64#6, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %72:3 = fork [3] %71 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %75 = andi %65, %74 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %78 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %80 = cmpi eq, %79, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %83 = shrsi %64#5, %82 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %86 = shli %64#4, %85 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %87 = addi %64#3, %86 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %90 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %92 = addi %91, %89 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %94 = select %80[%83, %93] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %97:6 = fork [6] %96 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %98 = trunci %97#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %99 = addi %19#6, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %102 = cmpi eq, %97#5, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %103 = buffer %97#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %104 = select %72#2[%64#2, %103] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %105 = select %72#1[%66, %99] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %108 = cmpi ne, %64#1, %107 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %111 = andi %110, %102 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %114 = ori %72#0, %113 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %115:4 = fork [4] %114 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %118 = andi %98, %117 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %121 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %123 = cmpi eq, %122, %120 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %126 = shrsi %97#3, %125 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %129 = shli %97#2, %128 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %130 = addi %97#1, %129 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %133 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %135 = addi %134, %132 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %137 = select %123[%126, %136] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %140:6 = fork [6] %139 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %141 = trunci %140#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %142 = addi %19#5, %29 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %145 = cmpi eq, %140#5, %144 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %146 = select %115#3[%104, %140#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %147 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %149 = select %115#2[%148, %142] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %152 = xori %115#1, %151 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %153 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %155 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %157 = andi %156, %154 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %158 = buffer %115#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %160 = ori %159, %157 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %163:4 = fork [4] %162 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %166 = andi %141, %165 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %169 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %171 = cmpi eq, %170, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %174 = shrsi %140#3, %173 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %175 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %176 = constant %175 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %177 = shli %140#2, %176 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %178 = addi %140#1, %177 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %181 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %183 = addi %182, %180 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %185 = select %171[%174, %184] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %188:6 = fork [6] %187 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %189 = trunci %188#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %190 = addi %19#4, %31 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %193 = cmpi eq, %188#5, %192 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %194 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %196 = select %163#3[%195, %188#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %197 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %199 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %201 = select %163#2[%198, %200] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %204 = buffer %163#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %205 = xori %204, %203 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %206 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %208 = andi %205, %207 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %209 = buffer %163#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %210 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %212 = ori %209, %211 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %213:4 = fork [4] %212 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %216 = andi %189, %215 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %219 = cmpi eq, %216, %218 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %222 = shrsi %188#3, %221 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %225 = shli %188#2, %224 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %226 = addi %188#1, %225 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %229 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %231 = addi %230, %228 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %232 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %234 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %235 = select %233[%222, %234] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %238:6 = fork [6] %237 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %239 = trunci %238#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %240 = buffer %19#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %241 = addi %240, %33 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %244 = cmpi eq, %238#5, %243 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %245 = buffer %213#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %246 = select %245[%196, %238#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %247 = select %213#2[%201, %241] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %248 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %249 = constant %248 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %250 = xori %213#1, %249 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %253 = andi %252, %244 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %254 = buffer %213#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %256 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %258 = ori %255, %257 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %259:4 = fork [4] %258 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %262 = andi %239, %261 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %263 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %264 = constant %263 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %265 = cmpi eq, %262, %264 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %268 = shrsi %238#3, %267 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %271 = shli %238#2, %270 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %272 = addi %238#1, %271 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %275 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i64>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %277 = addi %276, %274 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %278 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %280 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %281 = select %279[%268, %280] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %284:6 = fork [6] %283 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %285 = trunci %284#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %286 = addi %19#2, %35 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %289 = cmpi eq, %284#5, %288 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %290 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %292 = select %259#3[%291, %284#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %293 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i32>
    %295 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %296 = select %259#2[%294, %295] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %297 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %298 = constant %297 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %299 = xori %259#1, %298 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %300 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %302 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %304 = andi %303, %301 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %305 = buffer %259#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %307 = ori %306, %304 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %310:4 = fork [4] %309 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %311 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %312 = constant %311 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %313 = andi %285, %312 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %314 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %315 = constant %314 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %316 = buffer %313, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i1>
    %318 = cmpi eq, %317, %315 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %319 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %320 = constant %319 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %321 = shrsi %284#3, %320 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %322 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %323 = constant %322 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %324 = shli %284#2, %323 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %325 = addi %284#1, %324 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %326 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %327 = constant %326 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %328 = buffer %325, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i64>
    %330 = addi %329, %327 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i64>
    %332 = select %318[%321, %331] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i64>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i64>
    %335:6 = fork [6] %334 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %336 = trunci %335#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %337 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %338 = addi %19#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %339 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %340 = constant %339 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %341 = cmpi eq, %335#5, %340 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %342 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i64>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i64>
    %344 = buffer %310#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %345 = select %344[%343, %335#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %346 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %348 = buffer %310#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %349 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %351 = select %348[%347, %350] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %352 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %353 = constant %352 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %354 = xori %310#1, %353 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %357 = andi %356, %341 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %358 = buffer %310#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %359 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %361 = ori %358, %360 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %362:4 = fork [4] %361 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %363 = andi %336, %337 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %364 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %365 = cmpi eq, %363, %364 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %366 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %367 = constant %366 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %368 = shrsi %335#3, %367 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %369 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %370 = constant %369 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %371 = shli %335#2, %370 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %372 = addi %335#1, %371 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %373 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %374 = constant %373 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %375 = buffer %372, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i64>
    %376 = buffer %375, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i64>
    %377 = addi %376, %374 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %378 = buffer %365, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i1>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i1>
    %380 = buffer %368, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i64>
    %381 = buffer %380, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i64>
    %382 = buffer %377, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i64>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i64>
    %384 = select %379[%381, %383] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %385:2 = fork [2] %384 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %386 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %387 = addi %386, %39 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %388 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %389 = constant %388 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %390 = cmpi eq, %385#1, %389 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %391 = select %362#3[%345, %385#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %392 = select %362#2[%351, %387] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %393 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %394 = constant %393 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %395 = xori %362#1, %394 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %396 = buffer %390, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i1>
    %397 = buffer %396, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i1>
    %398 = buffer %395, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i1>
    %399 = buffer %398, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i1>
    %400 = andi %399, %397 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %401 = buffer %362#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %402 = buffer %400, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i1>
    %403 = ori %401, %402 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %404:3 = fork [3] %403 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %405 = buffer %392, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i32>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i32>
    %407 = buffer %404#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i1>
    %408 = buffer %407, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %408, %406 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %409 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %410 = buffer %409, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %411 = buffer %404#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i1>
    %412 = buffer %411, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %412, %410 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %413 = buffer %391, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i64>
    %414 = buffer %413, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i64>
    %415 = buffer %404#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i1>
    %416 = buffer %415, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %416, %414 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %417 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer146"} : <i32>
    %418 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer147"} : <i1>
    %419 = mux %418 [%417, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %419, %0#1 : <i32>, <>
  }
}

