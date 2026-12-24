module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = mux %22#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %22#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = mux %22#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %27 = andi %17, %26 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %30 = cmpi eq, %27, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %31 = muli %21#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = select %30[%21#0, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %34 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %38 = shrsi %16#1, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %43 = cmpi sgt, %39#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %47 = andi %40, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %50 = cmpi eq, %47, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %51 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %52 = select %50[%33#1, %51] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %54 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %58 = shrsi %39#2, %57 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %63 = cmpi sgt, %59#3, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %64 = select %44#3[%53#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %65 = select %44#2[%55#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %66 = select %44#1[%59#2, %39#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %67 = andi %44#0, %63 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %68:4 = fork [4] %67 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %71 = andi %60, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %74 = cmpi eq, %71, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %75 = muli %53#1, %55#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %76 = select %74[%53#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %77:3 = fork [3] %76 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %78 = muli %55#0, %55#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %82 = shrsi %59#1, %81 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %84 = trunci %83#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %85 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %86 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %87 = constant %86 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %88 = cmpi sgt, %83#3, %87 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %89 = select %68#3[%77#2, %64] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %90 = select %68#2[%79#3, %65] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %91 = select %68#1[%83#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %92 = andi %68#0, %88 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %94 = andi %84, %85 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %95 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %96 = cmpi eq, %94, %95 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %97 = muli %77#1, %79#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %98 = select %96[%77#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %99 = muli %79#0, %79#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %100 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %101 = constant %100 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %102 = shrsi %83#1, %101 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %106 = cmpi sgt, %103#1, %105 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %107 = select %93#3[%98, %89] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %108 = select %93#2[%99, %90] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %109 = select %93#1[%103#0, %91] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %110 = andi %93#0, %106 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %111#3, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %111#2, %109 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %111#1, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %112 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %111#0, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %114 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %115 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer10"} : <>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer11"} : <>
    sink %116 {handshake.name = "sink4"} : <>
    %117 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %118, %0#1 : <i32>, <>
  }
}

