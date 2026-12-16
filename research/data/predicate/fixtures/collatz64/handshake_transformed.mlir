module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %13 = mux %15#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %33 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %35 = cmpi eq, %33, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %36 = shrsi %10#3, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %37 = shli %10#2, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %38 = addi %10#1, %37 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %39 = addi %38, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %40 = select %35[%36, %39] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %41:7 = fork [7] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %42 = trunci %41#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %44 = addi %14#3, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %45 = cmpi eq, %41#6, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %47 = andi %42, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %49 = cmpi eq, %47, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %50 = shrsi %41#5, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %51 = shli %41#4, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %52 = addi %41#3, %51 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %53 = addi %52, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %54 = select %49[%50, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %55:6 = fork [6] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %56 = trunci %55#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %58 = addi %14#2, %28 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %59 = cmpi eq, %55#5, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %60 = select %46#2[%41#2, %55#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %61 = select %46#1[%44, %58] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %62 = cmpi ne, %41#1, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %63 = andi %62, %59 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %64 = ori %46#0, %63 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %66 = andi %56, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %68 = cmpi eq, %66, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %69 = shrsi %55#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %70 = shli %55#2, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %71 = addi %55#1, %70 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %72 = addi %71, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %73 = select %68[%69, %72] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %74:6 = fork [6] %73 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %75 = trunci %74#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %76 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %77 = addi %14#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %78 = cmpi eq, %74#5, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %79 = select %65#3[%60, %74#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %80 = select %65#2[%61, %77] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %81 = xori %65#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %82 = andi %81, %78 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %83 = ori %65#0, %82 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %84:4 = fork [4] %83 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %85 = andi %75, %76 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %86 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %87 = cmpi eq, %85, %86 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %88 = shrsi %74#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %89 = shli %74#2, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %90 = addi %74#1, %89 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %91 = addi %90, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %92 = select %87[%88, %91] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %94 = addi %14#0, %32 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %95 = cmpi eq, %93#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %96 = select %84#3[%79, %93#0] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %97 = select %84#2[%80, %94] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %98 = xori %84#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %99 = andi %98, %95 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %100 = ori %84#0, %99 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %101#2, %97 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %101#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %101#0, %96 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %102 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %102, %0#1 : <i32>, <>
  }
}

