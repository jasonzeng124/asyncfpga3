module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %8 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %13:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %19 = addi %10#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %23:6 = fork [6] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %25 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %27 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %23#2, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %28 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %23#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %23#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %23#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %23#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %29:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %31:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %37 = subi %falseResult_17, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %39 = addi %38#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %40 = shrui %39, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = shli %40, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %42 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %44 = constant %31#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %46 = mux %64#1 [%43, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %49:9 = fork [9] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %64#2 [%45, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %53:3 = fork [3] %52 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %54 = mux %64#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %57:9 = fork [9] %56 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %58 = mux %64#0 [%29#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %59 = mux %64#4 [%38#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %63 = mux %64#5 [%41, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%31#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %79:8 = fork [8] %78 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %82:8 = fork [8] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %86:9 = fork [9] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %87 = constant %86#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %88 = shrui %53#2, %82#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %90 = trunci %89#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %91 = constant %86#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %92 = andi %90, %91 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %93 = extui %92 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %94 = shli %53#1, %93 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = shrui %57#8, %89#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %96 = xori %94, %95 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %97 = xori %89#1, %79#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %98 = shrsi %53#0, %97 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %99 = xori %96, %98 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %101 = xori %100, %49#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %103 = addi %49#7, %76 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = buffer %82#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %105 = shrui %102#2, %104 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %106:3 = fork [3] %105 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %108 = buffer %86#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %110 = andi %107, %109 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %111 = extui %110 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %112 = shli %102#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %113 = buffer %57#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %114 = shrui %113, %106#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %115 = xori %112, %114 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %116 = buffer %79#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %117 = xori %106#1, %116 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %118 = shrsi %102#0, %117 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %119 = xori %115, %118 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %120 = xori %119, %103 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %122 = addi %49#6, %74 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %123 = buffer %82#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %124 = shrui %121#2, %123 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %127 = buffer %86#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %129 = andi %126, %128 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %130 = extui %129 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %131 = shli %121#1, %130 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %132 = buffer %57#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %133 = shrui %132, %125#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %134 = xori %131, %133 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %135 = buffer %79#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %136 = xori %125#1, %135 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %137 = shrsi %121#0, %136 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %138 = xori %134, %137 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %139 = xori %138, %122 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %142 = addi %49#5, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %143 = buffer %82#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %144 = shrui %141#2, %143 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %145:3 = fork [3] %144 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %146 = trunci %145#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %147 = constant %86#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %148 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i3>
    %149 = andi %146, %148 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %150 = extui %149 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %151 = shli %141#1, %150 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %152 = buffer %57#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %153 = shrui %152, %145#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %154 = xori %151, %153 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %155 = buffer %79#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %156 = xori %145#1, %155 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %157 = shrsi %141#0, %156 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %158 = xori %154, %157 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %159 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %160 = xori %158, %159 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %162 = addi %49#4, %72 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %163 = buffer %82#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %164 = shrui %161#2, %163 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %165:3 = fork [3] %164 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %166 = trunci %165#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %167 = buffer %86#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <>
    %168 = constant %167 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %169 = andi %166, %168 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %170 = extui %169 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %171 = shli %161#1, %170 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %172 = buffer %57#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %173 = shrui %172, %165#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %174 = xori %171, %173 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %175 = buffer %79#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %176 = xori %165#1, %175 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %177 = shrsi %161#0, %176 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %178 = xori %174, %177 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %179 = buffer %162, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %180 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %181 = xori %180, %179 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %182:3 = fork [3] %181 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %183 = buffer %49#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %184 = addi %183, %70 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %185 = buffer %82#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %186 = shrui %182#2, %185 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %187:3 = fork [3] %186 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %188 = trunci %187#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %189 = buffer %86#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <>
    %190 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %191 = andi %188, %190 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %192 = extui %191 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %193 = shli %182#1, %192 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %194 = buffer %57#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %195 = shrui %194, %187#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %196 = xori %193, %195 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %197 = buffer %79#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %198 = xori %187#1, %197 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %199 = shrsi %182#0, %198 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %200 = xori %196, %199 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %201 = xori %200, %184 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %203:3 = fork [3] %202 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %204 = addi %49#2, %68 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %205 = buffer %82#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %206 = shrui %203#2, %205 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %207:3 = fork [3] %206 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %208 = trunci %207#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %209 = buffer %86#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <>
    %210 = constant %209 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %211 = andi %208, %210 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %212 = extui %211 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %213 = shli %203#1, %212 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %214 = buffer %57#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %215 = shrui %214, %207#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %216 = xori %213, %215 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %217 = buffer %79#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %218 = xori %207#1, %217 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %219 = shrsi %203#0, %218 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %220 = xori %216, %219 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %221 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %222 = xori %220, %221 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %223:3 = fork [3] %222 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %224 = buffer %87, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %225 = addi %49#1, %224 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %226 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %227 = shrui %223#2, %226 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %228:3 = fork [3] %227 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %229 = trunci %228#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %230 = constant %86#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %231 = buffer %230, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i3>
    %232 = andi %229, %231 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %233 = extui %232 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %234 = shli %223#1, %233 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %235 = buffer %57#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %236 = shrui %235, %228#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %237 = xori %234, %236 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %238 = buffer %79#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %239 = xori %228#1, %238 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %240 = shrsi %223#0, %239 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %241 = xori %237, %240 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %242 = buffer %225, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %243 = xori %241, %242 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %244 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %245 = addi %244, %66 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %246:2 = fork [2] %245 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %247 = cmpi ne, %246#1, %62#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %248:7 = fork [7] %247 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %248#6, %246#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %249 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %248#5, %249 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %250 = buffer %57#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %248#4, %250 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %251 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %248#0, %252 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %248#3, %62#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %253 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %248#2, %254 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %255 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_30, %falseResult_31 = cond_br %248#1, %255 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %256 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %257 = constant %256 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %258 = addi %falseResult_29, %257 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %259:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %260 = mux %266#1 [%26#0, %259#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %261 = mux %266#2 [%26#1, %258] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %262 = mux %266#3 [%28, %259#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %263 = mux %266#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %264 = mux %266#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %265:2 = fork [2] %264 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %266:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %267:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %268 = constant %267#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %269 = cmpi ne, %265#1, %268 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %270:7 = fork [7] %269 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %271 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %270#1, %271 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %270#2, %262 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %272 = constant %267#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %270#6, %272 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %273 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %270#3, %263 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %270#0, %265#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %270#4, %267#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %270#5, %260 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %274 = buffer %295#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i1>
    %275 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %276 = mux %274 [%trueResult_34, %275] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %279:2 = fork [2] %278 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %280 = mux %295#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %283:3 = fork [3] %282 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %284 = mux %295#3 [%273, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %285 = mux %295#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %289 = mux %295#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i3>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i3>
    %292:2 = fork [2] %291 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %293 = buffer %292#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i3>
    %294 = extui %293 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %295:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %296 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %297 = constant %296 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %298:2 = fork [2] %297 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %299 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %300 = constant %299 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %301 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %302 = constant %301 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %303 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %304 = shrui %283#2, %302 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %305:3 = fork [3] %304 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %306 = trunci %305#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %307 = constant %303 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %308 = andi %306, %307 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %309 = extui %308 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %310 = shli %283#1, %309 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %311 = shrui %288#1, %305#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %312 = xori %310, %311 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %313 = xori %305#1, %300 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %314 = shrsi %283#0, %313 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %315 = xori %312, %314 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %317 = xori %316, %279#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %318 = buffer %298#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %319 = addi %279#0, %318 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %320 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %321 = addi %320, %298#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %323:2 = fork [2] %322 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %324 = cmpi ne, %323#1, %294 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %325:6 = fork [6] %324 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %325#5, %319 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %325#4, %317 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %325#3, %323#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %326 = buffer %288#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %325#2, %326 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %327 = buffer %292#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %325#0, %327 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %328 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <>
    %trueResult_60, %falseResult_61 = cond_br %325#1, %328 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %329 = mux %index_63 [%8, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %329, %0#1 : <i32>, <>
  }
}

