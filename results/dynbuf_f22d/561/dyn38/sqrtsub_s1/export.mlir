module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %10 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %12 = mux %23#0 [%falseResult_3, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15 = mux %23#1 [%6, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:4 = fork [4] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %19 = mux %23#2 [%9, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %21 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %result, %index = control_merge [%falseResult_1, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %32 = subi %12, %20#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %36 = addi %20#3, %35 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %38 = addi %16#3, %25 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %39 = cmpi slt, %33#3, %37#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %41 = subi %33#2, %37#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %45 = addi %20#2, %44 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %49 = addi %16#2, %48 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %50 = cmpi slt, %42#2, %46#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %51 = select %40#3[%33#1, %42#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %52 = select %40#2[%37#1, %46#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53 = select %40#1[%38, %49] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %54 = cmpi sge, %33#0, %37#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %55 = andi %54, %50 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %56 = ori %40#0, %55 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %57:5 = fork [5] %56 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %58 = subi %42#0, %46#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %60 = addi %20#1, %27 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %62 = addi %16#1, %29 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %63 = cmpi slt, %59#2, %61#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %64 = select %57#4[%51, %59#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %65 = select %57#3[%52, %61#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %66 = select %57#2[%53, %62] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %69 = xori %57#1, %68 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %70 = andi %69, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %71 = ori %57#0, %70 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %72:5 = fork [5] %71 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %73 = subi %59#0, %61#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %75 = addi %20#0, %31 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %77 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %78 = constant %77 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %79 = addi %16#0, %78 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %80 = cmpi slt, %74#1, %76#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %81 = select %72#4[%64, %74#0] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %82 = select %72#3[%65, %76#0] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %83 = select %72#2[%66, %79] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %86 = xori %72#1, %85 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %87 = andi %86, %80 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %88 = ori %72#0, %87 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %89:4 = fork [4] %88 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %89#3, %83 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %89#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %89#1, %81 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %89#0, %82 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %90 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %90, %0#2 : <i32>, <>
  }
}

