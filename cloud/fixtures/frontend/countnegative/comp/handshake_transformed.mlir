module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%99, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36, %addressResult_37, %dataResult_38, %addressResult_39, %dataResult_40) %98#5 {connectedBlocks = [4 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %98#4 {connectedBlocks = [2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i9>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %6 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i5>
    %7 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %8 = mux %14#1 [%5#0, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %14#2 [%5#1, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %14#0 [%6, %trueResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %12 = mux %14#3 [%5#2, %trueResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %14#4 [%5#3, %trueResult_27] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%7, %trueResult_29]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i32>
    %17 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %18 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %19 = br %18 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i1>
    %20 = extui %19 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i5>
    %21 = br %12 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %22 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %23 = br %11#1 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i5>
    %24 = br %11#0 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i5>
    %25 = br %15#1 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <>
    %26 = mux %44#3 [%16, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = mux %44#4 [%17, %trueResult_3] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %30 = mux %44#2 [%20, %trueResult_5] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i5>
    %32 = extui %31#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i5> to <i9>
    %33 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i5> to <i6>
    %34 = constant %47#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %35 = mux %44#5 [%21, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %37 = mux %44#6 [%22, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = mux %44#1 [%23, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = mux %44#0 [%24, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %42 = extui %41#1 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i5> to <i64>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %result_1, %index_2 = control_merge [%25, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %44:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %48 = constant %47#1 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %56 = shli %43#0, %55 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %57 = trunci %56 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %58 = shli %43#1, %53 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %59 = trunci %58 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %60 = addi %57, %59 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %61 = addi %60, %32 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%61] %outputs {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %62:3 = fork [3] %dataResult {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %63 = cmpi sgt, %62#0, %51 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %65 = addi %36#1, %62#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %66 = addi %29#1, %49#1 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %67 = addi %38#1, %62#2 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %68 = addi %27#1, %49#0 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %69 = select %64#3[%38#0, %67] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %70 = select %64#2[%65, %36#0] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %71 = select %64#1[%66, %29#0] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %72 = select %64#0[%27#0, %68] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %73 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i6>
    %75 = trunci %74#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %76 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %77 = cmpi ult, %74#1, %76 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i6>
    %78:8 = fork [8] %77 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult, %falseResult = cond_br %78#3, %72 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_3, %falseResult_4 = cond_br %78#4, %71 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_5, %falseResult_6 = cond_br %78#0, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_6 {handshake.name = "sink0"} : <i5>
    %trueResult_7, %falseResult_8 = cond_br %78#5, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %78#6, %69 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %78#2, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %78#1, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_14 {handshake.name = "sink1"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %78#7, %result_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %79 = merge %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %80 = merge %falseResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %81 = merge %falseResult_4 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %82 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %83 = merge %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i5>
    %84 = extui %83 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i5> to <i6>
    %85 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %result_17, %index_18 = control_merge [%falseResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_18 {handshake.name = "sink2"} : <i1>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %88 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i6>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i6>
    %90 = trunci %89#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i6> to <i5>
    %91 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %92 = cmpi ult, %89#1, %91 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i6>
    %93:6 = fork [6] %92 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %93#1, %82 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %93#2, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %93#0, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    sink %falseResult_24 {handshake.name = "sink3"} : <i5>
    %trueResult_25, %falseResult_26 = cond_br %93#3, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %93#4, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_29, %falseResult_30 = cond_br %93#5, %result_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %94 = merge %falseResult_28 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %95 = merge %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %96 = merge %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %97 = merge %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_31, %index_32 = control_merge [%falseResult_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_32 {handshake.name = "sink4"} : <i1>
    %98:7 = fork [7] %result_31 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %99 = constant %98#6 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %100 = constant %98#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_33, %dataResult_34 = store[%100] %95 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %101 = constant %98#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_35, %dataResult_36 = store[%101] %96 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %102 = constant %98#3 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -2 : i2} : <>, <i2>
    %addressResult_37, %dataResult_38 = store[%102] %94 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %103 = constant %98#2 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %addressResult_39, %dataResult_40 = store[%103] %97 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

