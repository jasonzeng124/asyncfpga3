module {
  handshake.func @gather(%arg0: memref<32xi32>, %arg1: memref<32xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "n", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:4 = fork [4] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs:3, %memEnd = mem_controller[%arg1 : memref<32xi32>] %arg4 (%addressResult, %addressResult_20, %addressResult_46) %98#1 {connectedBlocks = [3 : i32, 5 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i5>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:3, %memEnd_1 = mem_controller[%arg0 : memref<32xi32>] %arg3 (%addressResult_18, %addressResult_22, %addressResult_48) %98#0 {connectedBlocks = [3 : i32, 5 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i5>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %7 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = constant %10#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 31 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %18 = addi %7, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %20 = cmpi ult, %19#1, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = select %20[%19#0, %15#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %23 = addi %22#1, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %25 = trunci %24#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %26 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %27 = andi %25, %26 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %28 = cmpi ult, %22#0, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %30 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink3"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %32:3 = fork [3] %31 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %29#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %29#2, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %33 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %34 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink5"} : <i1>
    %37:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <>
    %38 = subi %33, %36 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %39 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %40 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %43 = br %35#0 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %44 = br %38 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %45 = br %37#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <>
    %46 = mux %55#1 [%42#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %47:5 = fork [5] %46 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %48 = trunci %47#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i5>
    %49 = constant %60#0 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i5} : <>, <i5>
    %50 = trunci %47#1 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i5>
    %51 = mux %55#2 [%42#1, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %55#0 [%43, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %53 = mux %55#3 [%44, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %result_16, %index_17 = control_merge [%45, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:4 = fork [4] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %61 = constant %60#1 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%50] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i5>, <i32>, <i5>, <i32>
    %62 = trunci %dataResult {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i5>
    %addressResult_18, %dataResult_19 = load[%62] %outputs_0#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i5>, <i32>, <i5>, <i32>
    %63 = addi %47#4, %61 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %64 = muli %dataResult_19, %63 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %65 = addi %51, %64 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %66 = addi %48, %49 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i5>
    %addressResult_20, %dataResult_21 = load[%66] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i5>, <i32>, <i5>, <i32>
    %67 = trunci %dataResult_21 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i5>
    %addressResult_22, %dataResult_23 = load[%67] %outputs_0#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i5>, <i32>, <i5>, <i32>
    %68 = addi %47#3, %58#1 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %69 = muli %dataResult_23, %68 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %70 = addi %65, %69 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %71 = addi %47#2, %58#0 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %73 = cmpi ne, %72#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %74:5 = fork [5] %73 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %74#4, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %74#3, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %75:2 = fork [2] %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %74#0, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    %trueResult_30, %falseResult_31 = cond_br %74#2, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink6"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %74#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %76 = mux %80#1 [%32#0, %75#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %80#2 [%32#1, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = mux %80#3 [%32#2, %75#0] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = mux %80#0 [%trueResult_8, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_34, %index_35 = control_merge [%trueResult_10, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %80:4 = fork [4] %index_35 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %81 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %82 = constant %81 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %83 = cmpi ne, %79, %82 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i1>
    %84:4 = fork [4] %83 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %84#0, %77 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink7"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %84#1, %78 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink8"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %84#2, %result_34 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %84#3, %76 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink9"} : <i32>
    %85 = merge %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %87 = trunci %86#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i5>
    %88 = merge %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink10"} : <i1>
    %89 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %addressResult_46, %dataResult_47 = load[%87] %outputs#2 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i5>, <i32>, <i5>, <i32>
    %91 = trunci %dataResult_47 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i32> to <i5>
    %addressResult_48, %dataResult_49 = load[%91] %outputs_0#2 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : <i5>, <i32>, <i5>, <i32>
    %92 = addi %86#1, %90 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %93 = muli %dataResult_49, %92 {handshake.bb = 5 : ui32, handshake.name = "muli2"} : <i32>
    %94 = addi %88, %93 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %95 = br %94 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %96 = br %result_44 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %97 = mux %index_51 [%6, %falseResult_43, %95] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_50, %index_51 = control_merge [%falseResult_3, %falseResult_41, %96]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %98:2 = fork [2] %result_50 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %97, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

