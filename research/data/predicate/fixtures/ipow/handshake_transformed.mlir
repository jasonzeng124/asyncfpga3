module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = mux %17#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %17#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = mux %17#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %13, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %28 = cmpi eq, %26, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = muli %16#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = select %28[%16#0, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %32 = muli %10#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %34 = shrsi %12#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %36 = trunci %35#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %38 = cmpi sgt, %35#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %40 = andi %36, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %42 = cmpi eq, %40, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %43 = muli %31#2, %33#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = select %42[%31#1, %43] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %46 = muli %33#1, %33#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %48 = shrsi %35#2, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %52 = cmpi sgt, %49#3, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %53 = select %39#3[%45#2, %31#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %54 = select %39#2[%47#3, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %55 = select %39#1[%49#2, %35#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %56 = andi %39#0, %52 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %58 = andi %50, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %60 = cmpi eq, %58, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %61 = muli %45#1, %47#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %62 = select %60[%45#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %64 = muli %47#0, %47#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %66 = shrsi %49#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %69 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %70 = cmpi sgt, %67#3, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %71 = select %57#3[%63#2, %53] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %72 = select %57#2[%65#3, %54] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %73 = select %57#1[%67#2, %55] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %74 = andi %57#0, %70 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %75:4 = fork [4] %74 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %76 = andi %68, %69 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %77 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %78 = cmpi eq, %76, %77 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %79 = muli %63#1, %65#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %80 = select %78[%63#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %81 = muli %65#0, %65#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %82 = shrsi %67#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %84 = cmpi sgt, %83#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %85 = select %75#3[%80, %71] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %86 = select %75#2[%81, %72] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %87 = select %75#1[%83#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %88 = andi %75#0, %84 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %89:4 = fork [4] %88 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %89#3, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %89#2, %87 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %89#1, %85 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %89#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %90 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %90, %0#1 : <i32>, <>
  }
}

