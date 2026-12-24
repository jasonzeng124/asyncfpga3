module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %20#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %20#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = mux %20#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %25 = andi %16, %24 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %28 = cmpi eq, %25, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = muli %19#1, %11#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %31 = select %28[%30, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %33 = muli %11#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %37 = shrsi %15#1, %36 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %39 = trunci %38#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %42 = cmpi sgt, %38#3, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %46 = andi %39, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %49 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %50 = cmpi eq, %49, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %51 = muli %32#2, %34#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %52 = select %50[%32#1, %51] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %54 = muli %34#1, %34#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %58 = shrsi %38#2, %57 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %63 = cmpi sgt, %59#3, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %64 = select %43#3[%53#2, %32#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %65 = select %43#2[%55#3, %34#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %66 = select %43#1[%59#2, %38#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %67 = andi %43#0, %63 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %68:4 = fork [4] %67 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %71 = buffer %60, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %72 = andi %71, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %73 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %74 = constant %73 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %75 = cmpi eq, %72, %74 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %76 = muli %53#1, %55#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %77 = select %75[%53#0, %76] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %78:3 = fork [3] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %79 = muli %55#0, %55#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %80:4 = fork [4] %79 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %81 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %82 = constant %81 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %83 = shrsi %59#1, %82 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %85 = trunci %84#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %86 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %87 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %88 = constant %87 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %89 = cmpi sgt, %84#3, %88 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %90 = select %68#3[%78#2, %64] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %91 = select %68#2[%80#3, %65] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %92 = select %68#1[%84#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %93 = andi %68#0, %89 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %95 = andi %85, %86 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %96 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %97 = cmpi eq, %95, %96 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %98 = muli %78#1, %80#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %99 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %100 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %101 = select %100[%78#0, %98] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %102 = muli %80#0, %80#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %103 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %104 = constant %103 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %105 = shrsi %84#1, %104 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %107 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %108 = constant %107 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %109 = cmpi sgt, %106#1, %108 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %110 = select %94#3[%101, %90] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %111 = select %94#2[%102, %91] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %112 = select %94#1[%106#0, %92] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %113 = andi %94#0, %109 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %114:4 = fork [4] %113 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %114#3, %111 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %114#2, %112 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %114#1, %110 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %115 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_12, %falseResult_13 = cond_br %114#0, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %116 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %116, %0#1 : <i32>, <>
  }
}

