module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %13#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %13#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %31 = addi %10#3, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %32 = addi %12#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %33 = andi %12#0, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %34:5 = fork [5] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %35 = cmpi eq, %34#4, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %36:3 = fork [3] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %37 = addi %10#2, %26 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %38 = addi %34#3, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %39 = andi %34#2, %38 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %40:4 = fork [4] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %41 = cmpi eq, %40#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %42 = select %36#2[%31, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %43 = select %36#1[%34#1, %40#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %44 = cmpi ne, %34#0, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %45 = andi %44, %41 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %46 = ori %36#0, %45 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %48 = addi %10#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %49 = addi %40#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %50 = andi %40#0, %49 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %52 = cmpi eq, %51#3, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %53 = select %47#3[%42, %48] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %54 = select %47#2[%43, %51#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %55 = xori %47#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %56 = andi %55, %52 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %57 = ori %47#0, %56 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %58:4 = fork [4] %57 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %59 = addi %10#0, %30 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %60 = addi %51#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %61 = andi %51#0, %60 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %63 = cmpi eq, %62#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %64 = select %58#3[%53, %59] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %65 = select %58#2[%54, %62#0] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %66 = xori %58#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %67 = andi %66, %63 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %68 = ori %58#0, %67 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %69#2, %64 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %69#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %69#0, %65 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %70 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %70, %0#1 : <i32>, <>
  }
}

