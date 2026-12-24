module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.055555555999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %10 = mux %18#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = mux %18#1 [%8, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:8 = fork [8] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %37 = andi %13, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %40 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %41 = cmpi eq, %40, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %44 = shrsi %12#3, %43 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %47 = shli %12#2, %46 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %48 = addi %12#1, %47 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %51 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %52 = addi %51, %50 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %53 = select %41[%44, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %55:7 = fork [7] %54 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %56 = trunci %55#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %57 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %58 = constant %57 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %59 = addi %17#7, %58 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %60 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %61 = constant %60 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %62 = cmpi eq, %55#6, %61 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %63 = buffer %62, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %67 = andi %56, %66 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %68 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %69 = constant %68 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %70 = cmpi eq, %67, %69 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %73 = shrsi %55#5, %72 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %76 = shli %55#4, %75 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %77 = addi %55#3, %76 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %78 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %79 = constant %78 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %80 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %81 = addi %80, %79 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %82 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %83 = select %82[%73, %81] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %85:6 = fork [6] %84 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %86 = trunci %85#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %87 = addi %17#6, %24 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %88 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %89 = constant %88 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %90 = cmpi eq, %85#5, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %91 = buffer %85#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %92 = select %64#2[%55#2, %91] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %93 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %94 = select %93[%59, %87] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %95 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %96 = constant %95 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %97 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %98 = cmpi ne, %97, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %99 = andi %98, %90 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %101 = ori %64#0, %100 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %106 = andi %86, %105 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %109 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %110 = cmpi eq, %109, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %111 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %112 = constant %111 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %113 = shrsi %85#3, %112 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %114 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %115 = constant %114 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %116 = shli %85#2, %115 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %117 = addi %85#1, %116 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %120 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %121 = addi %120, %119 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %122 = select %110[%113, %121] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %124:6 = fork [6] %123 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %126 = addi %17#5, %20 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %127 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %128 = constant %127 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %129 = cmpi eq, %124#5, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %130 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %131 = select %103#3[%130, %124#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %132 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %133 = buffer %103#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %134 = select %133[%132, %126] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %137 = xori %103#1, %136 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %138 = andi %137, %129 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %139 = buffer %103#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %140 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %141 = ori %139, %140 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %142:4 = fork [4] %141 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %145 = andi %125, %144 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %148 = cmpi eq, %145, %147 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %151 = shrsi %124#3, %150 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %154 = shli %124#2, %153 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %155 = addi %124#1, %154 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %158 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %159 = addi %158, %157 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %160 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %161 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %162 = select %160[%151, %161] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %163:6 = fork [6] %162 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %164 = trunci %163#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %165 = addi %17#4, %26 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %166 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %167 = constant %166 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %168 = cmpi eq, %163#5, %167 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %169 = select %142#3[%131, %163#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %170 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %171 = buffer %165, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %172 = select %142#2[%170, %171] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %173 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %174 = constant %173 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %175 = xori %142#1, %174 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %176 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %178 = andi %177, %176 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %179 = buffer %142#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %180 = ori %179, %178 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %182:4 = fork [4] %181 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %185 = andi %164, %184 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %188 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %189 = cmpi eq, %188, %187 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %190 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %191 = constant %190 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %192 = shrsi %163#3, %191 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %195 = shli %163#2, %194 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %196 = addi %163#1, %195 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %197 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %198 = constant %197 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %199 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i32>
    %200 = addi %199, %198 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %201 = select %189[%192, %200] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %203:6 = fork [6] %202 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %204 = trunci %203#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %205 = addi %17#3, %28 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %206 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %207 = constant %206 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %208 = cmpi eq, %203#5, %207 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %209 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %210 = buffer %182#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %211 = select %210[%209, %203#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %212 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %213 = buffer %182#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %214 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %215 = select %213[%212, %214] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %216 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %217 = constant %216 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %218 = xori %182#1, %217 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %219 = buffer %218, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %220 = andi %219, %208 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %221 = buffer %182#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %222 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %223 = ori %221, %222 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %224:4 = fork [4] %223 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %227 = andi %204, %226 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %230 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %231 = cmpi eq, %230, %229 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %232 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %233 = constant %232 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %234 = shrsi %203#3, %233 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %235 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %236 = constant %235 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %237 = shli %203#2, %236 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %238 = addi %203#1, %237 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %239 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %240 = constant %239 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %241 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %242 = addi %241, %240 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %243 = select %231[%234, %242] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %245:6 = fork [6] %244 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %246 = trunci %245#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %247 = buffer %17#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %248 = addi %247, %30 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %249 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %250 = constant %249 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %251 = cmpi eq, %245#5, %250 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %252 = select %224#3[%211, %245#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %253 = select %224#2[%215, %248] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %254 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %255 = constant %254 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %256 = xori %224#1, %255 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %257 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %258 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %259 = andi %258, %257 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %260 = buffer %224#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %261 = ori %260, %259 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %263:4 = fork [4] %262 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %264 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %265 = constant %264 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %266 = andi %246, %265 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %267 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %268 = constant %267 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %269 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %270 = cmpi eq, %269, %268 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %271 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %272 = constant %271 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %273 = shrsi %245#3, %272 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %274 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %275 = constant %274 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %276 = shli %245#2, %275 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %277 = addi %245#1, %276 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %278 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %279 = constant %278 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %280 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %281 = addi %280, %279 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %282 = select %270[%273, %281] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %284:6 = fork [6] %283 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %285 = trunci %284#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %286 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %287 = addi %17#1, %32 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %288 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %289 = constant %288 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %290 = cmpi eq, %284#5, %289 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %291 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %292 = select %263#3[%291, %284#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %293 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %294 = buffer %287, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %295 = select %263#2[%293, %294] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %296 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %297 = constant %296 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %298 = xori %263#1, %297 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %299 = andi %298, %290 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %300 = buffer %263#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %301 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %302 = ori %300, %301 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %303:4 = fork [4] %302 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %304 = andi %285, %286 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %305 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %306 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %307 = cmpi eq, %306, %305 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %308 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %309 = constant %308 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %310 = shrsi %284#3, %309 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %311 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %312 = constant %311 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %313 = shli %284#2, %312 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %314 = addi %284#1, %313 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %315 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %316 = constant %315 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %317 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %318 = addi %317, %316 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %319 = select %307[%310, %318] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %321:2 = fork [2] %320 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %322 = addi %17#0, %34 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %323 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %324 = constant %323 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %325 = cmpi eq, %321#1, %324 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %326 = select %303#3[%292, %321#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %327 = buffer %322, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %328 = select %303#2[%295, %327] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %329 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %330 = constant %329 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %331 = xori %303#1, %330 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %332 = buffer %325, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i1>
    %333 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %334 = andi %333, %332 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %335 = buffer %303#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %336 = ori %335, %334 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %338:3 = fork [3] %337 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %339 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %338#2, %339 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %340 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %338#1, %340 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %341 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %338#0, %341 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %342 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %342, %0#1 : <i32>, <>
  }
}

