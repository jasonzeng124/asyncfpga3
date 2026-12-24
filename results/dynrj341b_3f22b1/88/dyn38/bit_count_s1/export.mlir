module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer30"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %8 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %10 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %12 = mux %20#0 [%8, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:4 = fork [4] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %20#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <>
    %result, %index = control_merge [%falseResult_1, %19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %29 = addi %15#3, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %32 = buffer %17#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %33 = addi %32, %31 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %34 = buffer %17#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %35 = andi %34, %33 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %38:5 = fork [5] %37 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %41 = cmpi eq, %38#4, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %43 = addi %15#2, %24 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %45 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %46 = addi %38#3, %45 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %47 = andi %38#2, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %51 = cmpi eq, %48#3, %50 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %52 = select %42#2[%29, %43] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %53 = select %42#1[%38#1, %48#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %54 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %55 = constant %54 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %56 = cmpi ne, %38#0, %55 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %57 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %59 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %60 = andi %59, %58 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %61 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %62 = ori %61, %60 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %64:4 = fork [4] %63 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %65 = addi %15#1, %26 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %66 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %67 = constant %66 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %68 = addi %48#1, %67 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %69 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %71 = andi %69, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %74 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %75 = constant %74 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %76 = cmpi eq, %73#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %77 = buffer %65, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %78 = select %64#3[%52, %77] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %79 = select %64#2[%53, %73#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %82 = xori %64#1, %81 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %83 = andi %82, %76 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %84 = ori %64#0, %83 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i1>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %88 = addi %15#0, %28 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %91 = addi %73#1, %90 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %92 = andi %73#0, %91 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %98 = cmpi eq, %95#1, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %99 = buffer %88, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %100 = select %87#3[%78, %99] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %101 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %103 = buffer %87#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i1>
    %104 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %105 = select %103[%102, %104] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %108 = xori %87#1, %107 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %109 = andi %108, %98 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %110 = ori %87#0, %109 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %111:3 = fork [3] %110 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %111#2, %100 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %112 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %111#1, %112 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %113 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %113, %105 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %114 = mux %index_11 [%9, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %114, %0#1 : <i32>, <>
  }
}

