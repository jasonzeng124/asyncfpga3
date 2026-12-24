module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.037037037000000002 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = mux %19#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %15 = mux %19#1 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %40 = andi %14, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %44 = cmpi eq, %43, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %47 = shrsi %13#3, %46 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %50 = shli %13#2, %49 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %51 = addi %13#1, %50 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %54 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %55 = addi %54, %53 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %57 = select %44[%47, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %59:7 = fork [7] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %61 = addi %18#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %64 = cmpi eq, %59#6, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %69 = andi %60, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %72 = cmpi eq, %69, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %75 = shrsi %59#5, %74 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %78 = shli %59#4, %77 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %79 = addi %59#3, %78 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %82 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %83 = addi %82, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %84 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %86 = select %84[%75, %85] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %88:6 = fork [6] %87 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %90 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %93 = cmpi eq, %88#5, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %94 = select %66#2[%59#2, %88#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %95 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %96 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %97 = select %66#1[%95, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %100 = cmpi ne, %59#1, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %101 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %103 = andi %102, %101 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %104 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %105 = ori %104, %103 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %110 = andi %89, %109 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %113 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %114 = cmpi eq, %113, %112 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %117 = shrsi %88#3, %116 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %120 = shli %88#2, %119 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %121 = addi %88#1, %120 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %125 = addi %124, %123 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %127 = select %114[%117, %126] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %129:6 = fork [6] %128 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %130 = trunci %129#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %131 = addi %18#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %134 = cmpi eq, %129#5, %133 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %135 = select %107#3[%94, %129#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %136 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %137 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %138 = select %107#2[%136, %137] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %141 = buffer %107#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %142 = xori %141, %140 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %143 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %144 = andi %142, %143 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %145 = buffer %107#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %147 = ori %145, %146 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %148:4 = fork [4] %147 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %151 = andi %130, %150 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %154 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %155 = cmpi eq, %154, %153 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %158 = shrsi %129#3, %157 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %161 = shli %129#2, %160 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %162 = addi %129#1, %161 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %165 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %166 = addi %165, %164 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %168 = select %155[%158, %167] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %170:6 = fork [6] %169 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %171 = trunci %170#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %172 = addi %18#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %175 = cmpi eq, %170#5, %174 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %176 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %177 = select %148#3[%176, %170#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %178 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %179 = select %148#2[%138, %178] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %182 = xori %148#1, %181 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %183 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %184 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %185 = andi %184, %183 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %186 = buffer %148#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %187 = ori %186, %185 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %189:4 = fork [4] %188 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %192 = andi %171, %191 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %195 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %196 = cmpi eq, %195, %194 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %199 = shrsi %170#3, %198 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %202 = shli %170#2, %201 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %203 = addi %170#1, %202 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %206 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %207 = addi %206, %205 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %209 = select %196[%199, %208] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %211:6 = fork [6] %210 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %212 = trunci %211#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %213 = addi %18#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %216 = cmpi eq, %211#5, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %217 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %218 = buffer %211#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i64>
    %219 = select %189#3[%217, %218] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %220 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %221 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %222 = select %189#2[%220, %221] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %225 = xori %189#1, %224 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %226 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %227 = andi %225, %226 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %228 = buffer %189#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %229 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %230 = ori %228, %229 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %231:4 = fork [4] %230 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %234 = andi %212, %233 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %237 = cmpi eq, %234, %236 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %240 = shrsi %211#3, %239 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %243 = shli %211#2, %242 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %244 = addi %211#1, %243 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %245 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %246 = constant %245 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %247 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %248 = addi %247, %246 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %249 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %250 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %251 = select %249[%240, %250] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %253:6 = fork [6] %252 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %254 = trunci %253#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %255 = addi %18#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %256 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %257 = constant %256 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %258 = cmpi eq, %253#5, %257 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %259 = select %231#3[%219, %253#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %260 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %261 = select %231#2[%222, %260] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %264 = xori %231#1, %263 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %265 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %266 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %267 = andi %266, %265 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %268 = buffer %231#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %269 = ori %268, %267 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %271:4 = fork [4] %270 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %274 = andi %254, %273 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %277 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %278 = cmpi eq, %277, %276 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %279 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %280 = constant %279 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %281 = shrsi %253#3, %280 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %282 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %283 = constant %282 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %284 = shli %253#2, %283 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %285 = addi %253#1, %284 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %288 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i64>
    %289 = addi %288, %287 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i64>
    %291 = select %278[%281, %290] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i64>
    %293:6 = fork [6] %292 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %294 = trunci %293#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %295 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %296 = addi %18#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %297 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %298 = constant %297 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %299 = cmpi eq, %293#5, %298 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %300 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %301 = select %271#3[%300, %293#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %302 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %303 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %304 = select %271#2[%302, %303] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %305 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %306 = constant %305 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %307 = buffer %271#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %308 = xori %307, %306 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %309 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %310 = andi %308, %309 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %311 = buffer %271#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %312 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %313 = ori %311, %312 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %314:4 = fork [4] %313 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %315 = andi %294, %295 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %316 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %317 = cmpi eq, %315, %316 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %318 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %319 = constant %318 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %320 = shrsi %293#3, %319 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %321 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %322 = constant %321 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %323 = shli %293#2, %322 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %324 = addi %293#1, %323 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %325 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %326 = constant %325 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %327 = buffer %324, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %328 = addi %327, %326 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %329 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i1>
    %330 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %331 = select %329[%320, %330] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %332:2 = fork [2] %331 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %333 = addi %18#0, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %334 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %335 = constant %334 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %336 = buffer %332#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %337 = cmpi eq, %336, %335 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %338 = select %314#3[%301, %332#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %339 = buffer %333, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %340 = select %314#2[%304, %339] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %341 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %342 = constant %341 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %343 = xori %314#1, %342 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %344 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %345 = buffer %343, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %346 = andi %345, %344 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %347 = buffer %314#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %348 = ori %347, %346 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %350:3 = fork [3] %349 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %351 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %350#2, %351 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %352 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %350#1, %352 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %353 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %350#0, %353 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %354 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %354, %0#1 : <i32>, <>
  }
}

