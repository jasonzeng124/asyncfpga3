module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %31#0 [%11#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %31#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %14 = mux %13 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = mux %31#2 [%6, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %21:4 = fork [4] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %22 = trunci %21#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %23 = mux %31#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %27 = mux %31#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %30:9 = fork [9] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %31:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %36 = andi %22, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %39 = cmpi eq, %36, %38 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %43 = shrui %21#3, %42 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %46 = shrui %17#1, %45 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %47 = xori %21#2, %30#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %50 = shrui %47, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %51 = andi %21#1, %30#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %52 = addi %50, %51 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %55 = shrui %17#0, %54 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %56 = addi %55, %26#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %57 = select %40#0[%43, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %59:5 = fork [5] %58 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %61 = select %40#1[%46, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %66 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %68 = shrui %67, %65 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %69:4 = fork [4] %68 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %72 = cmpi eq, %69#3, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %76 = andi %60, %75 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %79 = cmpi eq, %76, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %83 = shrui %59#4, %82 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %86 = shrui %63#2, %85 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %87 = buffer %30#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %88 = xori %59#3, %87 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %91 = shrui %88, %90 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %92 = buffer %30#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %93 = andi %59#2, %92 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %94 = addi %91, %93 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %97 = shrui %63#1, %96 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %98 = buffer %26#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %99 = addi %97, %98 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %100 = select %80#0[%83, %94] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %102:5 = fork [5] %101 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %103 = trunci %102#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %104 = select %80#1[%86, %99] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %106:3 = fork [3] %105 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %109 = shrui %69#2, %108 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %110:3 = fork [3] %109 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %113 = cmpi eq, %110#2, %112 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %114 = select %73#3[%59#1, %102#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %115 = select %73#2[%63#0, %106#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %116 = select %73#1[%69#1, %110#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %119 = cmpi ne, %69#0, %118 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %120 = andi %119, %113 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %121 = ori %73#0, %120 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %123:5 = fork [5] %122 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %124 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %125 = constant %124 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %126 = andi %103, %125 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %129 = cmpi eq, %126, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %130:2 = fork [2] %129 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %131 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %132 = constant %131 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %133 = shrui %102#3, %132 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %134 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %135 = constant %134 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %136 = shrui %106#1, %135 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %137 = buffer %30#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %138 = xori %102#2, %137 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %139 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %140 = constant %139 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %141 = shrui %138, %140 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %142 = buffer %30#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %143 = andi %102#1, %142 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %144 = addi %141, %143 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %147 = shrui %106#0, %146 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %148 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %149 = addi %147, %148 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %150 = select %130#0[%133, %144] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %152:5 = fork [5] %151 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %153 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %154 = trunci %153 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %155 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %156 = select %130#1[%136, %149] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %159 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %160 = constant %159 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %161 = shrui %110#0, %160 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %162 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %163:3 = fork [3] %162 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %166 = cmpi eq, %163#2, %165 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %167 = select %123#4[%114, %152#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %168 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %169 = select %123#3[%168, %158#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %170 = select %123#2[%116, %163#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %171 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %172 = constant %171 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %173 = xori %123#1, %172 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %174 = andi %173, %166 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %175 = ori %123#0, %174 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %177:5 = fork [5] %176 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %178 = andi %154, %155 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %179 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %180 = cmpi eq, %178, %179 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %181:2 = fork [2] %180 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %184 = shrui %152#3, %183 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %187 = shrui %158#1, %186 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %188 = buffer %30#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %189 = xori %152#2, %188 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %192 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %193 = shrui %192, %191 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %194 = buffer %30#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %195 = andi %152#1, %194 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %197 = addi %193, %196 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %200 = buffer %158#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i64>
    %201 = shrui %200, %199 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %202 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %203 = addi %201, %202 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %204 = select %181#0[%184, %197] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %205 = select %181#1[%187, %203] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %208 = shrui %163#0, %207 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %209 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %210:2 = fork [2] %209 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %213 = cmpi eq, %210#1, %212 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %214 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %215 = select %177#4[%214, %204] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %216 = select %177#3[%169, %205] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %217 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %218 = select %177#2[%217, %210#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %219 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %220 = constant %219 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %221 = xori %177#1, %220 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %222 = andi %221, %213 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %223 = ori %177#0, %222 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %225:6 = fork [6] %224 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %226 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %225#5, %226 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %227 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %225#4, %227 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %228 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_12, %falseResult_13 = cond_br %225#3, %228 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %229 = buffer %218, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %225#2, %229 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %230 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %225#1, %230 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %231 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %225#0, %231 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %232 = mux %236#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %233:2 = fork [2] %232 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %234 = mux %236#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %235:2 = fork [2] %234 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %236:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %237 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %238 = constant %237 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %239 = xori %233#1, %235#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i64>
    %241 = shrui %240, %238 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %242 = buffer %235#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i64>
    %243 = xori %242, %241 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %244 = xori %243, %233#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %245 = trunci %244 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %245, %0#2 : <i32>, <>
  }
}

