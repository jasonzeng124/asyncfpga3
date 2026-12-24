module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %11:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br6"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %12 = mux %30#0 [%11#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %30#1 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = mux %30#2 [%6, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %21 = trunci %20#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %22 = mux %30#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %26 = mux %30#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %29:9 = fork [9] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %35 = andi %21, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %38 = cmpi eq, %35, %37 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %42 = shrui %20#3, %41 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %45 = shrui %16#1, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %46 = xori %20#2, %29#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %49 = shrui %46, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %50 = andi %20#1, %29#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %51 = addi %49, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %54 = shrui %16#0, %53 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %55 = addi %54, %25#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %56 = select %39#0[%42, %51] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %57:5 = fork [5] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %58 = trunci %57#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %59 = select %39#1[%45, %55] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %63 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %65 = shrui %64, %62 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %69 = cmpi eq, %66#3, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %73 = andi %58, %72 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %76 = cmpi eq, %73, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %80 = shrui %57#4, %79 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %83 = shrui %60#2, %82 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %84 = xori %57#3, %29#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %87 = shrui %84, %86 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %88 = andi %57#2, %29#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %89 = addi %87, %88 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %92 = shrui %60#1, %91 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %93 = addi %92, %25#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %94 = select %77#0[%80, %89] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %95:5 = fork [5] %94 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %96 = trunci %95#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %97 = select %77#1[%83, %93] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %98:3 = fork [3] %97 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %99 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %100 = constant %99 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %101 = shrui %66#2, %100 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %105 = cmpi eq, %102#2, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %106 = select %70#3[%57#1, %95#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %107 = select %70#2[%60#0, %98#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %108 = select %70#1[%66#1, %102#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %111 = cmpi ne, %66#0, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %112 = andi %111, %105 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %113 = ori %70#0, %112 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %114:5 = fork [5] %113 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %115 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %116 = constant %115 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %117 = andi %96, %116 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %120 = cmpi eq, %117, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %122 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %123 = constant %122 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %124 = shrui %95#3, %123 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %125 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %126 = constant %125 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %127 = shrui %98#1, %126 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %128 = xori %95#2, %29#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %131 = shrui %128, %130 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %132 = andi %95#1, %29#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %133 = addi %131, %132 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %136 = shrui %98#0, %135 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %137 = addi %136, %25#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %138 = select %121#0[%124, %133] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %139:5 = fork [5] %138 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %140 = trunci %139#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %141 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %142 = select %121#1[%127, %137] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %143:3 = fork [3] %142 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %146 = shrui %102#0, %145 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %150 = cmpi eq, %147#2, %149 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %151 = select %114#4[%106, %139#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %152 = select %114#3[%107, %143#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %153 = select %114#2[%108, %147#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %156 = xori %114#1, %155 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %157 = andi %156, %150 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %158 = ori %114#0, %157 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %159:5 = fork [5] %158 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %160 = andi %140, %141 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %161 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %162 = cmpi eq, %160, %161 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %163:2 = fork [2] %162 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %166 = shrui %139#3, %165 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %169 = shrui %143#1, %168 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %170 = xori %139#2, %29#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %173 = shrui %170, %172 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %174 = andi %139#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %175 = addi %173, %174 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %178 = shrui %143#0, %177 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %179 = addi %178, %25#1 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %180 = select %163#0[%166, %175] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %181 = select %163#1[%169, %179] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %184 = shrui %147#0, %183 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %185:2 = fork [2] %184 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %188 = cmpi eq, %185#1, %187 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %189 = select %159#4[%151, %180] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %190 = select %159#3[%152, %181] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %191 = select %159#2[%153, %185#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %194 = xori %159#1, %193 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %195 = andi %194, %188 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %196 = ori %159#0, %195 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %197:6 = fork [6] %196 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %197#5, %189 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %197#4, %190 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %198 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_12, %falseResult_13 = cond_br %197#3, %199 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %197#2, %191 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %197#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %197#0, %29#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %200 = mux %208#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i64>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i64>
    %203:2 = fork [2] %202 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %204 = mux %208#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i64>
    %207:2 = fork [2] %206 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %208:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    %209 = buffer %result_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer16"} : <>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer17"} : <>
    sink %210 {handshake.name = "sink5"} : <>
    %211 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %212 = constant %211 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %213 = xori %203#1, %207#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %214 = shrui %213, %212 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %215 = xori %207#0, %214 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %216 = xori %215, %203#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %217 = trunci %216 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %217, %0#2 : <i32>, <>
  }
}

