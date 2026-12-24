module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 10 : ui32, 11 : ui32, 12 : ui32, 13 : ui32, 14 : ui32, 15 : ui32, 16 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer240"} : <i1>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %6:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %8 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = mux %23#0 [%6#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = mux %23#1 [%8, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %17 = mux %23#2 [%6#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %21 = buffer %falseResult_143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer238"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer239"} : <>
    %result, %index = control_merge [%falseResult_1, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %26 = addi %16#1, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = shrsi %26, %25 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %31 = muli %30#1, %30#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = cmpi eq, %31, %20#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %35:5 = fork [5] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %35#4, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %36 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %35#3, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %35#2, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %35#1, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#0, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %37 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %40 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %47 = muli %42#2, %42#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %49 = cmpi slt, %48, %39#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %51 = addi %42#1, %46 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %52 = addi %42#0, %44 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %53 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %55 = select %50#1[%51, %54] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %59 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %61 = select %50#0[%60, %52] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %65 = cmpi sgt, %58#1, %64#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %68:4 = fork [4] %67 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %68#3, %64#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %69 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_16, %falseResult_17 = cond_br %68#2, %69 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %68#1, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %68#0, %58#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %70 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %73 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %77 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %82 = addi %76#1, %79#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %83 = shrsi %82, %81 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %87 = muli %86#1, %86#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %88 = cmpi eq, %87, %72#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %91:5 = fork [5] %90 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %91#4, %86#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %92 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <>
    %trueResult_24, %falseResult_25 = cond_br %91#3, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %91#2, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %91#1, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %91#0, %79#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %94 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %97 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %99 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %102 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %103 = constant %102 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %104 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %105 = constant %104 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %106 = muli %101#2, %101#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %107 = cmpi slt, %106, %96#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i1>
    %109:2 = fork [2] %108 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %110 = addi %101#1, %105 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %111 = addi %101#0, %103 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %112 = select %109#1[%110, %98] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %116 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %118 = select %109#0[%117, %111] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %122 = cmpi sgt, %115#1, %121#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i1>
    %125:4 = fork [4] %124 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %125#3, %121#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %126 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <>
    %trueResult_34, %falseResult_35 = cond_br %125#2, %127 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %125#1, %96#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %125#0, %115#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %128 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %131 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %134 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %138 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %139 = constant %138 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %140 = addi %133#1, %137#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %141 = shrsi %140, %139 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %145 = muli %144#1, %144#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %146 = cmpi eq, %145, %130#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i1>
    %149:5 = fork [5] %148 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %149#4, %144#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %150 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <>
    %trueResult_42, %falseResult_43 = cond_br %149#3, %150 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %149#2, %130#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %149#1, %133#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %149#0, %137#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %151 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %154 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %156 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %158 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %160:4 = fork [4] %159 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %161 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <>
    %163 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %164 = constant %163 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %165 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %166 = constant %165 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %167 = muli %160#2, %160#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %169 = cmpi slt, %168, %153#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %170:2 = fork [2] %169 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %171 = addi %160#1, %166 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %172 = addi %160#0, %164 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %173 = select %170#1[%171, %155] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %177 = select %170#0[%157, %172] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %181 = cmpi sgt, %176#1, %180#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer84"} : <i1>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer85"} : <i1>
    %184:4 = fork [4] %183 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %184#3, %180#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %184#2, %162 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %184#1, %153#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %184#0, %176#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %185 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer89"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer90"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %188 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer87"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer88"} : <i32>
    %190:2 = fork [2] %189 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %191 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer93"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer94"} : <i32>
    %193:2 = fork [2] %192 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %194 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <>
    %195 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %196 = constant %195 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %197 = buffer %190#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer91"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer92"} : <i32>
    %199 = addi %198, %193#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %200 = shrsi %199, %196 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer95"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer96"} : <i32>
    %203:3 = fork [3] %202 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %204 = muli %203#1, %203#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %205 = cmpi eq, %204, %187#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer97"} : <i1>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer98"} : <i1>
    %208:5 = fork [5] %207 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %208#4, %203#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %208#3, %194 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %208#2, %187#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %208#1, %190#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %208#0, %193#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %209 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer102"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer103"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %212 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer100"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer101"} : <i32>
    %214 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer106"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer107"} : <i32>
    %216:4 = fork [4] %215 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %217 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer99"} : <>
    %218 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %219 = constant %218 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %220 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %221 = constant %220 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %222 = muli %216#2, %216#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %223 = cmpi slt, %222, %211#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer110"} : <i1>
    %225:2 = fork [2] %224 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %226 = addi %216#1, %221 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %227 = addi %216#0, %219 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %228 = select %225#1[%226, %213] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer111"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer112"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %232 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer104"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer105"} : <i32>
    %234 = select %225#0[%233, %227] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer113"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer114"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %238 = cmpi sgt, %231#1, %237#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer115"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer116"} : <i1>
    %241:4 = fork [4] %240 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %241#3, %237#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %242 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer108"} : <>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer109"} : <>
    %trueResult_70, %falseResult_71 = cond_br %241#2, %243 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %241#1, %211#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %241#0, %231#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %244 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer117"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer118"} : <i32>
    %246:2 = fork [2] %245 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %247 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer119"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer120"} : <i32>
    %249:2 = fork [2] %248 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %250 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer121"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer122"} : <i32>
    %252:2 = fork [2] %251 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %253 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %254 = constant %253 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %255 = addi %249#1, %252#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %256 = shrsi %255, %254 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer125"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer126"} : <i32>
    %259:3 = fork [3] %258 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %260 = muli %259#1, %259#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %261 = cmpi eq, %260, %246#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer127"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer128"} : <i1>
    %264:5 = fork [5] %263 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %264#4, %259#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %265 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer123"} : <>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer124"} : <>
    %trueResult_78, %falseResult_79 = cond_br %264#3, %266 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %264#2, %246#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %264#1, %249#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %264#0, %252#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %267 = buffer %falseResult_81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer134"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer135"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %270 = buffer %falseResult_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer130"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer131"} : <i32>
    %272 = buffer %falseResult_85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer132"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer133"} : <i32>
    %274 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer136"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer137"} : <i32>
    %276:4 = fork [4] %275 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %277 = buffer %falseResult_79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer129"} : <>
    %278 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %279 = constant %278 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %280 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %281 = constant %280 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %282 = muli %276#2, %276#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer138"} : <i32>
    %284 = cmpi slt, %283, %269#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %285:2 = fork [2] %284 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %286 = addi %276#1, %281 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %287 = addi %276#0, %279 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %288 = select %285#1[%286, %271] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer139"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer140"} : <i32>
    %291:2 = fork [2] %290 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %292 = select %285#0[%273, %287] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer141"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer142"} : <i32>
    %295:2 = fork [2] %294 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %296 = cmpi sgt, %291#1, %295#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer143"} : <i1>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer144"} : <i1>
    %299:4 = fork [4] %298 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %299#3, %295#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %299#2, %277 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %299#1, %269#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %299#0, %291#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %300 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer147"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer148"} : <i32>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer149"} : <i32>
    %303:2 = fork [2] %302 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %304 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer150"} : <i32>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer151"} : <i32>
    %306:2 = fork [2] %305 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %307 = buffer %falseResult_87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer152"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer153"} : <i32>
    %309:2 = fork [2] %308 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %310 = buffer %falseResult_89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer145"} : <>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer146"} : <>
    %312 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %313 = constant %312 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %314 = addi %306#1, %309#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %315 = shrsi %314, %313 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer154"} : <i32>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer155"} : <i32>
    %318:3 = fork [3] %317 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %319 = muli %318#1, %318#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %320 = cmpi eq, %319, %303#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer156"} : <i1>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer157"} : <i1>
    %323:5 = fork [5] %322 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %323#4, %318#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %323#3, %311 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %323#2, %303#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %323#1, %306#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %323#0, %309#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %324 = buffer %falseResult_99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer163"} : <i32>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer164"} : <i32>
    %326:2 = fork [2] %325 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %327 = buffer %falseResult_101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer159"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer160"} : <i32>
    %329 = buffer %falseResult_103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer161"} : <i32>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer162"} : <i32>
    %331 = buffer %falseResult_95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer165"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer166"} : <i32>
    %333:4 = fork [4] %332 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %334 = buffer %falseResult_97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer158"} : <>
    %335 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %336 = constant %335 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %337 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %338 = constant %337 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %339 = muli %333#2, %333#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %340 = cmpi slt, %339, %326#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer168"} : <i1>
    %342:2 = fork [2] %341 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %343 = addi %333#1, %338 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %344 = addi %333#0, %336 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %345 = select %342#1[%343, %328] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer169"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer170"} : <i32>
    %348:2 = fork [2] %347 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %349 = select %342#0[%330, %344] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer171"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer172"} : <i32>
    %352:2 = fork [2] %351 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %353 = cmpi sgt, %348#1, %352#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer173"} : <i1>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer174"} : <i1>
    %356:4 = fork [4] %355 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %356#3, %352#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %357 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer167"} : <>
    %trueResult_106, %falseResult_107 = cond_br %356#2, %357 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %356#1, %326#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %356#0, %348#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %358 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer178"} : <i32>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer179"} : <i32>
    %360:2 = fork [2] %359 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %361 = buffer %falseResult_111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer176"} : <i32>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer177"} : <i32>
    %363:2 = fork [2] %362 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %364 = buffer %falseResult_105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer175"} : <i32>
    %365 = buffer %364, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer182"} : <i32>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer183"} : <i32>
    %367:2 = fork [2] %366 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %368 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %369 = constant %368 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %370 = addi %363#1, %367#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %371 = buffer %370, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer186"} : <i32>
    %372 = buffer %371, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer187"} : <i32>
    %373 = shrsi %372, %369 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %374 = buffer %373, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer188"} : <i32>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer189"} : <i32>
    %376:3 = fork [3] %375 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %377 = muli %376#1, %376#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %378 = cmpi eq, %377, %360#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer190"} : <i1>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer191"} : <i1>
    %381:5 = fork [5] %380 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %381#4, %376#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %382 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer184"} : <>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer185"} : <>
    %trueResult_114, %falseResult_115 = cond_br %381#3, %383 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %381#2, %360#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %384 = buffer %363#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer180"} : <i32>
    %385 = buffer %384, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer181"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %381#1, %385 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %381#0, %367#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %386 = buffer %falseResult_117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer192"} : <i32>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer193"} : <i32>
    %388:2 = fork [2] %387 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %389 = buffer %falseResult_113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer198"} : <i32>
    %390 = buffer %389, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer199"} : <i32>
    %391:4 = fork [4] %390 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %392 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %393 = constant %392 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %394 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %395 = constant %394 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %396 = muli %391#2, %391#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %397 = cmpi slt, %396, %388#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %398 = buffer %397, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer201"} : <i1>
    %399:2 = fork [2] %398 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %400 = addi %391#1, %395 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %401 = addi %391#0, %393 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %402 = buffer %falseResult_119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer194"} : <i32>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer195"} : <i32>
    %404 = select %399#1[%400, %403] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %405 = buffer %404, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer202"} : <i32>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer203"} : <i32>
    %407:2 = fork [2] %406 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %408 = buffer %falseResult_121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer196"} : <i32>
    %409 = buffer %408, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer197"} : <i32>
    %410 = select %399#0[%409, %401] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %411 = buffer %410, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer204"} : <i32>
    %412 = buffer %411, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer205"} : <i32>
    %413:2 = fork [2] %412 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %414 = cmpi sgt, %407#1, %413#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %415 = buffer %414, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer206"} : <i1>
    %416 = buffer %415, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer207"} : <i1>
    %417:4 = fork [4] %416 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %417#3, %413#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %418 = buffer %falseResult_115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer200"} : <>
    %trueResult_124, %falseResult_125 = cond_br %417#2, %418 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %417#1, %388#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %417#0, %407#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %419 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer212"} : <i32>
    %420 = buffer %419, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer213"} : <i32>
    %421:2 = fork [2] %420 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %422 = buffer %falseResult_129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer210"} : <i32>
    %423 = buffer %422, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer211"} : <i32>
    %424:2 = fork [2] %423 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %425 = buffer %falseResult_123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer214"} : <i32>
    %426 = buffer %425, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer215"} : <i32>
    %427:2 = fork [2] %426 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %428 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer208"} : <>
    %429 = buffer %428, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer209"} : <>
    %430 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %431 = constant %430 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %432 = addi %424#1, %427#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %433 = buffer %432, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer216"} : <i32>
    %434 = buffer %433, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer217"} : <i32>
    %435 = shrsi %434, %431 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %436 = buffer %435, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer218"} : <i32>
    %437 = buffer %436, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer219"} : <i32>
    %438:3 = fork [3] %437 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %439 = muli %438#1, %438#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %440 = cmpi eq, %439, %421#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %441 = buffer %440, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer220"} : <i1>
    %442 = buffer %441, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer221"} : <i1>
    %443:5 = fork [5] %442 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %443#4, %438#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %443#3, %429 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %443#2, %421#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %443#1, %424#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %443#0, %427#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %444 = buffer %falseResult_135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer227"} : <i32>
    %445 = buffer %444, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer228"} : <i32>
    %446:2 = fork [2] %445 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %447 = buffer %falseResult_137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer223"} : <i32>
    %448 = buffer %447, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer224"} : <i32>
    %449 = buffer %falseResult_139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer225"} : <i32>
    %450 = buffer %449, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer226"} : <i32>
    %451 = buffer %falseResult_131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer229"} : <i32>
    %452 = buffer %451, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer230"} : <i32>
    %453:4 = fork [4] %452 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %454 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer222"} : <>
    %455 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %456 = constant %455 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %457 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %458 = constant %457 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %459 = muli %453#2, %453#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %460 = cmpi slt, %459, %446#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %461 = buffer %460, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer231"} : <i1>
    %462:2 = fork [2] %461 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %463 = addi %453#1, %458 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %464 = addi %453#0, %456 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %465 = select %462#1[%463, %448] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %466 = buffer %465, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer232"} : <i32>
    %467 = buffer %466, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer233"} : <i32>
    %468:2 = fork [2] %467 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %469 = select %462#0[%450, %464] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %470 = buffer %469, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer234"} : <i32>
    %471 = buffer %470, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer235"} : <i32>
    %472:2 = fork [2] %471 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %473 = cmpi sgt, %468#1, %472#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %474 = buffer %473, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer236"} : <i1>
    %475 = buffer %474, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer237"} : <i1>
    %476:4 = fork [4] %475 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %476#3, %472#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %476#2, %454 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %476#1, %468#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %476#0, %446#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %477 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 17 : ui32, handshake.name = "buffer241"} : <i32>
    %478 = buffer %index_149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 17 : ui32, handshake.name = "buffer243"} : <i5>
    %479 = mux %478 [%477, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %480 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 17 : ui32, handshake.name = "buffer242"} : <>
    %result_148, %index_149 = control_merge [%480, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %479, %0#1 : <i32>, <>
  }
}

