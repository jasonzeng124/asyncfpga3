module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer131"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer132"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i64>
    %13 = mux %24#0 [%falseResult_3, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %16:4 = fork [4] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %18 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i32>
    %19 = mux %24#1 [%9, %18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %22:8 = fork [8] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %45 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %46 = andi %45, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %49 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %50 = cmpi eq, %49, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %53 = shrsi %16#3, %52 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %56 = shli %16#2, %55 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %57 = addi %16#1, %56 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %60 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %62 = addi %61, %59 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %63 = buffer %53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %64 = select %50[%63, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %65:7 = fork [7] %64 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %66 = trunci %65#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %67 = addi %22#7, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %70 = buffer %65#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %72 = cmpi eq, %71, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %76 = andi %66, %75 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %79 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %81 = cmpi eq, %80, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %84 = buffer %65#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %85 = shrsi %84, %83 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %88 = buffer %65#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %90 = shli %89, %87 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %91 = buffer %65#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %93 = addi %92, %90 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %96 = addi %93, %95 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %98 = select %81[%85, %97] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %101:6 = fork [6] %100 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %102 = trunci %101#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %103 = addi %22#6, %30 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %106 = cmpi eq, %101#5, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %107 = select %73#2[%65#2, %101#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %108 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i1>
    %109 = select %108[%67, %103] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %112 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %114 = cmpi ne, %113, %111 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %115 = andi %114, %106 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %116 = buffer %73#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %119 = ori %116, %118 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %123 = andi %102, %122 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %126 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %127 = cmpi eq, %126, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %130 = shrsi %101#3, %129 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %133 = shli %101#2, %132 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %134 = addi %101#1, %133 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %137 = addi %134, %136 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %139 = select %127[%130, %138] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %141:6 = fork [6] %140 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %142 = trunci %141#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %143 = addi %22#5, %32 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %146 = cmpi eq, %141#5, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %147 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %148 = select %120#3[%147, %141#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %149 = buffer %120#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %150 = select %149[%109, %143] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %153 = xori %120#1, %152 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %154 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %156 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %158 = andi %157, %155 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %159 = buffer %120#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %160 = ori %159, %158 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %161:4 = fork [4] %160 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %164 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %165 = andi %164, %163 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %168 = cmpi eq, %165, %167 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %171 = shrsi %141#3, %170 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %174 = shli %141#2, %173 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %175 = addi %141#1, %174 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %178 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %180 = addi %179, %177 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %181 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %182 = select %168[%181, %180] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %183:6 = fork [6] %182 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %184 = trunci %183#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %185 = buffer %22#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %186 = addi %185, %34 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %189 = buffer %183#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i64>
    %190 = cmpi eq, %189, %188 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %191 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %193 = buffer %161#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %194 = select %193[%192, %183#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %195 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %196 = buffer %161#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %197 = select %196[%195, %186] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %200 = buffer %161#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %201 = xori %200, %199 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %202 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %204 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %206 = andi %205, %203 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %207 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %209 = ori %208, %206 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %210:4 = fork [4] %209 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %213 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %214 = andi %213, %212 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %217 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i1>
    %218 = cmpi eq, %217, %216 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %221 = shrsi %183#3, %220 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %224 = buffer %183#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i64>
    %226 = shli %225, %223 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %227 = buffer %183#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i64>
    %229 = addi %228, %226 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %230 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %231 = constant %230 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %232 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i64>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i64>
    %234 = addi %233, %231 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %235 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i64>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i64>
    %237 = select %218[%236, %234] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %238:6 = fork [6] %237 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %239 = trunci %238#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %240 = addi %22#3, %36 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %243 = buffer %238#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i64>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i64>
    %245 = cmpi eq, %244, %242 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %246 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i64>
    %248 = select %210#3[%247, %238#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %249 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %251 = buffer %210#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %252 = select %251[%250, %240] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %255 = buffer %210#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %257 = xori %256, %254 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %258 = andi %257, %245 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %259 = buffer %210#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %261 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %263 = ori %260, %262 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %264:4 = fork [4] %263 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %267 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %268 = andi %267, %266 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %271 = cmpi eq, %268, %270 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %274 = shrsi %238#3, %273 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %277 = buffer %238#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i64>
    %278 = shli %277, %276 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %279 = buffer %238#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i64>
    %280 = addi %279, %278 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %283 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i64>
    %284 = addi %283, %282 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %285 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i1>
    %286 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i64>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i64>
    %288 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i64>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i64>
    %290 = select %285[%287, %289] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i64>
    %292:6 = fork [6] %291 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %293 = trunci %292#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %294 = addi %22#2, %38 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %297 = buffer %292#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i64>
    %298 = cmpi eq, %297, %296 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %299 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i64>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i64>
    %301 = select %264#3[%300, %292#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %302 = buffer %264#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i1>
    %303 = select %302[%252, %294] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %304 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %305 = constant %304 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %306 = xori %264#1, %305 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %307 = andi %306, %298 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %308 = buffer %264#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %309 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i1>
    %311 = ori %308, %310 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %312:4 = fork [4] %311 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %313 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %314 = constant %313 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %315 = buffer %293, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %316 = andi %315, %314 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %317 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %318 = constant %317 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %319 = cmpi eq, %316, %318 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %320 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %321 = constant %320 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %322 = shrsi %292#3, %321 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %323 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %324 = constant %323 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %325 = shli %292#2, %324 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %326 = addi %292#1, %325 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %327 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %328 = constant %327 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %329 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i64>
    %330 = addi %329, %328 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i64>
    %332 = select %319[%322, %331] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i64>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i64>
    %335:6 = fork [6] %334 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %336 = trunci %335#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %337 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %338 = addi %22#1, %40 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %339 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %340 = constant %339 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %341 = cmpi eq, %335#5, %340 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %342 = select %312#3[%301, %335#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %343 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %345 = buffer %312#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i1>
    %346 = select %345[%344, %338] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %347 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %348 = constant %347 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %349 = xori %312#1, %348 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %350 = buffer %341, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i1>
    %351 = buffer %349, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %353 = andi %352, %350 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %354 = buffer %312#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i1>
    %355 = ori %354, %353 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %357:4 = fork [4] %356 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %358 = andi %336, %337 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %359 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %360 = cmpi eq, %358, %359 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %361 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %362 = constant %361 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %363 = shrsi %335#3, %362 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %364 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %365 = constant %364 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %366 = shli %335#2, %365 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %367 = addi %335#1, %366 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %368 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %369 = constant %368 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %370 = addi %367, %369 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %371 = buffer %360, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i1>
    %372 = buffer %371, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i1>
    %373 = buffer %370, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i64>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i64>
    %375 = select %372[%363, %374] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %376:2 = fork [2] %375 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %377 = addi %22#0, %42 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %378 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %379 = constant %378 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %380 = cmpi eq, %376#1, %379 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %381 = buffer %342, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i64>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i64>
    %383 = buffer %357#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %384 = buffer %376#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i64>
    %385 = select %383[%382, %384] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %386 = buffer %346, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %388 = buffer %357#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %389 = select %388[%387, %377] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %390 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %391 = constant %390 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %392 = xori %357#1, %391 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %393 = buffer %380, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i1>
    %394 = buffer %393, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i1>
    %395 = buffer %392, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i1>
    %396 = buffer %395, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i1>
    %397 = andi %396, %394 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %398 = buffer %357#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %399 = buffer %398, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %400 = ori %399, %397 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %401:3 = fork [3] %400 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %401#2, %389 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %402 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %401#1, %403 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %401#0, %385 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %404 = mux %index_11 [%10, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %404, %0#1 : <i32>, <>
  }
}

