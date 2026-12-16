module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:6 = fork [6] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%25, %addressResult, %dataResult, %addressResult_10, %dataResult_11) %result_28 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %2 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %4 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:6 = fork [6] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %12 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %13 = extui %12 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i5>
    %trueResult_2, %falseResult_3 = cond_br %5#5, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %5#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %5#2, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink3"} : <i1>
    %14 = mux %23#1 [%10#0, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %15:5 = fork [5] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %16 = mux %23#0 [%13, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %17:3 = fork [3] %16 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i5>
    %18 = mux %23#2 [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %20 = mux %23#3 [%10#1, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %23#4 [%trueResult_4, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %24:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <>
    %25 = constant %24#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 5 : i32} : <>, <i32>
    %41 = shli %19#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %42 = xori %19#0, %41 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %43 = addi %42, %15#4 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %44:5 = fork [5] %43 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %addressResult, %dataResult = store[%17#1] %44#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i5>, <i32>, <i5>, <i32>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 7 : i5} : <>, <i5>
    %46 = addi %17#0, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i5>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = -1 : i5} : <>, <i5>
    %48 = andi %46, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i5>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i5>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 3 : i32} : <>, <i32>
    %50 = shrsi %44#4, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %51 = addi %20, %50 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %53 = addi %15#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %55 = cmpi slt, %54#1, %22#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 5 : i32} : <>, <i32>
    %57 = shli %44#3, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %58 = xori %44#2, %57 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %59 = addi %58, %54#0 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %61 = select %56#0[%49#1, %17#2] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i5>
    %62 = select %56#2[%60#2, %44#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %addressResult_10, %dataResult_11 = store[%61] %62 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i5>, <i32>, <i5>, <i32>
    %63 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i5} : <>, <i5>
    %64 = addi %49#0, %63 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i5>
    %65 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i5} : <>, <i5>
    %66 = andi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i5>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 3 : i32} : <>, <i32>
    %67 = shrsi %60#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %68 = addi %52#1, %67 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = 2 : i32} : <>, <i32>
    %69 = addi %15#2, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = 2 : i32} : <>, <i32>
    %70 = addi %15#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %72 = cmpi slt, %71#1, %22#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %73 = cmpi sgt, %71#0, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %74 = andi %72, %73 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %75:8 = fork [8] %74 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %75#7, %69 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %75#0, %66 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_15 {handshake.name = "sink5"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %75#6, %60#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink6"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %75#5, %68 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %75#4, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %75#3, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %75#2, %52#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %75#1, %56#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink9"} : <i1>
    %76 = mux %79#0 [%8#0, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %79#1 [%8#1, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = mux %79#2 [%falseResult_9, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%falseResult_7, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %79:3 = fork [3] %index_29 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %80 = select %78[%77, %76] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %80, %memEnd, %0#2 : <i32>, <>, <>
  }
}

