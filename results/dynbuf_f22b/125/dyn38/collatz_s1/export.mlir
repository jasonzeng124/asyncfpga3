module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer135"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer136"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %11 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <i32>
    %13 = mux %26#0 [%falseResult_3, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16:4 = fork [4] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer129"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer130"} : <i32>
    %20 = mux %26#1 [%9, %19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %23:8 = fork [8] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %24 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <>
    %result, %index = control_merge [%falseResult_1, %25]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %45 = andi %17, %44 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %48 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %50 = cmpi eq, %49, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %53 = shrsi %16#3, %52 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %56 = shli %16#2, %55 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %57 = addi %16#1, %56 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %60 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %62 = addi %61, %59 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %63 = select %50[%53, %62] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %66:7 = fork [7] %65 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %70 = addi %23#7, %69 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %73 = cmpi eq, %66#6, %72 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %79 = andi %67, %78 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %82 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %84 = cmpi eq, %83, %81 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %87 = shrsi %66#5, %86 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %90 = shli %66#4, %89 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %91 = addi %66#3, %90 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %92 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %93 = constant %92 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %94 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %96 = addi %95, %93 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %97 = select %84[%87, %96] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %100:6 = fork [6] %99 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %101 = trunci %100#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %102 = addi %23#6, %32 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %105 = cmpi eq, %100#5, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %106 = buffer %100#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %107 = select %76#2[%66#2, %106] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %108 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %109 = select %108[%70, %102] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %112 = cmpi ne, %66#1, %111 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %115 = andi %114, %105 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %118 = ori %76#0, %117 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %120:4 = fork [4] %119 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %123 = andi %101, %122 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %126 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %128 = cmpi eq, %127, %125 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %131 = shrsi %100#3, %130 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %134 = shli %100#2, %133 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %135 = addi %100#1, %134 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %138 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %140 = addi %139, %137 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %141 = select %128[%131, %140] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %144:6 = fork [6] %143 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %145 = trunci %144#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %146 = addi %23#5, %28 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %149 = cmpi eq, %144#5, %148 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %150 = select %120#3[%107, %144#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %151 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %153 = buffer %120#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %154 = select %153[%152, %146] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %155 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %156 = constant %155 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %157 = xori %120#1, %156 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %158 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %159 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %160 = andi %159, %158 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %161 = buffer %120#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %162 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %164 = ori %161, %163 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %167:4 = fork [4] %166 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %170 = andi %145, %169 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %173 = cmpi eq, %170, %172 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %176 = shrsi %144#3, %175 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %179 = shli %144#2, %178 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %180 = addi %144#1, %179 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %183 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %185 = addi %184, %182 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %186 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %188 = select %187[%176, %185] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %191:6 = fork [6] %190 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %192 = trunci %191#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %193 = addi %23#4, %34 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %196 = cmpi eq, %191#5, %195 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %197 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %199 = buffer %167#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %200 = select %199[%198, %191#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %201 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %203 = select %167#2[%202, %193] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %204 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %205 = constant %204 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %206 = xori %167#1, %205 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %209 = andi %208, %196 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %210 = buffer %167#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %211 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %213 = ori %210, %212 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %215:4 = fork [4] %214 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %218 = andi %192, %217 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %221 = cmpi eq, %218, %220 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %224 = shrsi %191#3, %223 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %227 = shli %191#2, %226 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %228 = addi %191#1, %227 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %231 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %233 = addi %232, %230 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %234 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %236 = select %235[%224, %233] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %239:6 = fork [6] %238 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %240 = trunci %239#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %241 = addi %23#3, %36 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %244 = cmpi eq, %239#5, %243 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %245 = buffer %215#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %246 = select %245[%200, %239#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %247 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %249 = buffer %241, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %250 = select %215#2[%248, %249] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %251 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %252 = constant %251 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %253 = xori %215#1, %252 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %256 = andi %255, %244 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %257 = buffer %215#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %258 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <i1>
    %260 = ori %257, %259 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i1>
    %263:4 = fork [4] %262 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %266 = andi %240, %265 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %267 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %268 = constant %267 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %269 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %271 = cmpi eq, %270, %268 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %274 = shrsi %239#3, %273 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %275 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %276 = constant %275 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %277 = shli %239#2, %276 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %278 = addi %239#1, %277 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %279 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %280 = constant %279 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %281 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %283 = addi %282, %280 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %284 = select %271[%274, %283] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %287:6 = fork [6] %286 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %288 = trunci %287#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %289 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %290 = addi %289, %38 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %291 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %292 = constant %291 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %293 = cmpi eq, %287#5, %292 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %294 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %296 = select %263#3[%295, %287#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %297 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %299 = select %263#2[%298, %290] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %300 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %301 = constant %300 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %302 = xori %263#1, %301 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %303 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %304 = buffer %302, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i1>
    %305 = andi %304, %303 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %306 = buffer %263#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i1>
    %307 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i1>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i1>
    %309 = ori %306, %308 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i1>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i1>
    %312:4 = fork [4] %311 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %313 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %314 = constant %313 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %315 = andi %288, %314 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %316 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %317 = constant %316 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %318 = cmpi eq, %315, %317 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %319 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %320 = constant %319 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %321 = shrsi %287#3, %320 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %322 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %323 = constant %322 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %324 = shli %287#2, %323 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %325 = addi %287#1, %324 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %326 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %327 = constant %326 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %328 = buffer %325, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <i32>
    %330 = addi %329, %327 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %331 = buffer %318, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i1>
    %333 = select %332[%321, %330] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %336:6 = fork [6] %335 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %337 = trunci %336#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %338 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %339 = buffer %23#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %340 = addi %339, %40 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %341 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %342 = constant %341 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %343 = cmpi eq, %336#5, %342 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %344 = select %312#3[%296, %336#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %345 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer90"} : <i32>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %347 = select %312#2[%346, %340] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %348 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %349 = constant %348 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %350 = xori %312#1, %349 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %351 = buffer %343, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %353 = buffer %350, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %355 = andi %354, %352 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %356 = buffer %312#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %357 = ori %356, %355 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %358 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i1>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %360:4 = fork [4] %359 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %361 = andi %337, %338 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %362 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %363 = buffer %361, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i1>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %365 = cmpi eq, %364, %362 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %366 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %367 = constant %366 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %368 = shrsi %336#3, %367 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %369 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %370 = constant %369 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %371 = shli %336#2, %370 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %372 = addi %336#1, %371 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %373 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %374 = constant %373 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %375 = buffer %372, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i32>
    %376 = buffer %375, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i32>
    %377 = addi %376, %374 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %378 = select %365[%368, %377] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer119"} : <i32>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer120"} : <i32>
    %381:2 = fork [2] %380 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %382 = addi %23#0, %42 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %383 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %384 = constant %383 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %385 = cmpi eq, %381#1, %384 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %386 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %388 = select %360#3[%387, %381#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %389 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %390 = buffer %389, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %391 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <i32>
    %392 = select %360#2[%390, %391] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %393 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %394 = constant %393 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %395 = xori %360#1, %394 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %396 = buffer %385, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer122"} : <i1>
    %397 = buffer %395, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i1>
    %398 = andi %397, %396 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %399 = buffer %360#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %400 = buffer %398, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i1>
    %401 = buffer %400, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer128"} : <i1>
    %402 = ori %399, %401 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %403:3 = fork [3] %402 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %404 = buffer %392, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %405 = buffer %404, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %403#2, %405 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %406 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %403#1, %406 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %407 = buffer %388, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer123"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %403#0, %407 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %408 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer137"} : <i32>
    %409 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer138"} : <i1>
    %410 = mux %409 [%408, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %410, %0#1 : <i32>, <>
  }
}

