module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 10 : ui32, 11 : ui32, 12 : ui32, 13 : ui32, 14 : ui32, 15 : ui32, 16 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer151"} : <i1>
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
    %21 = buffer %falseResult_143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer149"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer150"} : <>
    %result, %index = control_merge [%falseResult_1, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %26 = addi %16#1, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = shrsi %26, %25 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %30 = muli %29#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %31 = cmpi eq, %30, %20#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %34:5 = fork [5] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %34#4, %29#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %34#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %34#2, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %34#1, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#0, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %35 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %38 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %45 = buffer %40#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = muli %40#2, %45 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %47 = cmpi slt, %46, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %49 = addi %40#1, %44 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %50 = addi %40#0, %42 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %51 = select %48#1[%49, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %53 = select %48#0[%falseResult_11, %50] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %57 = cmpi sgt, %52#1, %56#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %60:4 = fork [4] %59 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %60#3, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %61 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_16, %falseResult_17 = cond_br %60#2, %62 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %60#1, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %60#0, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %63:2 = fork [2] %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %64 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %67 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %71 = addi %66#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %74 = shrsi %73, %70 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %76 = muli %75#1, %75#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %77 = cmpi eq, %76, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %80:5 = fork [5] %79 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %80#4, %75#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %80#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %80#2, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %80#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %81 = buffer %68#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %80#0, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %82 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %85 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %89 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %90 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %91 = constant %90 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %92 = muli %87#2, %87#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %93 = cmpi slt, %92, %84#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %95 = addi %87#1, %91 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %96 = addi %87#0, %89 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %97 = select %94#1[%95, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %101 = select %94#0[%falseResult_31, %96] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %102:2 = fork [2] %101 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %103 = cmpi sgt, %100#1, %102#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i1>
    %106:4 = fork [4] %105 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %107 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %106#3, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %106#2, %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %106#1, %84#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %106#0, %100#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %109 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %112:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %113:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %114 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %117 = buffer %112#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %119 = addi %118, %113#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %120 = shrsi %119, %116 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %123 = muli %122#1, %122#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %124 = cmpi eq, %123, %111#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i1>
    %126:5 = fork [5] %125 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %126#4, %122#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %126#3, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %126#2, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %126#1, %112#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %126#0, %113#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %127 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %128:2 = fork [2] %127 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %129 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %131:4 = fork [4] %130 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %132 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %133 = constant %132 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %134 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %135 = constant %134 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %136 = muli %131#2, %131#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %137 = cmpi slt, %136, %128#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %139 = addi %131#1, %135 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %140 = addi %131#0, %133 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %141 = select %138#1[%139, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %145 = select %138#0[%falseResult_49, %140] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %149 = cmpi sgt, %144#1, %148#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %150:4 = fork [4] %149 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %150#3, %148#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %150#2, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %150#1, %128#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %150#0, %144#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %151 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer54"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer55"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %154:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %155 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %158 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer52"} : <>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer53"} : <>
    %160 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %161 = constant %160 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %162 = addi %154#1, %157#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %163 = shrsi %162, %161 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <i32>
    %166:3 = fork [3] %165 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %167 = muli %166#1, %166#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %168 = cmpi eq, %167, %153#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i1>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i1>
    %171:5 = fork [5] %170 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %171#4, %166#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %171#3, %159 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %171#2, %153#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %172 = buffer %154#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %171#1, %173 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %171#0, %157#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %174:2 = fork [2] %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %175 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer64"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer65"} : <i32>
    %177:4 = fork [4] %176 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %178 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %179 = constant %178 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %180 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %181 = constant %180 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %182 = muli %177#2, %177#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %183 = cmpi slt, %182, %174#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %184:2 = fork [2] %183 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %185 = addi %177#1, %181 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %186 = addi %177#0, %179 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %187 = select %184#1[%185, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer67"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %190 = select %184#0[%falseResult_67, %186] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <i32>
    %193:2 = fork [2] %192 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %194 = buffer %189#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i32>
    %195 = cmpi sgt, %194, %193#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %196:4 = fork [4] %195 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %196#3, %193#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %196#2, %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %197 = buffer %174#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer66"} : <i32>
    %198 = buffer %196#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %198, %197 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %196#0, %189#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %199 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %201 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer72"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer73"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %204 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %207 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %208 = constant %207 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %209 = addi %203#1, %206#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer79"} : <i32>
    %212 = shrsi %211, %208 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %213:3 = fork [3] %212 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %214 = muli %213#1, %213#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %215 = cmpi eq, %214, %200#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer80"} : <i1>
    %217:5 = fork [5] %216 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %217#4, %213#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %218 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <>
    %trueResult_78, %falseResult_79 = cond_br %217#3, %218 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %217#2, %200#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %217#1, %203#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %217#0, %206#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %219 = buffer %falseResult_81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %222 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i32>
    %224:4 = fork [4] %223 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %225 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %226 = constant %225 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %227 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %228 = constant %227 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %229 = muli %224#2, %224#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %230 = cmpi slt, %229, %221#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %232 = addi %224#1, %228 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %233 = addi %224#0, %226 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %234 = select %231#1[%232, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %238 = select %231#0[%falseResult_85, %233] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <i32>
    %241:2 = fork [2] %240 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %242 = cmpi sgt, %237#1, %241#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %243:4 = fork [4] %242 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %243#3, %241#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %244 = buffer %falseResult_79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <>
    %trueResult_88, %falseResult_89 = cond_br %243#2, %244 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %245 = buffer %243#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer90"} : <i1>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_90, %falseResult_91 = cond_br %246, %221#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %243#0, %237#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %247:2 = fork [2] %falseResult_91 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %248:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %249 = buffer %falseResult_87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer94"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer95"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %252 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %253 = constant %252 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %254 = addi %248#1, %251#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %255 = shrsi %254, %253 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer98"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer99"} : <i32>
    %258:3 = fork [3] %257 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %259 = muli %258#1, %258#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %260 = cmpi eq, %259, %247#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer101"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer102"} : <i1>
    %263:5 = fork [5] %262 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %264 = buffer %258#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer100"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %263#4, %264 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %265 = buffer %falseResult_89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer96"} : <>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer97"} : <>
    %trueResult_96, %falseResult_97 = cond_br %263#3, %266 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %267 = buffer %247#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer92"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer93"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %263#2, %268 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %263#1, %248#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %263#0, %251#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %269:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %270 = buffer %falseResult_101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer103"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer104"} : <i32>
    %272 = buffer %falseResult_95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer106"} : <i32>
    %273:4 = fork [4] %272 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %274 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %275 = constant %274 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %276 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %277 = constant %276 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %278 = muli %273#2, %273#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %279 = buffer %269#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer105"} : <i32>
    %280 = cmpi slt, %278, %279 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %281:2 = fork [2] %280 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %282 = addi %273#1, %277 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %283 = addi %273#0, %275 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %284 = select %281#1[%282, %271] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer107"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer108"} : <i32>
    %287:2 = fork [2] %286 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %288 = select %281#0[%falseResult_103, %283] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer109"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer110"} : <i32>
    %291:2 = fork [2] %290 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %292 = cmpi sgt, %287#1, %291#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %293:4 = fork [4] %292 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %294 = buffer %293#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer113"} : <i1>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer114"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %295, %291#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %293#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %293#1, %269#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %296 = buffer %293#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer111"} : <i1>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer112"} : <i1>
    %trueResult_110, %falseResult_111 = cond_br %297, %287#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %298 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer116"} : <i32>
    %299:2 = fork [2] %298 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %300 = buffer %falseResult_111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer118"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer119"} : <i32>
    %302:2 = fork [2] %301 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %303:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %304 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer115"} : <>
    %305 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %306 = constant %305 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %307 = addi %302#1, %303#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %308 = shrsi %307, %306 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer120"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer121"} : <i32>
    %311:3 = fork [3] %310 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %312 = muli %311#1, %311#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %313 = buffer %299#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer117"} : <i32>
    %314 = cmpi eq, %312, %313 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %315:5 = fork [5] %314 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %315#4, %311#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %315#3, %304 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %315#2, %299#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %315#1, %302#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %315#0, %303#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %316 = buffer %falseResult_117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer123"} : <i32>
    %317:2 = fork [2] %316 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %318 = buffer %falseResult_113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer122"} : <i32>
    %319:4 = fork [4] %318 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %320 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %321 = constant %320 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %322 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %323 = constant %322 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %324 = muli %319#2, %319#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %325 = buffer %317#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer124"} : <i32>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer125"} : <i32>
    %327 = cmpi slt, %324, %326 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %328:2 = fork [2] %327 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %329 = addi %319#1, %323 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %330 = addi %319#0, %321 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %331 = select %328#1[%329, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer126"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer127"} : <i32>
    %334:2 = fork [2] %333 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %335 = select %328#0[%falseResult_121, %330] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer128"} : <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer129"} : <i32>
    %338:2 = fork [2] %337 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %339 = cmpi sgt, %334#1, %338#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %340:4 = fork [4] %339 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %341 = buffer %340#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer130"} : <i1>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer131"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %342, %338#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %340#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %340#1, %317#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %340#0, %334#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %343 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer134"} : <i32>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer135"} : <i32>
    %345:2 = fork [2] %344 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %346 = buffer %falseResult_129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer137"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer138"} : <i32>
    %348:2 = fork [2] %347 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %349:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %350 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer132"} : <>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer133"} : <>
    %352 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %353 = constant %352 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %354 = addi %348#1, %349#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %355 = shrsi %354, %353 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer139"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer140"} : <i32>
    %358:3 = fork [3] %357 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %359 = muli %358#1, %358#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %360 = cmpi eq, %359, %345#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer141"} : <i1>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer142"} : <i1>
    %363:5 = fork [5] %362 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %363#4, %358#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %363#3, %351 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %364 = buffer %345#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer136"} : <i32>
    %trueResult_134, %falseResult_135 = cond_br %363#2, %364 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %363#1, %348#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %363#0, %349#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %365:2 = fork [2] %falseResult_135 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %366 = buffer %falseResult_131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer143"} : <i32>
    %367 = buffer %366, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer144"} : <i32>
    %368:4 = fork [4] %367 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %369 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %370 = constant %369 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %371 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %372 = constant %371 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %373 = muli %368#2, %368#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %374 = cmpi slt, %373, %365#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %375:2 = fork [2] %374 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %376 = addi %368#1, %372 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %377 = addi %368#0, %370 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %378 = select %375#1[%376, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer145"} : <i32>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer146"} : <i32>
    %381:2 = fork [2] %380 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %382 = select %375#0[%falseResult_139, %377] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer147"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer148"} : <i32>
    %385:2 = fork [2] %384 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %386 = cmpi sgt, %381#1, %385#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %387:4 = fork [4] %386 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %387#3, %385#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %387#2, %falseResult_133 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %387#1, %381#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %387#0, %365#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %388 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %388, %0#1 : <i32>, <>
  }
}

