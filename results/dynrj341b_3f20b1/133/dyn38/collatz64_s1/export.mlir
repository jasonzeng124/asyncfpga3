module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.066666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %18#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %14 = mux %18#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %39 = andi %13, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %42 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %43 = cmpi eq, %42, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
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
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %55 = select %43[%46, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %56:7 = fork [7] %55 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %57 = trunci %56#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %58 = addi %17#7, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %61 = cmpi eq, %56#6, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %64 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %65 = constant %64 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %66 = andi %57, %65 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %69 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %70 = cmpi eq, %69, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %73 = buffer %56#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %74 = shrsi %73, %72 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %77 = shli %56#4, %76 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %78 = addi %56#3, %77 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %81 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %82 = addi %81, %80 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %84 = select %70[%74, %83] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %85:6 = fork [6] %84 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %86 = trunci %85#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %87 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %90 = buffer %85#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %91 = cmpi eq, %90, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %92 = buffer %85#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %93 = select %63#2[%56#2, %92] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %94 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %95 = select %94[%58, %87] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %98 = buffer %56#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %99 = buffer %98, bufferType = FIFO_BREAK_NONE, numSlots = 99, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %100 = cmpi ne, %99, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %101 = andi %100, %91 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %103 = ori %63#0, %102 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %104:4 = fork [4] %103 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %107 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %108 = andi %107, %106 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %111 = cmpi eq, %108, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %112 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %113 = constant %112 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %114 = buffer %85#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %115 = shrsi %114, %113 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %118 = shli %85#2, %117 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %119 = addi %85#1, %118 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %122 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %123 = addi %122, %121 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %124 = select %111[%115, %123] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %126:6 = fork [6] %125 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %127 = trunci %126#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %128 = addi %17#5, %26 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %131 = cmpi eq, %126#5, %130 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %132 = select %104#3[%93, %126#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %133 = buffer %104#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %134 = select %133[%95, %128] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %137 = xori %104#1, %136 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %138 = andi %137, %131 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %139 = ori %104#0, %138 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %141:4 = fork [4] %140 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %142 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %143 = constant %142 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %144 = andi %127, %143 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %147 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %148 = cmpi eq, %147, %146 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %151 = shrsi %126#3, %150 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %154 = shli %126#2, %153 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %155 = addi %126#1, %154 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %158 = addi %155, %157 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %160 = select %148[%151, %159] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %161:6 = fork [6] %160 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %162 = trunci %161#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %163 = addi %17#4, %28 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %164 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %165 = constant %164 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %166 = buffer %161#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i64>
    %167 = cmpi eq, %166, %165 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %168 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %169 = buffer %161#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %170 = select %141#3[%168, %169] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %171 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %172 = buffer %141#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %173 = select %172[%171, %163] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %174 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %175 = constant %174 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %176 = xori %141#1, %175 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %177 = andi %176, %167 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %178 = ori %141#0, %177 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %181 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %182 = constant %181 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %183 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %184 = andi %183, %182 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %187 = cmpi eq, %184, %186 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %190 = shrsi %161#3, %189 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %191 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %192 = constant %191 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %193 = shli %161#2, %192 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %194 = addi %161#1, %193 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %197 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %198 = addi %197, %196 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %199 = select %187[%190, %198] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %200:6 = fork [6] %199 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %201 = trunci %200#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %202 = addi %17#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %205 = buffer %200#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %206 = cmpi eq, %205, %204 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %207 = buffer %200#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %208 = select %180#3[%170, %207] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %209 = select %180#2[%173, %202] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %210 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %211 = constant %210 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %212 = xori %180#1, %211 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %213 = andi %212, %206 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %214 = ori %180#0, %213 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %216:4 = fork [4] %215 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %219 = andi %201, %218 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %222 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %223 = cmpi eq, %222, %221 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %226 = shrsi %200#3, %225 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %227 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %228 = constant %227 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %229 = buffer %200#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %230 = shli %229, %228 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %231 = buffer %200#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %232 = addi %231, %230 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %235 = addi %232, %234 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %236 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %237 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i64>
    %238 = select %223[%236, %237] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %239:6 = fork [6] %238 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %240 = buffer %239#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i64>
    %241 = trunci %240 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %242 = addi %17#2, %32 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %245 = buffer %239#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i64>
    %246 = cmpi eq, %245, %244 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %247 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %248 = select %216#3[%247, %239#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %249 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %250 = buffer %242, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %251 = select %216#2[%249, %250] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %252 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %253 = constant %252 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %254 = xori %216#1, %253 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %255 = buffer %254, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %256 = andi %255, %246 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %257 = buffer %216#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %258 = ori %257, %256 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %260:4 = fork [4] %259 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %261 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %262 = constant %261 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %263 = andi %241, %262 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %266 = cmpi eq, %263, %265 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %267 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %268 = constant %267 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %269 = shrsi %239#3, %268 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %270 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %271 = constant %270 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %272 = shli %239#2, %271 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %273 = addi %239#1, %272 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %274 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %275 = constant %274 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %276 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %277 = addi %276, %275 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %278 = select %266[%269, %277] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i64>
    %280:6 = fork [6] %279 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %281 = buffer %280#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i64>
    %282 = trunci %281 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %283 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %284 = addi %17#1, %34 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %285 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %286 = constant %285 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %287 = cmpi eq, %280#5, %286 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %288 = select %260#3[%248, %280#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %289 = buffer %284, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %290 = select %260#2[%251, %289] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %291 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %292 = constant %291 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %293 = xori %260#1, %292 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %294 = andi %293, %287 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %295 = ori %260#0, %294 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %297:4 = fork [4] %296 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %298 = andi %282, %283 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %299 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %300 = cmpi eq, %298, %299 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %301 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %302 = constant %301 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %303 = shrsi %280#3, %302 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %304 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %305 = constant %304 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %306 = shli %280#2, %305 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %307 = addi %280#1, %306 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %308 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %309 = constant %308 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %310 = addi %307, %309 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i64>
    %312 = select %300[%303, %311] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i64>
    %314:2 = fork [2] %313 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %315 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %316 = addi %315, %36 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %317 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %318 = constant %317 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %319 = cmpi eq, %314#1, %318 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %320 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i64>
    %321 = select %297#3[%320, %314#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %322 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %323 = select %297#2[%322, %316] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %324 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %325 = constant %324 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %326 = xori %297#1, %325 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %327 = andi %326, %319 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %328 = buffer %297#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %329 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %330 = ori %328, %329 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %331:3 = fork [3] %330 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %332 = buffer %323, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %331#2, %332 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %333 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %331#1, %333 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %334 = buffer %321, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %331#0, %334 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %335 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %335, %0#1 : <i32>, <>
  }
}

