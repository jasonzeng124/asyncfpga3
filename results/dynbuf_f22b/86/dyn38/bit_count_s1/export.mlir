module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer31"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer32"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %9 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %11 = mux %19#0 [%9, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %19#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %28 = addi %14#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %31 = addi %18#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %32 = andi %18#0, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %35:5 = fork [5] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %38 = cmpi eq, %35#4, %37 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %41:3 = fork [3] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %42 = addi %14#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %45 = addi %35#3, %44 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %46 = andi %35#2, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %52 = cmpi eq, %49#3, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %53 = select %41#2[%28, %42] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %54 = select %41#1[%35#1, %49#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %57 = buffer %35#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %58 = cmpi ne, %57, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %59 = andi %58, %52 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %60 = ori %41#0, %59 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %63:4 = fork [4] %62 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %64 = addi %14#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %67 = addi %49#1, %66 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %68 = andi %49#0, %67 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %74 = cmpi eq, %71#3, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %75 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i32>
    %77 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %78 = select %63#3[%76, %77] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %79 = select %63#2[%54, %71#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %82 = xori %63#1, %81 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %83 = andi %82, %74 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %84 = ori %63#0, %83 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %88 = buffer %14#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %89 = addi %88, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %90 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %91 = constant %90 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %92 = addi %71#1, %91 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %93 = andi %71#0, %92 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i64>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %97 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %98 = constant %97 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %99 = cmpi eq, %96#1, %98 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %100 = select %87#3[%78, %89] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %101 = select %87#2[%79, %96#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %102 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %103 = constant %102 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %104 = xori %87#1, %103 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %105 = andi %104, %99 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %106 = ori %87#0, %105 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i1>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %109:3 = fork [3] %108 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %110 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %109#2, %111 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %112 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %109#1, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %114 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %109#0, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %116 = buffer %index_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %117 = mux %116 [%10, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %117, %0#1 : <i32>, <>
  }
}

