module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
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
    %10 = mux %15#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %15#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %15#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14:5 = fork [5] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %33 = subi %10, %14#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %35 = addi %14#3, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %37 = addi %12#3, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %38 = cmpi slt, %34#3, %36#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %40 = subi %34#2, %36#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %41:3 = fork [3] %40 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %42 = addi %14#2, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %44 = addi %12#2, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %45 = cmpi slt, %41#2, %43#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %46 = select %39#3[%34#1, %41#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = select %39#2[%36#1, %43#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %48 = select %39#1[%37, %44] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %49 = cmpi sge, %34#0, %36#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %50 = andi %49, %45 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %51 = ori %39#0, %50 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %52:5 = fork [5] %51 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %53 = subi %41#0, %43#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %55 = addi %14#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %57 = addi %12#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %58 = cmpi slt, %54#2, %56#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %59 = select %52#4[%46, %54#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %60 = select %52#3[%47, %56#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %61 = select %52#2[%48, %57] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %62 = xori %52#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %63 = andi %62, %58 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %64 = ori %52#0, %63 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %65:5 = fork [5] %64 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %66 = subi %54#0, %56#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %68 = addi %14#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %70 = addi %12#0, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %71 = cmpi slt, %67#1, %69#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %72 = select %65#4[%59, %67#0] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %73 = select %65#3[%60, %69#0] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %74 = select %65#2[%61, %70] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %75 = xori %65#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %76 = andi %75, %71 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %77 = ori %65#0, %76 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %78:4 = fork [4] %77 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %78#3, %74 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %78#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %78#1, %72 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %78#0, %73 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %79 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %79, %0#2 : <i32>, <>
  }
}

