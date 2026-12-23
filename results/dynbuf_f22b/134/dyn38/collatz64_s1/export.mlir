module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer147"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer148"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer145"} : <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer146"} : <i64>
    %13 = mux %26#0 [%falseResult_3, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %16:4 = fork [4] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %18 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i32>
    %20 = mux %26#1 [%9, %19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %23:8 = fork [8] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %24 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <>
    %result, %index = control_merge [%falseResult_1, %25]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %47 = andi %17, %46 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %50 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %52 = cmpi eq, %51, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %55 = shrsi %16#3, %54 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %58 = shli %16#2, %57 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %59 = addi %16#1, %58 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %62 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %64 = addi %63, %61 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %66 = select %52[%55, %65] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %69:7 = fork [7] %68 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %70 = trunci %69#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %71 = addi %23#7, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %74 = cmpi eq, %69#6, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %77:3 = fork [3] %76 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %80 = andi %70, %79 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %83 = cmpi eq, %80, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %86 = shrsi %69#5, %85 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %89 = shli %69#4, %88 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %90 = addi %69#3, %89 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %95 = addi %94, %92 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %96 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %99 = select %97[%86, %98] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %102:6 = fork [6] %101 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %103 = trunci %102#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %104 = addi %23#6, %32 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %107 = cmpi eq, %102#5, %106 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %108 = select %77#2[%69#2, %102#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %109 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %111 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %113 = select %77#1[%110, %112] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %116 = cmpi ne, %69#1, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %117 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %119 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %121 = andi %120, %118 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %122 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %123 = ori %122, %121 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %126:4 = fork [4] %125 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %129 = andi %103, %128 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %132 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %134 = cmpi eq, %133, %131 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %137 = shrsi %102#3, %136 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %140 = shli %102#2, %139 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %141 = addi %102#1, %140 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %144 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %146 = addi %145, %143 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %148 = select %134[%137, %147] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %151:6 = fork [6] %150 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %152 = trunci %151#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %153 = addi %23#5, %34 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %156 = cmpi eq, %151#5, %155 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %157 = select %126#3[%108, %151#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %158 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %159 = select %126#2[%113, %158] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %162 = xori %126#1, %161 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %163 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %165 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %167 = andi %166, %164 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %168 = buffer %126#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %169 = ori %168, %167 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %172:4 = fork [4] %171 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %175 = andi %152, %174 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %178 = cmpi eq, %175, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %181 = shrsi %151#3, %180 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %184 = shli %151#2, %183 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %185 = addi %151#1, %184 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %188 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %190 = addi %189, %187 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %191 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %193 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %194 = select %192[%181, %193] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i64>
    %197:6 = fork [6] %196 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %198 = trunci %197#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %199 = addi %23#4, %36 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %202 = cmpi eq, %197#5, %201 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %203 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %205 = select %172#3[%204, %197#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %206 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %208 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %210 = select %172#2[%207, %209] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %213 = xori %172#1, %212 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %214 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %216 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %218 = andi %217, %215 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %219 = buffer %172#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %220 = ori %219, %218 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %223:4 = fork [4] %222 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %226 = andi %198, %225 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %229 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %231 = cmpi eq, %230, %228 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %234 = shrsi %197#3, %233 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %237 = shli %197#2, %236 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %238 = addi %197#1, %237 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %241 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %243 = addi %242, %240 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %245 = select %231[%234, %244] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %248:6 = fork [6] %247 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %249 = trunci %248#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %250 = addi %23#3, %38 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %253 = cmpi eq, %248#5, %252 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %254 = select %223#3[%205, %248#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %255 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %256 = select %223#2[%210, %255] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %259 = buffer %223#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %260 = xori %259, %258 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %261 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %263 = andi %260, %262 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %264 = buffer %223#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %265 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %267 = ori %264, %266 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %270:4 = fork [4] %269 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %273 = andi %249, %272 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %274 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %275 = constant %274 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %276 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i1>
    %278 = cmpi eq, %277, %275 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %279 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %280 = constant %279 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %281 = shrsi %248#3, %280 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %282 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %283 = constant %282 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %284 = shli %248#2, %283 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %285 = addi %248#1, %284 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %288 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %290 = addi %289, %287 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %292 = select %278[%281, %291] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i64>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %295:6 = fork [6] %294 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %296 = trunci %295#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %297 = addi %23#2, %40 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %298 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %299 = constant %298 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %300 = cmpi eq, %295#5, %299 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %301 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %303 = select %270#3[%302, %295#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %304 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %306 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i32>
    %307 = buffer %306, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %308 = select %270#2[%305, %307] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %309 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %310 = constant %309 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %311 = buffer %270#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %312 = xori %311, %310 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %313 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %315 = andi %312, %314 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %316 = buffer %270#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %317 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %319 = ori %316, %318 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i1>
    %322:4 = fork [4] %321 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %323 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %324 = constant %323 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %325 = andi %296, %324 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %326 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %327 = constant %326 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %328 = cmpi eq, %325, %327 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %329 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %330 = constant %329 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %331 = shrsi %295#3, %330 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %332 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %333 = constant %332 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %334 = shli %295#2, %333 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %335 = addi %295#1, %334 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %336 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %337 = constant %336 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %338 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i64>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i64>
    %340 = addi %339, %337 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %341 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i1>
    %343 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %344 = select %342[%331, %343] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i64>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i64>
    %347:6 = fork [6] %346 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %348 = trunci %347#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %349 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %350 = addi %23#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %351 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %352 = constant %351 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %353 = cmpi eq, %347#5, %352 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %354 = buffer %347#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i64>
    %355 = select %322#3[%303, %354] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %356 = buffer %350, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %357 = select %322#2[%308, %356] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %358 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %359 = constant %358 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %360 = xori %322#1, %359 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %361 = buffer %353, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %363 = andi %360, %362 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %364 = buffer %322#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %365 = buffer %363, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i1>
    %367 = ori %364, %366 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %368 = buffer %367, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i1>
    %369 = buffer %368, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i1>
    %370:4 = fork [4] %369 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %371 = andi %348, %349 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %372 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %373 = buffer %371, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i1>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i1>
    %375 = cmpi eq, %374, %372 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %376 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %377 = constant %376 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %378 = shrsi %347#3, %377 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %379 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %380 = constant %379 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %381 = shli %347#2, %380 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %382 = addi %347#1, %381 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %383 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %384 = constant %383 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %385 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i64>
    %386 = buffer %385, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i64>
    %387 = addi %386, %384 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %388 = buffer %387, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i64>
    %389 = select %375[%378, %388] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %390 = buffer %389, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i64>
    %391 = buffer %390, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i64>
    %392:2 = fork [2] %391 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %393 = addi %23#0, %44 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %394 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %395 = constant %394 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %396 = cmpi eq, %392#1, %395 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %397 = buffer %355, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i64>
    %398 = buffer %397, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i64>
    %399 = buffer %370#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i1>
    %400 = buffer %392#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i64>
    %401 = select %399[%398, %400] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %402 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i32>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i32>
    %404 = buffer %393, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i32>
    %405 = buffer %404, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i32>
    %406 = select %370#2[%403, %405] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %407 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %408 = constant %407 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %409 = xori %370#1, %408 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %410 = buffer %396, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i1>
    %411 = buffer %410, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i1>
    %412 = andi %409, %411 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %413 = buffer %370#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i1>
    %414 = buffer %412, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i1>
    %415 = buffer %414, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i1>
    %416 = ori %413, %415 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %417:3 = fork [3] %416 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %418 = buffer %406, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer138"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %417#2, %418 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %419 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %417#1, %419 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %417#0, %401 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %420 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer149"} : <i32>
    %421 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer150"} : <i1>
    %422 = mux %421 [%420, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %422, %0#1 : <i32>, <>
  }
}

