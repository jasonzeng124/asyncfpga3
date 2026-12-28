module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = mux %15#1 [%7, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 3 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %31 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %33 = cmpi eq, %31, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs2_17s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %cs2_17c = constant %cs2_17s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %34 = shrsi %10#3, %cs2_17c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %35 = shli %10#2, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %36 = addi %10#1, %35 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %37 = addi %36, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %38 = select %33[%34, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39:6 = fork [6] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %42 = addi %14#3, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %43 = cmpi eq, %39#5, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %45 = andi %40, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %47 = cmpi eq, %45, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %48 = shrsi %39#4, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %49 = shli %39#3, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %50 = addi %39#2, %49 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %51 = addi %50, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %52 = select %47[%48, %51] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:5 = fork [5] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %56 = addi %14#2, %28 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %57 = cmpi eq, %53#4, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %58 = select %44#1[%42, %56] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %59 = cmpi ne, %39#1, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %60 = andi %59, %57 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %61 = ori %44#0, %60 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %62:3 = fork [3] %61 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %63 = andi %54, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %65 = cmpi eq, %63, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %66 = shrsi %53#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %67 = shli %53#2, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %68 = addi %53#1, %67 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %69 = addi %68, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %70 = select %65[%66, %69] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %71:5 = fork [5] %70 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %73 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = true} : <>, <i1>
    %74 = addi %14#1, %20 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %75 = cmpi eq, %71#4, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %76 = select %62#2[%58, %74] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %77 = xori %62#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %78 = andi %77, %75 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %79 = ori %62#0, %78 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %80:3 = fork [3] %79 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %81 = andi %72, %73 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %82 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = false} : <>, <i1>
    %83 = cmpi eq, %81, %82 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %84 = shrsi %71#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %85 = shli %71#2, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %86 = addi %71#1, %85 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %87 = addi %86, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %88 = select %83[%84, %87] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %90 = addi %14#0, %30 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %92 = cmpi eq, %89#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %93 = select %80#2[%76, %91#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %94 = xori %80#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %95 = andi %94, %92 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %96 = ori %80#0, %95 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %97#3, %93 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %97#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %97#1, %89#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %97#0, %91#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink3"} : <i32>
    %98 = mux %index_13 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_12 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %98, %0#1 : <i32>, <>
  }
}

