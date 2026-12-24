module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %17#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = mux %17#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %16:8 = fork [8] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %36 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %37 = andi %36, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %40 = cmpi eq, %37, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %43 = buffer %11#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %44 = shrsi %43, %42 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %47 = shli %11#2, %46 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %48 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %49 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %50 = addi %48, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %53 = addi %50, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %54 = select %40[%44, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %55:7 = fork [7] %54 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %56 = trunci %55#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %59 = addi %16#7, %58 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %62 = cmpi eq, %55#6, %61 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %66 = andi %56, %65 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %69 = cmpi eq, %66, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %72 = shrsi %55#5, %71 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %75 = shli %55#4, %74 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %76 = addi %55#3, %75 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %79 = addi %76, %78 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %80 = select %69[%72, %79] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %81:6 = fork [6] %80 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %83 = addi %16#6, %23 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %86 = cmpi eq, %81#5, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %87 = select %63#2[%55#2, %81#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %88 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %89 = select %88[%59, %83] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %92 = cmpi ne, %55#1, %91 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %93 = andi %92, %86 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %94 = ori %63#0, %93 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %96:4 = fork [4] %95 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %99 = andi %82, %98 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %102 = cmpi eq, %99, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %105 = shrsi %81#3, %104 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %108 = shli %81#2, %107 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %109 = addi %81#1, %108 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %112 = addi %109, %111 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %113 = select %102[%105, %112] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %115:6 = fork [6] %114 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %117 = addi %16#5, %19 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %120 = cmpi eq, %115#5, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %121 = select %96#3[%87, %115#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %122 = select %96#2[%89, %117] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %125 = xori %96#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %126 = andi %125, %120 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %127 = ori %96#0, %126 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %131 = andi %116, %130 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %134 = cmpi eq, %131, %133 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %137 = shrsi %115#3, %136 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %140 = shli %115#2, %139 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %141 = addi %115#1, %140 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %144 = addi %141, %143 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %145 = select %134[%137, %144] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %146:6 = fork [6] %145 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %147 = trunci %146#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %148 = addi %16#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %151 = cmpi eq, %146#5, %150 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %152 = select %128#3[%121, %146#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %153 = select %128#2[%122, %148] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %156 = xori %128#1, %155 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %157 = andi %156, %151 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %158 = ori %128#0, %157 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %159:4 = fork [4] %158 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %162 = andi %147, %161 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %165 = cmpi eq, %162, %164 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %168 = shrsi %146#3, %167 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %171 = shli %146#2, %170 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %172 = addi %146#1, %171 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %175 = addi %172, %174 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %176 = select %165[%168, %175] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %177:6 = fork [6] %176 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %178 = trunci %177#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %179 = addi %16#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %182 = cmpi eq, %177#5, %181 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %183 = select %159#3[%152, %177#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %184 = select %159#2[%153, %179] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %187 = xori %159#1, %186 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %188 = andi %187, %182 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %189 = ori %159#0, %188 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %191:4 = fork [4] %190 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %194 = andi %178, %193 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %197 = cmpi eq, %194, %196 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %200 = shrsi %177#3, %199 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %203 = shli %177#2, %202 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %204 = addi %177#1, %203 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %205 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %206 = constant %205 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %207 = addi %204, %206 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %208 = select %197[%200, %207] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %210:6 = fork [6] %209 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %211 = trunci %210#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %212 = buffer %16#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %213 = addi %212, %29 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %216 = cmpi eq, %210#5, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %217 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %218 = select %191#3[%217, %210#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %219 = select %191#2[%184, %213] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %222 = xori %191#1, %221 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %223 = andi %222, %216 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %224 = ori %191#0, %223 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %225:4 = fork [4] %224 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %228 = andi %211, %227 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %231 = cmpi eq, %228, %230 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %234 = shrsi %210#3, %233 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %237 = shli %210#2, %236 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %238 = addi %210#1, %237 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %241 = addi %238, %240 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %242 = select %231[%234, %241] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %243:6 = fork [6] %242 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %244 = trunci %243#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %245 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %246 = addi %16#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %249 = cmpi eq, %243#5, %248 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %250 = select %225#3[%218, %243#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %251 = buffer %246, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %252 = select %225#2[%219, %251] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %255 = xori %225#1, %254 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %256 = andi %255, %249 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %257 = ori %225#0, %256 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %258:4 = fork [4] %257 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %259 = andi %244, %245 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %260 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %261 = cmpi eq, %259, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %264 = shrsi %243#3, %263 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %267 = shli %243#2, %266 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %268 = addi %243#1, %267 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %271 = addi %268, %270 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %272 = select %261[%264, %271] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %273:2 = fork [2] %272 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %274 = buffer %16#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %275 = addi %274, %33 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %278 = cmpi eq, %273#1, %277 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %279 = select %258#3[%250, %273#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %280 = select %258#2[%252, %275] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %281 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %282 = constant %281 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %283 = xori %258#1, %282 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %284 = andi %283, %278 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %285 = ori %258#0, %284 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %286:3 = fork [3] %285 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %286#2, %280 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %287 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %286#1, %287 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %286#0, %279 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %288 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %288, %0#1 : <i32>, <>
  }
}

