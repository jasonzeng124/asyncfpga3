module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %10 = mux %19#0 [%falseResult_3, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %13 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %15 = mux %19#1 [%7, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:8 = fork [8] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %result, %index = control_merge [%falseResult_1, %18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %40 = andi %12, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = cmpi eq, %40, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %46 = shrsi %11#3, %45 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %49 = shli %11#2, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %50 = addi %11#1, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %53 = addi %50, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %54 = select %43[%46, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %56:7 = fork [7] %55 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %57 = trunci %56#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %58 = addi %16#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %61 = cmpi eq, %56#6, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %65 = andi %57, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %68 = cmpi eq, %65, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %71 = shrsi %56#5, %70 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %74 = shli %56#4, %73 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %75 = addi %56#3, %74 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %78 = addi %75, %77 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %79 = select %68[%71, %78] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %80:6 = fork [6] %79 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %82 = addi %16#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %83 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %84 = constant %83 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %85 = cmpi eq, %80#5, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %86 = select %62#2[%56#2, %80#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %87 = select %62#1[%58, %82] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %90 = cmpi ne, %56#1, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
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
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %102 = shrsi %80#3, %101 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %105 = shli %80#2, %104 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %106 = addi %80#1, %105 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %109 = addi %106, %108 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %110 = select %99[%102, %109] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %111:6 = fork [6] %110 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %112 = trunci %111#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %113 = addi %16#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %116 = cmpi eq, %111#5, %115 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %117 = select %93#3[%86, %111#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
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
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %133 = shrsi %111#3, %132 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %136 = shli %111#2, %135 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %137 = addi %111#1, %136 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %138 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %139 = constant %138 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %140 = addi %137, %139 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %141 = select %130[%133, %140] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %143:6 = fork [6] %142 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %144 = trunci %143#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %145 = addi %16#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %148 = cmpi eq, %143#5, %147 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %149 = select %124#3[%117, %143#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %150 = select %124#2[%118, %145] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %153 = xori %124#1, %152 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %154 = andi %153, %148 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %155 = ori %124#0, %154 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %156:4 = fork [4] %155 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %159 = andi %144, %158 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %160 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %161 = constant %160 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %162 = cmpi eq, %159, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %165 = shrsi %143#3, %164 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %168 = shli %143#2, %167 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %169 = addi %143#1, %168 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %170 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %171 = constant %170 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %172 = addi %169, %171 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %173 = select %162[%165, %172] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %174:6 = fork [6] %173 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %175 = trunci %174#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %176 = addi %16#3, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %179 = cmpi eq, %174#5, %178 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %180 = select %156#3[%149, %174#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %181 = select %156#2[%150, %176] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %184 = xori %156#1, %183 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %185 = andi %184, %179 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %186 = ori %156#0, %185 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %187:4 = fork [4] %186 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %190 = andi %175, %189 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %193 = cmpi eq, %190, %192 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %194 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %195 = constant %194 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %196 = shrsi %174#3, %195 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %199 = shli %174#2, %198 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %200 = addi %174#1, %199 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %203 = addi %200, %202 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %204 = select %193[%196, %203] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %205:6 = fork [6] %204 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %206 = trunci %205#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %207 = addi %16#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %208 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %209 = constant %208 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %210 = cmpi eq, %205#5, %209 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %211 = select %187#3[%180, %205#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %212 = select %187#2[%181, %207] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %213 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %214 = constant %213 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %215 = xori %187#1, %214 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %216 = andi %215, %210 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %217 = ori %187#0, %216 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %218:4 = fork [4] %217 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %221 = andi %206, %220 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %222 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %223 = constant %222 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %224 = cmpi eq, %221, %223 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %227 = shrsi %205#3, %226 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %230 = shli %205#2, %229 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %231 = addi %205#1, %230 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %234 = addi %231, %233 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %235 = select %224[%227, %234] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %236:6 = fork [6] %235 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %237 = trunci %236#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %238 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %239 = addi %16#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %240 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %241 = constant %240 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %242 = cmpi eq, %236#5, %241 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %243 = select %218#3[%211, %236#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %244 = select %218#2[%212, %239] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %245 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %246 = constant %245 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %247 = xori %218#1, %246 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %248 = andi %247, %242 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %249 = ori %218#0, %248 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %251:4 = fork [4] %250 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %252 = andi %237, %238 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %253 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %254 = cmpi eq, %252, %253 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %257 = shrsi %236#3, %256 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %258 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %259 = constant %258 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %260 = shli %236#2, %259 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %261 = addi %236#1, %260 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %264 = addi %261, %263 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %265 = select %254[%257, %264] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %266:2 = fork [2] %265 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %267 = addi %16#0, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %268 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %269 = constant %268 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %270 = cmpi eq, %266#1, %269 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %271 = select %251#3[%243, %266#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %272 = select %251#2[%244, %267] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %273 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %274 = constant %273 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %275 = xori %251#1, %274 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %276 = andi %275, %270 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %277 = ori %251#0, %276 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %278:3 = fork [3] %277 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %278#2, %272 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %278#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %278#0, %271 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %279 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %279, %0#1 : <i32>, <>
  }
}

