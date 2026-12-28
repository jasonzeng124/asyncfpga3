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
    %9 = mux %14#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = mux %14#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 4 : i32} : <>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %28 = cmpi eq, %26, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %29 = shrsi %10#3, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %30 = shli %10#2, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %31 = addi %10#1, %30 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %32 = addi %31, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %33 = select %28[%29, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %35 = trunci %34#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %37 = cmpi eq, %34#5, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %38 = andi %35, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %40 = cmpi eq, %38, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %41 = shrsi %34#4, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %42 = shli %34#3, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %43 = addi %34#2, %42 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %44 = addi %43, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %45 = select %40[%41, %44] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %46:5 = fork [5] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %49 = cmpi eq, %46#4, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %50 = cmpi ne, %34#1, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %51 = andi %50, %49 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %52 = ori %37, %51 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %54 = andi %47, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %56 = cmpi eq, %54, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %57 = shrsi %46#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %58 = shli %46#2, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %59 = addi %46#1, %58 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %60 = addi %59, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %61 = select %56[%57, %60] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %62:5 = fork [5] %61 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %63 = trunci %62#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %64 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %65 = cmpi eq, %62#4, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %66 = xori %53#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %67 = andi %66, %65 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %68 = ori %53#0, %67 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %70 = andi %63, %64 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %71 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = false} : <>, <i1>
    %72 = cmpi eq, %70, %71 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %73 = shrsi %62#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %74 = shli %62#2, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %75 = addi %62#1, %74 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %76 = addi %75, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %77 = select %72[%73, %76] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %79 = addi %13, %25 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %80 = cmpi eq, %78#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %81 = xori %69#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %82 = andi %81, %80 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %83 = ori %69#0, %82 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %84#2, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %84#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %84#0, %78#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %85 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %85, %0#1 : <i32>, <>
  }
}

