module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %14 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %15 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %16 = mux %14 [%8, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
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
    %40 = andi %13, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = cmpi eq, %40, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %46 = shrsi %12#3, %45 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %49 = shli %12#2, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %50 = addi %12#1, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %53 = addi %50, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %54 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %55 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %56 = select %54[%46, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %57:7 = fork [7] %56 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %58 = trunci %57#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %59 = addi %18#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %62 = buffer %57#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %63 = cmpi eq, %62, %61 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %67 = andi %58, %66 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %70 = buffer %67, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %71 = cmpi eq, %70, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %74 = shrsi %57#5, %73 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %77 = shli %57#4, %76 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %78 = addi %57#3, %77 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %81 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %82 = addi %81, %80 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %83 = select %71[%74, %82] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %85:6 = fork [6] %84 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %86 = trunci %85#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %87 = addi %18#6, %25 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %90 = cmpi eq, %85#5, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %91 = select %64#2[%57#2, %85#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %92 = select %64#1[%59, %87] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %95 = cmpi ne, %57#1, %94 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %97 = andi %96, %90 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %98 = ori %64#0, %97 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %102 = andi %86, %101 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %105 = cmpi eq, %102, %104 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %108 = shrsi %85#3, %107 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %111 = shli %85#2, %110 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %112 = addi %85#1, %111 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %115 = addi %112, %114 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %116 = select %105[%108, %115] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %117:6 = fork [6] %116 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %118 = trunci %117#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %119 = buffer %18#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %120 = addi %119, %27 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %121 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %122 = constant %121 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %123 = buffer %117#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %124 = cmpi eq, %123, %122 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %125 = buffer %99#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %126 = buffer %117#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %127 = select %125[%91, %126] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %128 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %129 = buffer %99#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %130 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %131 = select %129[%128, %130] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %132 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %133 = constant %132 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %134 = xori %99#1, %133 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %135 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %137 = andi %136, %135 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %138 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %139 = ori %138, %137 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %140:4 = fork [4] %139 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %143 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %144 = andi %143, %142 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %147 = cmpi eq, %144, %146 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %150 = buffer %117#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %151 = shrsi %150, %149 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %154 = shli %117#2, %153 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %155 = buffer %117#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %156 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %157 = addi %155, %156 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %160 = addi %157, %159 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %161 = select %147[%151, %160] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %163:6 = fork [6] %162 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %164 = trunci %163#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %165 = addi %18#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %168 = cmpi eq, %163#5, %167 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %169 = select %140#3[%127, %163#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %170 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %171 = select %140#2[%131, %170] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %174 = xori %140#1, %173 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %175 = andi %174, %168 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %176 = ori %140#0, %175 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %178:4 = fork [4] %177 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %181 = andi %164, %180 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %184 = cmpi eq, %181, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %187 = shrsi %163#3, %186 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %190 = shli %163#2, %189 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %191 = addi %163#1, %190 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %194 = addi %191, %193 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %195 = select %184[%187, %194] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %196:6 = fork [6] %195 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %197 = buffer %196#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %198 = trunci %197 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %199 = buffer %18#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %200 = addi %199, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %201 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %202 = constant %201 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %203 = buffer %196#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %204 = cmpi eq, %203, %202 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %205 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %206 = buffer %196#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %207 = select %178#3[%205, %206] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %208 = select %178#2[%171, %200] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %211 = xori %178#1, %210 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %212 = andi %211, %204 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %213 = buffer %178#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %214 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %215 = ori %213, %214 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %216:4 = fork [4] %215 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %219 = andi %198, %218 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %222 = cmpi eq, %219, %221 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %225 = buffer %196#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %226 = shrsi %225, %224 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %229 = buffer %196#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %230 = shli %229, %228 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %231 = buffer %196#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %232 = addi %231, %230 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %235 = addi %232, %234 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %236 = select %222[%226, %235] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %238:6 = fork [6] %237 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %239 = trunci %238#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %240 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %241 = addi %240, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %242 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %243 = constant %242 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %244 = cmpi eq, %238#5, %243 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %245 = select %216#3[%207, %238#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %246 = select %216#2[%208, %241] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %247 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %248 = constant %247 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %249 = xori %216#1, %248 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %250 = andi %249, %244 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %251 = ori %216#0, %250 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %253:4 = fork [4] %252 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %256 = andi %239, %255 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %257 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %258 = constant %257 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %259 = cmpi eq, %256, %258 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %260 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %261 = constant %260 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %262 = shrsi %238#3, %261 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %263 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %264 = constant %263 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %265 = shli %238#2, %264 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %266 = addi %238#1, %265 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %267 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %268 = constant %267 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %269 = addi %266, %268 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %270 = select %259[%262, %269] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %272:6 = fork [6] %271 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %273 = trunci %272#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %274 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %275 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %276 = addi %275, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %277 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %278 = constant %277 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %279 = cmpi eq, %272#5, %278 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %280 = select %253#3[%245, %272#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %281 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %282 = select %253#2[%281, %276] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %283 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %284 = constant %283 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %285 = xori %253#1, %284 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %286 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %287 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %288 = andi %287, %286 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %289 = buffer %253#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %290 = ori %289, %288 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %291:4 = fork [4] %290 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %292 = andi %273, %274 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %293 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %294 = cmpi eq, %292, %293 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %295 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %296 = constant %295 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %297 = shrsi %272#3, %296 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %298 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %299 = constant %298 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %300 = shli %272#2, %299 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %301 = addi %272#1, %300 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %302 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %303 = constant %302 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %304 = addi %301, %303 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %305 = select %294[%297, %304] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i64>
    %307:2 = fork [2] %306 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %308 = addi %18#0, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %309 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %310 = constant %309 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %311 = cmpi eq, %307#1, %310 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %312 = select %291#3[%280, %307#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %313 = buffer %291#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %314 = buffer %308, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %315 = select %313[%282, %314] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %316 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %317 = constant %316 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %318 = xori %291#1, %317 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %319 = andi %318, %311 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %320 = ori %291#0, %319 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %322:3 = fork [3] %321 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %322#2, %315 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %323 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %322#1, %323 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %324 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %322#0, %324 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %325 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %325, %0#1 : <i32>, <>
  }
}

