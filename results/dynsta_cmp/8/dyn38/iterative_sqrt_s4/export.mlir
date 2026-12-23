module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %20#0 [%5#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = mux %20#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %16 = mux %20#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %23 = addi %15#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = shrsi %23, %22 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = cmpi eq, %26, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %28#4, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %28#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %28#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %28#0, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %31 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %41 = muli %36#2, %36#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %42 = cmpi slt, %41, %33#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %44 = addi %36#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %45 = addi %36#0, %38 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %46 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %48 = select %43#1[%44, %47] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %50 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %52 = select %43#0[%51, %45] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %54 = cmpi sgt, %49#1, %53#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %55#3, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %56 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_16, %falseResult_17 = cond_br %55#2, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %55#1, %33#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %55#0, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %58 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %69 = addi %63#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %70 = shrsi %69, %68 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %72 = muli %71#1, %71#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %73 = cmpi eq, %72, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %74:5 = fork [5] %73 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %74#4, %71#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %75 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_24, %falseResult_25 = cond_br %74#3, %76 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %74#2, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %74#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %74#0, %66#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %77 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %80 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i32>
    %82:4 = fork [4] %81 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %83 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %84 = constant %83 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %87 = muli %82#2, %82#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %88 = cmpi slt, %87, %79#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %90 = addi %82#1, %86 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %91 = addi %82#0, %84 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %92 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %94 = select %89#1[%90, %93] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %96 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %98 = select %89#0[%97, %91] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %100 = cmpi sgt, %95#1, %99#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %101#3, %99#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %102 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <>
    %trueResult_34, %falseResult_35 = cond_br %101#2, %103 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %101#1, %79#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %101#0, %95#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %104 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %107 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %110 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %114 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %115 = addi %109#1, %112#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %116 = shrsi %115, %114 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %118 = muli %117#1, %117#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %119 = cmpi eq, %118, %106#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %120:5 = fork [5] %119 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %120#4, %117#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %121 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <>
    %trueResult_42, %falseResult_43 = cond_br %120#3, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %120#2, %106#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %120#1, %109#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %120#0, %112#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %123 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %126 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %128:4 = fork [4] %127 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %129 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %130 = constant %129 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %131 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %132 = constant %131 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %133 = muli %128#2, %128#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %134 = cmpi slt, %133, %125#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %136 = addi %128#1, %132 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %137 = addi %128#0, %130 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %138 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %140 = select %135#1[%136, %139] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %142 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %144 = select %135#0[%143, %137] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %146 = cmpi sgt, %141#1, %145#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %147:4 = fork [4] %146 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %147#3, %145#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %148 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <>
    %trueResult_52, %falseResult_53 = cond_br %147#2, %149 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %147#1, %125#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %147#0, %141#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %150 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer54"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer55"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %153 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %156 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %159 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %160 = constant %159 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %161 = addi %155#1, %158#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %162 = shrsi %161, %160 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %164 = muli %163#1, %163#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %165 = cmpi eq, %164, %152#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %166:5 = fork [5] %165 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %166#4, %163#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %167 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <>
    %trueResult_60, %falseResult_61 = cond_br %166#3, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %166#2, %152#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %166#1, %155#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %166#0, %158#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %169 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer62"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer63"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %172 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <i32>
    %174:4 = fork [4] %173 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %175 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %176 = constant %175 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %177 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %178 = constant %177 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %179 = muli %174#2, %174#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %180 = cmpi slt, %179, %171#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %182 = addi %174#1, %178 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %183 = addi %174#0, %176 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %184 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer64"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer65"} : <i32>
    %186 = select %181#1[%182, %185] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %187:2 = fork [2] %186 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %188 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer66"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer67"} : <i32>
    %190 = select %181#0[%189, %183] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %191:2 = fork [2] %190 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %192 = cmpi sgt, %187#1, %191#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %193:4 = fork [4] %192 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %193#3, %191#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %194 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <>
    %trueResult_70, %falseResult_71 = cond_br %193#2, %195 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %193#1, %171#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %193#0, %187#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %196 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer72"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer73"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %199 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %202 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %205 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %206 = constant %205 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %207 = addi %201#1, %204#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %208 = shrsi %207, %206 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %209:3 = fork [3] %208 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %210 = muli %209#1, %209#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %211 = cmpi eq, %210, %198#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %212:5 = fork [5] %211 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %212#4, %209#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %213 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer79"} : <>
    %trueResult_78, %falseResult_79 = cond_br %212#3, %214 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %212#2, %198#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %212#1, %201#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %212#0, %204#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %215 = buffer %falseResult_81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i32>
    %217:2 = fork [2] %216 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %218 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <i32>
    %220:4 = fork [4] %219 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %221 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %222 = constant %221 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %223 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %224 = constant %223 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %225 = muli %220#2, %220#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %226 = cmpi slt, %225, %217#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %228 = addi %220#1, %224 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %229 = addi %220#0, %222 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %230 = buffer %falseResult_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i32>
    %232 = select %227#1[%228, %231] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %233:2 = fork [2] %232 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %234 = buffer %falseResult_85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <i32>
    %236 = select %227#0[%235, %229] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %237:2 = fork [2] %236 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %238 = cmpi sgt, %233#1, %237#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %239:4 = fork [4] %238 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %239#3, %237#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %240 = buffer %falseResult_79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <>
    %trueResult_88, %falseResult_89 = cond_br %239#2, %241 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %239#1, %217#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %239#0, %233#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %242 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer90"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer91"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %245 = buffer %falseResult_93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer92"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer93"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %248 = buffer %falseResult_87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer94"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer95"} : <i32>
    %250:2 = fork [2] %249 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %251 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %252 = constant %251 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %253 = addi %247#1, %250#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %254 = shrsi %253, %252 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %255:3 = fork [3] %254 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %256 = muli %255#1, %255#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %257 = cmpi eq, %256, %244#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %258:5 = fork [5] %257 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %258#4, %255#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %259 = buffer %falseResult_89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer96"} : <>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer97"} : <>
    %trueResult_96, %falseResult_97 = cond_br %258#3, %260 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %258#2, %244#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %258#1, %247#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %258#0, %250#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %261 = buffer %falseResult_99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer98"} : <i32>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer99"} : <i32>
    %263:2 = fork [2] %262 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %264 = buffer %falseResult_95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer104"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer105"} : <i32>
    %266:4 = fork [4] %265 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %267 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %268 = constant %267 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %269 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %270 = constant %269 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %271 = muli %266#2, %266#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %272 = cmpi slt, %271, %263#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %274 = addi %266#1, %270 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %275 = addi %266#0, %268 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %276 = buffer %falseResult_101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer100"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer101"} : <i32>
    %278 = select %273#1[%274, %277] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %279:2 = fork [2] %278 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %280 = buffer %falseResult_103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer102"} : <i32>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer103"} : <i32>
    %282 = select %273#0[%281, %275] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %283:2 = fork [2] %282 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %284 = cmpi sgt, %279#1, %283#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %285:4 = fork [4] %284 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %285#3, %283#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %286 = buffer %falseResult_97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer106"} : <>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer107"} : <>
    %trueResult_106, %falseResult_107 = cond_br %285#2, %287 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %285#1, %263#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %285#0, %279#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %288 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer108"} : <i32>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer109"} : <i32>
    %290:2 = fork [2] %289 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %291 = buffer %falseResult_111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer110"} : <i32>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer111"} : <i32>
    %293:2 = fork [2] %292 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %294 = buffer %falseResult_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer112"} : <i32>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer113"} : <i32>
    %296:2 = fork [2] %295 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %297 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %298 = constant %297 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %299 = addi %293#1, %296#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %300 = shrsi %299, %298 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %301:3 = fork [3] %300 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %302 = muli %301#1, %301#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %303 = cmpi eq, %302, %290#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %304:5 = fork [5] %303 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %304#4, %301#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %305 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer114"} : <>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer115"} : <>
    %trueResult_114, %falseResult_115 = cond_br %304#3, %306 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %304#2, %290#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %304#1, %293#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %304#0, %296#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %307 = buffer %falseResult_117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer116"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer117"} : <i32>
    %309:2 = fork [2] %308 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %310 = buffer %falseResult_113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer122"} : <i32>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer123"} : <i32>
    %312:4 = fork [4] %311 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %313 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %314 = constant %313 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %315 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %316 = constant %315 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %317 = muli %312#2, %312#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %318 = cmpi slt, %317, %309#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %319:2 = fork [2] %318 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %320 = addi %312#1, %316 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %321 = addi %312#0, %314 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %322 = buffer %falseResult_119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer118"} : <i32>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer119"} : <i32>
    %324 = select %319#1[%320, %323] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %325:2 = fork [2] %324 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %326 = buffer %falseResult_121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer120"} : <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer121"} : <i32>
    %328 = select %319#0[%327, %321] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %329:2 = fork [2] %328 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %330 = cmpi sgt, %325#1, %329#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %331:4 = fork [4] %330 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %331#3, %329#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %332 = buffer %falseResult_115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer124"} : <>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer125"} : <>
    %trueResult_124, %falseResult_125 = cond_br %331#2, %333 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %331#1, %309#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %331#0, %325#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %334 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer126"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer127"} : <i32>
    %336:2 = fork [2] %335 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %337 = buffer %falseResult_129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer128"} : <i32>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer129"} : <i32>
    %339:2 = fork [2] %338 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %340 = buffer %falseResult_123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer130"} : <i32>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer131"} : <i32>
    %342:2 = fork [2] %341 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %343 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %344 = constant %343 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %345 = addi %339#1, %342#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %346 = shrsi %345, %344 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %347:3 = fork [3] %346 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %348 = muli %347#1, %347#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %349 = cmpi eq, %348, %336#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %350:5 = fork [5] %349 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %350#4, %347#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %351 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer132"} : <>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer133"} : <>
    %trueResult_132, %falseResult_133 = cond_br %350#3, %352 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %350#2, %336#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %350#1, %339#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %350#0, %342#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %353 = buffer %falseResult_135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer134"} : <i32>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer135"} : <i32>
    %355:2 = fork [2] %354 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %356 = buffer %falseResult_131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer140"} : <i32>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer141"} : <i32>
    %358:4 = fork [4] %357 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %359 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %360 = constant %359 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %361 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %362 = constant %361 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %363 = muli %358#2, %358#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %364 = cmpi slt, %363, %355#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %365:2 = fork [2] %364 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %366 = addi %358#1, %362 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %367 = addi %358#0, %360 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %368 = buffer %falseResult_137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer136"} : <i32>
    %369 = buffer %368, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer137"} : <i32>
    %370 = select %365#1[%366, %369] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %371:2 = fork [2] %370 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %372 = buffer %falseResult_139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer138"} : <i32>
    %373 = buffer %372, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer139"} : <i32>
    %374 = select %365#0[%373, %367] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %375:2 = fork [2] %374 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %376 = cmpi sgt, %371#1, %375#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %377:4 = fork [4] %376 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %377#3, %375#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %378 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer142"} : <>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer143"} : <>
    %trueResult_142, %falseResult_143 = cond_br %377#2, %379 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %377#1, %371#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %377#0, %355#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %380 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    %381 = buffer %result_148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer146"} : <>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer147"} : <>
    sink %382 {handshake.name = "sink56"} : <>
    %383 = buffer %380, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 17 : ui32, handshake.name = "buffer144"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 17 : ui32, handshake.name = "buffer145"} : <i32>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %384, %0#1 : <i32>, <>
  }
}

