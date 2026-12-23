module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.038461538000000003 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %18#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %14 = mux %18#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %39 = andi %13, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %42 = cmpi eq, %39, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %45 = shrsi %12#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %48 = shli %12#2, %47 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %49 = addi %12#1, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %52 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %53 = addi %52, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %54 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %55 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %56 = select %54[%45, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %58:7 = fork [7] %57 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %59 = trunci %58#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %60 = addi %17#7, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %63 = cmpi eq, %58#6, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %68 = andi %59, %67 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %71 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %72 = cmpi eq, %71, %70 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %75 = shrsi %58#5, %74 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %78 = shli %58#4, %77 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %79 = addi %58#3, %78 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %82 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %83 = addi %82, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %85 = select %72[%75, %84] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %87:6 = fork [6] %86 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %88 = trunci %87#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %89 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %92 = cmpi eq, %87#5, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %93 = select %65#2[%58#2, %87#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %94 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %95 = select %94[%60, %89] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %98 = cmpi ne, %58#1, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %99 = buffer %98, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %100 = andi %99, %92 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %101 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %103 = ori %101, %102 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %105:4 = fork [4] %104 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %108 = andi %88, %107 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %111 = cmpi eq, %108, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %114 = shrsi %87#3, %113 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %117 = shli %87#2, %116 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %118 = addi %87#1, %117 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %121 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %122 = addi %121, %120 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %123 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %125 = select %123[%114, %124] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %127:6 = fork [6] %126 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %128 = trunci %127#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %129 = addi %17#5, %26 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %132 = cmpi eq, %127#5, %131 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %133 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %134 = select %105#3[%133, %127#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %135 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %136 = buffer %105#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %137 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %138 = select %136[%135, %137] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %141 = xori %105#1, %140 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %142 = andi %141, %132 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %143 = buffer %105#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %144 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %145 = ori %143, %144 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %150 = andi %128, %149 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %154 = cmpi eq, %153, %152 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %157 = shrsi %127#3, %156 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %160 = shli %127#2, %159 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %161 = addi %127#1, %160 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %164 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %165 = addi %164, %163 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %167 = select %154[%157, %166] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %169:6 = fork [6] %168 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %170 = trunci %169#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %171 = addi %17#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %174 = cmpi eq, %169#5, %173 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %175 = select %147#3[%134, %169#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %176 = buffer %147#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %177 = select %176[%138, %171] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %180 = xori %147#1, %179 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %181 = andi %180, %174 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %182 = buffer %147#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %183 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %184 = ori %182, %183 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %186:4 = fork [4] %185 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %189 = andi %170, %188 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %192 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %193 = cmpi eq, %192, %191 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %196 = shrsi %169#3, %195 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %199 = shli %169#2, %198 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %200 = addi %169#1, %199 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %203 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %204 = addi %203, %202 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %206 = select %193[%196, %205] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %208:6 = fork [6] %207 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %209 = trunci %208#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %210 = addi %17#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %213 = cmpi eq, %208#5, %212 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %214 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %215 = select %186#3[%214, %208#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %216 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %217 = select %186#2[%216, %210] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %218 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %219 = constant %218 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %220 = xori %186#1, %219 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %221 = andi %220, %213 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %222 = buffer %186#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %223 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %224 = ori %222, %223 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %225:4 = fork [4] %224 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %228 = andi %209, %227 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %231 = cmpi eq, %228, %230 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %234 = shrsi %208#3, %233 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %237 = shli %208#2, %236 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %238 = addi %208#1, %237 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %241 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %242 = addi %241, %240 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %243 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %244 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %245 = select %243[%234, %244] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %247:6 = fork [6] %246 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %248 = trunci %247#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %249 = addi %17#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %252 = cmpi eq, %247#5, %251 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %253 = buffer %225#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %254 = select %253[%215, %247#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %255 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %256 = buffer %249, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %257 = select %225#2[%255, %256] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %260 = xori %225#1, %259 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %262 = andi %261, %252 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %263 = buffer %225#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %264 = buffer %262, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %265 = ori %263, %264 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %267:4 = fork [4] %266 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %270 = andi %248, %269 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %273 = cmpi eq, %270, %272 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %274 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %275 = constant %274 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %276 = shrsi %247#3, %275 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %277 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %278 = constant %277 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %279 = shli %247#2, %278 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %280 = addi %247#1, %279 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %283 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %284 = addi %283, %282 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %285 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %286 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i64>
    %287 = select %285[%276, %286] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i64>
    %289:6 = fork [6] %288 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %290 = trunci %289#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %291 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %292 = addi %17#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %293 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %294 = constant %293 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %295 = cmpi eq, %289#5, %294 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %296 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %297 = select %267#3[%296, %289#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %298 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %299 = buffer %292, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %300 = select %267#2[%298, %299] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %301 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %302 = constant %301 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %303 = xori %267#1, %302 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %304 = andi %303, %295 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %305 = buffer %267#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %306 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %307 = ori %305, %306 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %309:4 = fork [4] %308 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %310 = andi %290, %291 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %311 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %312 = cmpi eq, %310, %311 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %313 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %314 = constant %313 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %315 = shrsi %289#3, %314 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %316 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %317 = constant %316 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %318 = shli %289#2, %317 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %319 = addi %289#1, %318 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %320 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %321 = constant %320 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %322 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i64>
    %323 = addi %322, %321 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %324 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %325 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i64>
    %326 = select %324[%315, %325] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %328:2 = fork [2] %327 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %329 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %330 = addi %329, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %331 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %332 = constant %331 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %333 = cmpi eq, %328#1, %332 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %334 = select %309#3[%297, %328#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %335 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %336 = select %309#2[%335, %330] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %337 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %338 = constant %337 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %339 = xori %309#1, %338 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %340 = andi %339, %333 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %341 = buffer %309#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %342 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %343 = ori %341, %342 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %344:3 = fork [3] %343 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %345 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %344#2, %345 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %346 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %344#1, %346 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %347 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %344#0, %347 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %348 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %348, %0#1 : <i32>, <>
  }
}

