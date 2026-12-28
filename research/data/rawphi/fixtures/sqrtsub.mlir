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
    %11 = mux %15#1 [%6, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %15#2 [%9, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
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
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %35 = addi %14#3, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %36:3 = fork [3] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %37 = addi %12#3, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %38 = cmpi slt, %34#2, %36#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %40 = subi %34#1, %36#1 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %42 = addi %14#2, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %44 = addi %12#2, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %45 = cmpi slt, %41#1, %43#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %46 = select %39#1[%37, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = cmpi sge, %34#0, %36#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %48 = andi %47, %45 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %49 = ori %39#0, %48 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %51 = subi %41#0, %43#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %53 = addi %14#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %55 = addi %12#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %56 = cmpi slt, %52#1, %54#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %57 = select %50#2[%46, %55] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %58 = xori %50#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %59 = andi %58, %56 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %60 = ori %50#0, %59 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %61:3 = fork [3] %60 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %62 = subi %52#0, %54#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %64 = addi %14#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %66 = addi %12#0, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %68 = cmpi slt, %63#1, %65#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = select %61#2[%57, %67#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %70 = xori %61#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %71 = andi %70, %68 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %72 = ori %61#0, %71 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %73:5 = fork [5] %72 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %73#4, %69 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %73#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %73#2, %63#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %73#1, %67#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %73#0, %65#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %74 = mux %index_17 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_16 {handshake.name = "sink6"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %74, %0#2 : <i32>, <>
  }
}

