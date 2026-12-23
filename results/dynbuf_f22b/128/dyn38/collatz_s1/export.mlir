module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer63"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer64"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %11 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %12 = mux %25#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %19 = mux %25#1 [%9, %18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %22:8 = fork [8] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %23 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <>
    %result, %index = control_merge [%falseResult_1, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %42 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %43 = constant %42 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %44 = andi %16, %43 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %47 = cmpi eq, %44, %46 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %50 = shrsi %15#3, %49 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %53 = shli %15#2, %52 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %54 = addi %15#1, %53 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %57 = addi %54, %56 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %58 = select %47[%50, %57] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %61:7 = fork [7] %60 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %63 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %64 = constant %63 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %65 = addi %22#7, %64 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %68 = buffer %61#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %69 = cmpi eq, %68, %67 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %71 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %72 = constant %71 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %73 = andi %62, %72 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %76 = cmpi eq, %73, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %79 = shrsi %61#5, %78 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %82 = shli %61#4, %81 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %83 = addi %61#3, %82 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %86 = addi %83, %85 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %87 = select %76[%79, %86] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %90:6 = fork [6] %89 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %91 = trunci %90#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %92 = addi %22#6, %31 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %95 = cmpi eq, %90#5, %94 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %96 = select %70#2[%61#2, %90#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %97 = select %70#1[%65, %92] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %98 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %99 = constant %98 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %100 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %101 = cmpi ne, %100, %99 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %102 = andi %101, %95 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %103 = ori %70#0, %102 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %106:4 = fork [4] %105 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %109 = andi %91, %108 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %112 = cmpi eq, %109, %111 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %115 = shrsi %90#3, %114 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %116 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %117 = constant %116 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %118 = shli %90#2, %117 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %119 = addi %90#1, %118 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %122 = addi %119, %121 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %123 = select %112[%115, %122] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %126:6 = fork [6] %125 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %127 = trunci %126#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %128 = addi %22#5, %27 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %129 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %130 = constant %129 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %131 = cmpi eq, %126#5, %130 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %132 = select %106#3[%96, %126#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %133 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %134 = select %106#2[%97, %133] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %137 = xori %106#1, %136 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %138 = andi %137, %131 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %139 = ori %106#0, %138 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %142:4 = fork [4] %141 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %143 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %144 = constant %143 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %145 = andi %127, %144 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %146 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %147 = constant %146 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %148 = cmpi eq, %145, %147 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %149 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %150 = constant %149 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %151 = shrsi %126#3, %150 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %154 = shli %126#2, %153 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %155 = addi %126#1, %154 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %156 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %157 = constant %156 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %158 = addi %155, %157 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %159 = select %148[%151, %158] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %162:6 = fork [6] %161 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %164 = addi %22#4, %33 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %167 = cmpi eq, %162#5, %166 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %168 = select %142#3[%132, %162#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %169 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %170 = buffer %164, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %171 = select %142#2[%169, %170] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %172 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %173 = constant %172 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %174 = xori %142#1, %173 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %175 = andi %174, %167 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %176 = ori %142#0, %175 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %179:4 = fork [4] %178 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %180 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %181 = constant %180 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %182 = andi %163, %181 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %183 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %184 = constant %183 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %185 = cmpi eq, %182, %184 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %186 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %187 = constant %186 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %188 = shrsi %162#3, %187 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %189 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %190 = constant %189 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %191 = shli %162#2, %190 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %192 = addi %162#1, %191 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %193 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %194 = constant %193 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %195 = addi %192, %194 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %196 = select %185[%188, %195] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %199:6 = fork [6] %198 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %200 = trunci %199#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %201 = addi %22#3, %35 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %202 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %203 = constant %202 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %204 = cmpi eq, %199#5, %203 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %205 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %207 = select %179#3[%206, %199#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %208 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %210 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %211 = select %179#2[%209, %210] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %212 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %213 = constant %212 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %214 = xori %179#1, %213 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %215 = andi %214, %204 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %216 = ori %179#0, %215 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i1>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %219:4 = fork [4] %218 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %220 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %221 = constant %220 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %222 = andi %200, %221 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %223 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %224 = constant %223 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %225 = cmpi eq, %222, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %226 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %227 = constant %226 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %228 = shrsi %199#3, %227 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %229 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %230 = constant %229 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %231 = shli %199#2, %230 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %232 = addi %199#1, %231 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %233 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %234 = constant %233 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %235 = addi %232, %234 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %236 = select %225[%228, %235] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %239:6 = fork [6] %238 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %240 = trunci %239#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %241 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %242 = addi %241, %37 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %243 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %244 = constant %243 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %245 = cmpi eq, %239#5, %244 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %246 = select %219#3[%207, %239#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %247 = select %219#2[%211, %242] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %248 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %249 = constant %248 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %250 = xori %219#1, %249 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %251 = andi %250, %245 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %252 = ori %219#0, %251 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %255:4 = fork [4] %254 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %256 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %257 = constant %256 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %258 = andi %240, %257 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %259 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %260 = constant %259 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %261 = cmpi eq, %258, %260 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %264 = shrsi %239#3, %263 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %267 = shli %239#2, %266 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %268 = addi %239#1, %267 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %271 = addi %268, %270 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %272 = select %261[%264, %271] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %275:6 = fork [6] %274 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %276 = trunci %275#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %277 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %278 = buffer %22#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %279 = addi %278, %39 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %280 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %281 = constant %280 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %282 = cmpi eq, %275#5, %281 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %283 = select %255#3[%246, %275#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %284 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %286 = select %255#2[%285, %279] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %287 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %288 = constant %287 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %289 = xori %255#1, %288 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %290 = andi %289, %282 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %291 = buffer %255#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %292 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %293 = ori %291, %292 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %295:4 = fork [4] %294 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %296 = andi %276, %277 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %297 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %298 = cmpi eq, %296, %297 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %299 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %300 = constant %299 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %301 = shrsi %275#3, %300 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %302 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %303 = constant %302 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %304 = shli %275#2, %303 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %305 = addi %275#1, %304 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %306 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %307 = constant %306 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %308 = addi %305, %307 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %309 = buffer %298, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %310 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %312 = select %309[%301, %311] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %313:2 = fork [2] %312 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %314 = addi %22#0, %41 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %315 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %316 = constant %315 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %317 = cmpi eq, %313#1, %316 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %318 = select %295#3[%283, %313#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %319 = buffer %314, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %320 = select %295#2[%286, %319] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %321 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %322 = constant %321 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %323 = buffer %295#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %324 = xori %323, %322 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %325 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %327 = andi %324, %326 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %328 = buffer %295#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i1>
    %329 = ori %328, %327 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %331:3 = fork [3] %330 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %332 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %331#2, %332 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %333 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %331#1, %333 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %334 = buffer %318, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %331#0, %335 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %336 = mux %index_11 [%10, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %336, %0#1 : <i32>, <>
  }
}

