module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %10 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %11 = mux %9 [%falseResult_3, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = mux %19#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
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
    %41 = cmpi eq, %38, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %44 = shrsi %13#3, %43 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %47 = shli %13#2, %46 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %48 = addi %13#1, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %51 = addi %48, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %52 = select %41[%44, %51] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %53:7 = fork [7] %52 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %57 = addi %18#7, %56 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %60 = cmpi eq, %53#6, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %64 = andi %54, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %67 = cmpi eq, %64, %66 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %70 = shrsi %53#5, %69 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %73 = shli %53#4, %72 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %74 = addi %53#3, %73 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %77 = addi %74, %76 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %78 = select %67[%70, %77] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %79:6 = fork [6] %78 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %81 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %84 = cmpi eq, %79#5, %83 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %85 = select %61#2[%53#2, %79#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %86 = buffer %61#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %87 = select %86[%57, %81] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %90 = cmpi ne, %53#1, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %91 = andi %90, %84 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %92 = ori %61#0, %91 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %97 = andi %80, %96 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %100 = cmpi eq, %97, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %103 = shrsi %79#3, %102 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %106 = shli %79#2, %105 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %107 = addi %79#1, %106 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %110 = addi %107, %109 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %111 = select %100[%103, %110] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %113:6 = fork [6] %112 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %114 = trunci %113#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %115 = addi %18#5, %21 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %118 = cmpi eq, %113#5, %117 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %119 = select %94#3[%85, %113#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %120 = select %94#2[%87, %115] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %123 = xori %94#1, %122 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %124 = andi %123, %118 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %125 = ori %94#0, %124 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %126:4 = fork [4] %125 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %129 = andi %114, %128 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %132 = cmpi eq, %129, %131 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %135 = shrsi %113#3, %134 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %136 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %137 = constant %136 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %138 = shli %113#2, %137 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %139 = addi %113#1, %138 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %142 = addi %139, %141 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %143 = select %132[%135, %142] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %144:6 = fork [6] %143 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %145 = trunci %144#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %146 = addi %18#4, %27 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %149 = cmpi eq, %144#5, %148 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %150 = select %126#3[%119, %144#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %151 = select %126#2[%120, %146] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %154 = xori %126#1, %153 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %155 = andi %154, %149 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %156 = ori %126#0, %155 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %157:4 = fork [4] %156 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %160 = andi %145, %159 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %161 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %162 = constant %161 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %163 = cmpi eq, %160, %162 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %166 = shrsi %144#3, %165 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %169 = shli %144#2, %168 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %170 = addi %144#1, %169 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %173 = addi %170, %172 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %174 = select %163[%166, %173] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %175:6 = fork [6] %174 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %176 = trunci %175#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %177 = addi %18#3, %29 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %178 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %179 = constant %178 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %180 = cmpi eq, %175#5, %179 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %181 = select %157#3[%150, %175#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %182 = select %157#2[%151, %177] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %185 = xori %157#1, %184 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %186 = andi %185, %180 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %187 = ori %157#0, %186 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %188:4 = fork [4] %187 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %191 = andi %176, %190 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %194 = cmpi eq, %191, %193 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %197 = shrsi %175#3, %196 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %200 = shli %175#2, %199 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %201 = addi %175#1, %200 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %204 = addi %201, %203 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %205 = select %194[%197, %204] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %206:6 = fork [6] %205 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %207 = trunci %206#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %208 = addi %18#2, %31 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %211 = cmpi eq, %206#5, %210 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %212 = select %188#3[%181, %206#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %213 = select %188#2[%182, %208] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %216 = xori %188#1, %215 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %217 = andi %216, %211 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %218 = ori %188#0, %217 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %222 = andi %207, %221 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %225 = cmpi eq, %222, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %228 = shrsi %206#3, %227 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %231 = shli %206#2, %230 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %232 = addi %206#1, %231 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %235 = addi %232, %234 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %236 = select %225[%228, %235] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %237:6 = fork [6] %236 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %238 = trunci %237#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %239 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %240 = addi %18#1, %33 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %241 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %242 = constant %241 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %243 = cmpi eq, %237#5, %242 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %244 = select %219#3[%212, %237#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %245 = select %219#2[%213, %240] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %246 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %247 = constant %246 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %248 = xori %219#1, %247 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %249 = andi %248, %243 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %250 = ori %219#0, %249 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %251:4 = fork [4] %250 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %252 = andi %238, %239 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %253 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %254 = cmpi eq, %252, %253 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %257 = shrsi %237#3, %256 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %260 = shli %237#2, %259 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %261 = addi %237#1, %260 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %264 = addi %261, %263 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %265 = select %254[%257, %264] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %266:2 = fork [2] %265 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %267 = addi %18#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %270 = cmpi eq, %266#1, %269 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %271 = select %251#3[%244, %266#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %272 = select %251#2[%245, %267] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %275 = xori %251#1, %274 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %276 = andi %275, %270 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %277 = ori %251#0, %276 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %278:3 = fork [3] %277 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %278#2, %272 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %279 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %278#1, %279 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %278#0, %271 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %280 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %280, %0#1 : <i32>, <>
  }
}

