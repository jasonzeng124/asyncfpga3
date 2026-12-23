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
    %9 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i64>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i64>
    %11 = mux %21#0 [%falseResult_3, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %14 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %16 = mux %21#1 [%7, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18:8 = fork [8] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %19 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <>
    %result, %index = control_merge [%falseResult_1, %20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %42 = andi %13, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %45 = cmpi eq, %42, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %48 = shrsi %12#3, %47 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %51 = shli %12#2, %50 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %52 = addi %12#1, %51 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %53 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %54 = constant %53 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %55 = addi %52, %54 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %56 = select %45[%48, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %59:7 = fork [7] %58 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %61 = addi %18#7, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %64 = cmpi eq, %59#6, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %65 = buffer %64, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %69 = andi %60, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %72 = buffer %69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %73 = cmpi eq, %72, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %76 = shrsi %59#5, %75 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %79 = shli %59#4, %78 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %80 = addi %59#3, %79 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %83 = buffer %80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %84 = addi %83, %82 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %85 = select %73[%76, %84] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %88:6 = fork [6] %87 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %89 = trunci %88#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %90 = addi %18#6, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %91 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %92 = constant %91 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %93 = cmpi eq, %88#5, %92 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %94 = select %66#2[%59#2, %88#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %95 = buffer %66#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %96 = select %95[%61, %90] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %99 = cmpi ne, %59#1, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %100 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %101 = andi %100, %93 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %102 = ori %66#0, %101 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %104:4 = fork [4] %103 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %105 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %106 = constant %105 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %107 = andi %89, %106 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %108 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %109 = constant %108 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %110 = cmpi eq, %107, %109 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %113 = shrsi %88#3, %112 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %116 = shli %88#2, %115 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %117 = addi %88#1, %116 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %120 = addi %117, %119 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %121 = select %110[%113, %120] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %124:6 = fork [6] %123 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %125 = trunci %124#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %126 = addi %18#5, %29 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %129 = cmpi eq, %124#5, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %130 = select %104#3[%94, %124#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %131 = buffer %104#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %132 = select %131[%96, %126] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %135 = xori %104#1, %134 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %136 = andi %135, %129 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %137 = ori %104#0, %136 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %140:4 = fork [4] %139 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %143 = andi %125, %142 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %146 = cmpi eq, %143, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %149 = shrsi %124#3, %148 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %150 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %151 = constant %150 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %152 = shli %124#2, %151 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %153 = addi %124#1, %152 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %156 = addi %153, %155 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %157 = select %146[%149, %156] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %160:6 = fork [6] %159 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %161 = trunci %160#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %162 = addi %18#4, %31 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %163 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %164 = constant %163 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %165 = cmpi eq, %160#5, %164 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %166 = select %140#3[%130, %160#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %167 = buffer %140#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %168 = select %167[%132, %162] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %169 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %170 = constant %169 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %171 = xori %140#1, %170 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %172 = andi %171, %165 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %173 = ori %140#0, %172 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %178 = andi %161, %177 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %179 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %180 = constant %179 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %181 = cmpi eq, %178, %180 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %184 = shrsi %160#3, %183 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %187 = shli %160#2, %186 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %188 = addi %160#1, %187 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %191 = addi %188, %190 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %192 = select %181[%184, %191] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %195:6 = fork [6] %194 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %196 = trunci %195#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %197 = addi %18#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %198 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %199 = constant %198 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %200 = cmpi eq, %195#5, %199 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %201 = select %175#3[%166, %195#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %202 = select %175#2[%168, %197] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %203 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %204 = constant %203 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %205 = xori %175#1, %204 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %206 = andi %205, %200 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %207 = ori %175#0, %206 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %210:4 = fork [4] %209 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %211 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %212 = constant %211 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %213 = andi %196, %212 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %214 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %215 = constant %214 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %216 = cmpi eq, %213, %215 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %217 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %218 = constant %217 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %219 = shrsi %195#3, %218 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %222 = shli %195#2, %221 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %223 = addi %195#1, %222 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %224 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %225 = constant %224 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %226 = addi %223, %225 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %227 = select %216[%219, %226] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i64>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %230:6 = fork [6] %229 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %231 = trunci %230#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %232 = buffer %18#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %233 = addi %232, %35 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %236 = cmpi eq, %230#5, %235 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %237 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %239 = select %210#3[%238, %230#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %240 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %242 = select %210#2[%241, %233] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %245 = xori %210#1, %244 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %246 = andi %245, %236 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %247 = ori %210#0, %246 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %249:4 = fork [4] %248 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %250 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %251 = constant %250 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %252 = andi %231, %251 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %253 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %254 = constant %253 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %255 = cmpi eq, %252, %254 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %256 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %257 = constant %256 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %258 = shrsi %230#3, %257 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %259 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %260 = constant %259 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %261 = shli %230#2, %260 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %262 = addi %230#1, %261 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %263 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %264 = constant %263 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %265 = addi %262, %264 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %266 = select %255[%258, %265] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i64>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %269:6 = fork [6] %268 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %270 = trunci %269#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %271 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %272 = buffer %18#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %273 = addi %272, %37 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %274 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %275 = constant %274 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %276 = cmpi eq, %269#5, %275 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %277 = select %249#3[%239, %269#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %278 = select %249#2[%242, %273] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %279 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %280 = constant %279 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %281 = xori %249#1, %280 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %282 = andi %281, %276 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %283 = ori %249#0, %282 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %286:4 = fork [4] %285 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %287 = andi %270, %271 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %288 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %289 = cmpi eq, %287, %288 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %290 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %291 = constant %290 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %292 = shrsi %269#3, %291 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %293 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %294 = constant %293 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %295 = shli %269#2, %294 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %296 = addi %269#1, %295 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %297 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %298 = constant %297 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %299 = addi %296, %298 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %300 = select %289[%292, %299] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %303:2 = fork [2] %302 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %304 = buffer %18#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %305 = addi %304, %39 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %306 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %307 = constant %306 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %308 = cmpi eq, %303#1, %307 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %309 = select %286#3[%277, %303#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %310 = select %286#2[%278, %305] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %311 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %312 = constant %311 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %313 = xori %286#1, %312 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %314 = andi %313, %308 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %315 = buffer %286#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %316 = buffer %314, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %317 = ori %315, %316 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %318:3 = fork [3] %317 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %319 = buffer %310, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %318#2, %319 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %320 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %321 = buffer %320, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %318#1, %321 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %322 = buffer %309, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %318#0, %322 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %323 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %323, %0#1 : <i32>, <>
  }
}

