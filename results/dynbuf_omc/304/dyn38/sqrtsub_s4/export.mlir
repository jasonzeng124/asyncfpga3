module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %9 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %10 = mux %19#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %19#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %19#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %28 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %30 = subi %29, %18#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %34 = addi %18#3, %33 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %36 = addi %14#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %37 = cmpi slt, %31#3, %35#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %39 = subi %31#2, %35#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %43 = addi %18#2, %42 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %47 = addi %14#2, %46 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %48 = cmpi slt, %40#2, %44#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %49 = select %38#3[%31#1, %40#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %50 = select %38#2[%35#1, %44#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %51 = select %38#1[%36, %47] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %52 = cmpi sge, %31#0, %35#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %53 = andi %52, %48 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %54 = ori %38#0, %53 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %55:5 = fork [5] %54 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %56 = subi %40#0, %44#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %58 = addi %18#1, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %60 = addi %14#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %61 = cmpi slt, %57#2, %59#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %62 = select %55#4[%49, %57#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %63 = select %55#3[%50, %59#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %64 = select %55#2[%51, %60] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %65 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %66 = constant %65 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %67 = xori %55#1, %66 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %68 = andi %67, %61 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %69 = ori %55#0, %68 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %70:5 = fork [5] %69 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %71 = subi %57#0, %59#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %73 = addi %18#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %75 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %76 = constant %75 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %77 = addi %14#0, %76 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %78 = cmpi slt, %72#1, %74#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %79 = select %70#4[%62, %72#0] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %80 = select %70#3[%63, %74#0] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %81 = select %70#2[%64, %77] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %82 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %83 = constant %82 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %84 = xori %70#1, %83 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %85 = andi %84, %78 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %86 = ori %70#0, %85 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %87:4 = fork [4] %86 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %87#3, %81 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %88 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_8, %falseResult_9 = cond_br %87#2, %89 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %87#1, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %87#0, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %90 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %91 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer10"} : <>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer11"} : <>
    sink %92 {handshake.name = "sink4"} : <>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %94, %0#2 : <i32>, <>
  }
}

