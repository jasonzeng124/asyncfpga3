module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 6.250000e-02 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %11 = mux %21#0 [%falseResult_3, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = trunci %14 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %16 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %17 = mux %21#1 [%8, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %20:8 = fork [8] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %40 = andi %15, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = cmpi eq, %40, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %46 = shrsi %13#3, %45 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %49 = shli %13#2, %48 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %50 = addi %13#1, %49 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %51 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %52 = constant %51 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %53 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %54 = addi %53, %52 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %55 = select %43[%46, %54] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %57:7 = fork [7] %56 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %59 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %60 = constant %59 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %61 = addi %20#7, %60 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %64 = buffer %57#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %65 = cmpi eq, %64, %63 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %69 = andi %58, %68 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %70 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %71 = constant %70 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %72 = cmpi eq, %69, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %75 = shrsi %57#5, %74 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %76 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %77 = constant %76 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %78 = shli %57#4, %77 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %79 = addi %57#3, %78 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %82 = addi %79, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %83 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %85 = select %83[%75, %84] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %86:6 = fork [6] %85 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %87 = trunci %86#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %88 = addi %20#6, %27 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %91 = cmpi eq, %86#5, %90 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %92 = select %66#2[%57#2, %86#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %93 = select %66#1[%61, %88] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %94 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %95 = constant %94 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %96 = cmpi ne, %57#1, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %97 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %98 = andi %97, %91 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %99 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %100 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %101 = ori %99, %100 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %105 = andi %87, %104 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %108 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %109 = cmpi eq, %108, %107 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %110 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %111 = constant %110 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %112 = shrsi %86#3, %111 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %115 = shli %86#2, %114 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %116 = addi %86#1, %115 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %119 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %120 = addi %119, %118 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %121 = select %109[%112, %120] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %123:6 = fork [6] %122 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %124 = buffer %123#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %125 = trunci %124 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %126 = buffer %20#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %127 = addi %126, %23 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %130 = buffer %123#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %131 = cmpi eq, %130, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %132 = select %102#3[%92, %123#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %133 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %134 = select %102#2[%133, %127] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %137 = buffer %102#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %138 = xori %137, %136 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %139 = andi %138, %131 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %140 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %141 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %142 = ori %140, %141 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i1>
    %144:4 = fork [4] %143 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %145 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %146 = constant %145 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %147 = andi %125, %146 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %148 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %149 = constant %148 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %150 = cmpi eq, %147, %149 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %151 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %152 = constant %151 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %153 = shrsi %123#3, %152 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %154 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %155 = constant %154 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %156 = shli %123#2, %155 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %157 = addi %123#1, %156 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %158 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %159 = constant %158 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %160 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %161 = addi %160, %159 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %162 = select %150[%153, %161] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %164:6 = fork [6] %163 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %166 = addi %20#4, %29 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %167 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %168 = constant %167 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %169 = buffer %164#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %170 = cmpi eq, %169, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %171 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %172 = buffer %164#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %173 = select %144#3[%171, %172] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %174 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %175 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %176 = select %144#2[%174, %175] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %177 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %178 = constant %177 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %179 = xori %144#1, %178 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %180 = andi %179, %170 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %181 = buffer %144#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %182 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i1>
    %183 = ori %181, %182 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %184:4 = fork [4] %183 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %185 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %186 = constant %185 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %187 = andi %165, %186 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %188 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %189 = constant %188 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %190 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i1>
    %191 = cmpi eq, %190, %189 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %192 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %193 = constant %192 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %194 = shrsi %164#3, %193 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %195 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %196 = constant %195 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %197 = shli %164#2, %196 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %198 = addi %164#1, %197 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %199 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %200 = constant %199 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %201 = addi %198, %200 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %203 = select %191[%194, %202] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i32>
    %205:6 = fork [6] %204 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %206 = trunci %205#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %207 = buffer %20#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %208 = addi %207, %31 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %209 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %210 = constant %209 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %211 = cmpi eq, %205#5, %210 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %212 = buffer %205#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i32>
    %213 = select %184#3[%173, %212] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %214 = select %184#2[%176, %208] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %215 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %216 = constant %215 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %217 = xori %184#1, %216 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %218 = buffer %211, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %219 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i1>
    %220 = andi %219, %218 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %221 = buffer %184#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %222 = ori %221, %220 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i1>
    %224:4 = fork [4] %223 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %225 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %226 = constant %225 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %227 = andi %206, %226 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %228 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %229 = constant %228 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %230 = cmpi eq, %227, %229 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %231 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %232 = constant %231 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %233 = shrsi %205#3, %232 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %234 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %235 = constant %234 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %236 = shli %205#2, %235 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %237 = addi %205#1, %236 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %238 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %239 = constant %238 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %240 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %241 = addi %240, %239 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %242 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i1>
    %243 = select %242[%233, %241] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %245:6 = fork [6] %244 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %246 = trunci %245#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %247 = addi %20#2, %33 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %248 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %249 = constant %248 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %250 = cmpi eq, %245#5, %249 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %251 = select %224#3[%213, %245#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %252 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i32>
    %253 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %254 = select %224#2[%252, %253] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %255 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %256 = constant %255 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %257 = xori %224#1, %256 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %258 = andi %257, %250 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %259 = ori %224#0, %258 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %261:4 = fork [4] %260 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %262 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %263 = constant %262 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %264 = andi %246, %263 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %265 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %266 = constant %265 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %267 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %268 = cmpi eq, %267, %266 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %269 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %270 = constant %269 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %271 = shrsi %245#3, %270 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %272 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %273 = constant %272 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %274 = shli %245#2, %273 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %275 = addi %245#1, %274 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %276 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %277 = constant %276 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %278 = addi %275, %277 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %280 = select %268[%271, %279] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %281:6 = fork [6] %280 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %282 = buffer %281#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %283 = trunci %282 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %284 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %285 = addi %20#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %286 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %287 = constant %286 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %288 = cmpi eq, %281#5, %287 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %289 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %290 = buffer %281#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %291 = select %261#3[%289, %290] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %292 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %293 = select %261#2[%254, %292] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %294 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %295 = constant %294 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %296 = xori %261#1, %295 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %297 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %298 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i1>
    %299 = andi %298, %297 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %300 = buffer %261#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %301 = ori %300, %299 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %302:4 = fork [4] %301 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %303 = andi %283, %284 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %304 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %305 = cmpi eq, %303, %304 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %306 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %307 = constant %306 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %308 = shrsi %281#3, %307 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %309 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %310 = constant %309 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %311 = shli %281#2, %310 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %312 = buffer %281#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %313 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %314 = addi %312, %313 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %315 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %316 = constant %315 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %317 = addi %314, %316 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %319 = select %305[%308, %318] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %320:2 = fork [2] %319 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %321 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %322 = addi %321, %37 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %323 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %324 = constant %323 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %325 = buffer %320#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %326 = cmpi eq, %325, %324 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %327 = buffer %302#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %328 = buffer %320#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %329 = select %327[%291, %328] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %330 = buffer %302#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %331 = select %330[%293, %322] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %332 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %333 = constant %332 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %334 = buffer %302#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i1>
    %335 = xori %334, %333 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %336 = andi %335, %326 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %337 = buffer %302#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %338 = ori %337, %336 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %339:3 = fork [3] %338 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %339#2, %331 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %340 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %341 = buffer %339#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %341, %340 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %342 = buffer %329, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %339#0, %342 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %343 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %344 = mux %index_11 [%9, %343] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %344, %0#1 : <i32>, <>
  }
}

