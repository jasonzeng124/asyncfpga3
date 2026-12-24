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
    %9 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %11 = mux %20#0 [%falseResult_3, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16 = mux %20#1 [%7, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %18 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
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
    %39 = andi %13, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %42 = cmpi eq, %39, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %45 = shrsi %12#3, %44 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %48 = shli %12#2, %47 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %49 = addi %12#1, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %52 = addi %49, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %53 = select %42[%45, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %54:7 = fork [7] %53 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %55 = trunci %54#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %58 = addi %17#7, %57 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %61 = cmpi eq, %54#6, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %65 = andi %55, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %68 = cmpi eq, %65, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %71 = shrsi %54#5, %70 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %74 = shli %54#4, %73 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %75 = addi %54#3, %74 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %78 = addi %75, %77 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %79 = select %68[%71, %78] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %80:6 = fork [6] %79 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %82 = addi %17#6, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %85 = cmpi eq, %80#5, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %86 = select %62#2[%54#2, %80#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %87 = select %62#1[%58, %82] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %90 = cmpi ne, %54#1, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %91 = andi %90, %85 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %92 = ori %62#0, %91 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %96 = andi %81, %95 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %99 = cmpi eq, %96, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %102 = shrsi %80#3, %101 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %105 = shli %80#2, %104 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %106 = addi %80#1, %105 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %109 = addi %106, %108 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %110 = select %99[%102, %109] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %111:6 = fork [6] %110 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %112 = trunci %111#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %113 = addi %17#5, %22 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %116 = cmpi eq, %111#5, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %117 = select %93#3[%86, %111#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %118 = select %93#2[%87, %113] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %119 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %120 = constant %119 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %121 = xori %93#1, %120 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %122 = andi %121, %116 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %123 = ori %93#0, %122 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %124:4 = fork [4] %123 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %127 = andi %112, %126 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %130 = cmpi eq, %127, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %133 = shrsi %111#3, %132 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %136 = shli %111#2, %135 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %137 = addi %111#1, %136 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %140 = addi %137, %139 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %141 = select %130[%133, %140] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %142:6 = fork [6] %141 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %143 = trunci %142#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %144 = addi %17#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %147 = cmpi eq, %142#5, %146 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %148 = select %124#3[%117, %142#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %149 = select %124#2[%118, %144] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %152 = xori %124#1, %151 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %153 = andi %152, %147 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %154 = ori %124#0, %153 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %158 = andi %143, %157 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %161 = cmpi eq, %158, %160 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %162 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %163 = constant %162 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %164 = shrsi %142#3, %163 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %167 = shli %142#2, %166 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %168 = addi %142#1, %167 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %171 = addi %168, %170 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %172 = select %161[%164, %171] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %173:6 = fork [6] %172 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %174 = trunci %173#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %175 = addi %17#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %178 = cmpi eq, %173#5, %177 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %179 = select %155#3[%148, %173#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %180 = select %155#2[%149, %175] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %183 = xori %155#1, %182 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %184 = andi %183, %178 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %185 = ori %155#0, %184 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %186:4 = fork [4] %185 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %187 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %188 = constant %187 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %189 = andi %174, %188 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %192 = cmpi eq, %189, %191 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %195 = shrsi %173#3, %194 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %198 = shli %173#2, %197 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %199 = addi %173#1, %198 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %202 = addi %199, %201 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %203 = select %192[%195, %202] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %204:6 = fork [6] %203 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %205 = trunci %204#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %206 = addi %17#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %207 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %208 = constant %207 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %209 = cmpi eq, %204#5, %208 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %210 = select %186#3[%179, %204#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %211 = select %186#2[%180, %206] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %214 = xori %186#1, %213 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %215 = andi %214, %209 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %216 = ori %186#0, %215 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %217:4 = fork [4] %216 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %218 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %219 = constant %218 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %220 = andi %205, %219 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %221 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %222 = constant %221 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %223 = cmpi eq, %220, %222 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %226 = shrsi %204#3, %225 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %229 = shli %204#2, %228 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %230 = addi %204#1, %229 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %233 = addi %230, %232 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %234 = select %223[%226, %233] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %235:6 = fork [6] %234 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %236 = trunci %235#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %237 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %238 = addi %17#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %241 = cmpi eq, %235#5, %240 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %242 = select %217#3[%210, %235#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %243 = select %217#2[%211, %238] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %244 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %245 = constant %244 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %246 = xori %217#1, %245 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %247 = andi %246, %241 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %248 = ori %217#0, %247 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %249:4 = fork [4] %248 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %250 = andi %236, %237 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %251 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %252 = cmpi eq, %250, %251 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %255 = shrsi %235#3, %254 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %256 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %257 = constant %256 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %258 = shli %235#2, %257 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %259 = addi %235#1, %258 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %262 = addi %259, %261 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %263 = select %252[%255, %262] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %264:2 = fork [2] %263 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %265 = addi %17#0, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %266 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %267 = constant %266 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %268 = cmpi eq, %264#1, %267 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %269 = select %249#3[%242, %264#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %270 = select %249#2[%243, %265] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %273 = xori %249#1, %272 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %274 = andi %273, %268 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %275 = ori %249#0, %274 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %276:3 = fork [3] %275 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %276#2, %270 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %276#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %276#0, %269 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %277 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %277, %0#1 : <i32>, <>
  }
}

