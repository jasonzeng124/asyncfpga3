module {
  handshake.func @ifneg(%arg0: memref<64xi32>, %arg1: memref<64xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "th", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<64xi32>] %arg4 (%23, %addressResult_11, %dataResult_12, %50, %addressResult_31, %dataResult_32) %73#1 {connectedBlocks = [2 : i32, 4 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg0 : memref<64xi32>] %arg3 (%addressResult, %addressResult_15) %73#0 {connectedBlocks = [1 : i32, 3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %5 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i6>
    %6 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %7 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %8 = mux %13#0 [%5, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i6>
    %10 = mux %13#1 [%4, %trueResult_37] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %13#2 [%6, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%7, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %addressResult, %dataResult = load[%9#0] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i6>, <i32>, <i6>, <i32>
    %14:2 = fork [2] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %15 = cmpi sgt, %14#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %16:5 = fork [5] %15 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult, %falseResult = cond_br %16#4, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_1, %falseResult_2 = cond_br %16#0, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %trueResult_3, %falseResult_4 = cond_br %16#3, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_5, %falseResult_6 = cond_br %16#2, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_6 {handshake.name = "sink0"} : <i32>
    %trueResult_7, %falseResult_8 = cond_br %16#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %17 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %18 = merge %trueResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i6>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i6>
    %20 = merge %trueResult_3 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %21 = merge %trueResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_9, %index_10 = control_merge [%trueResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_10 {handshake.name = "sink1"} : <i1>
    %22:2 = fork [2] %result_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %23 = constant %22#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %24 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %25 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %addressResult_11, %dataResult_12 = store[%19#0] %21 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i6>, <i32>, <i6>, <i32>
    %26 = addi %20, %25 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %27 = br %26 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %28 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %29 = br %19#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i6>
    %30 = br %22#1 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <>
    %31 = mux %36#1 [%falseResult_4, %27] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %36#2 [%falseResult, %28] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %33:2 = fork [2] %32 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %34 = mux %36#0 [%falseResult_2, %29] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i6>, <i6>] to <i6>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i6>
    %result_13, %index_14 = control_merge [%falseResult_8, %30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36:3 = fork [3] %index_14 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %37 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i6} : <>, <i6>
    %39 = addi %35#0, %38 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i6>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i6>
    %addressResult_15, %dataResult_16 = load[%40#1] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i6>, <i32>, <i6>, <i32>
    %41:2 = fork [2] %dataResult_16 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %42 = cmpi sgt, %41#0, %33#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %43:6 = fork [6] %42 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %43#5, %33#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %43#1, %35#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i6>
    %trueResult_21, %falseResult_22 = cond_br %43#4, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %43#0, %40#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i6>
    sink %falseResult_24 {handshake.name = "sink2"} : <i6>
    %trueResult_25, %falseResult_26 = cond_br %43#3, %41#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_26 {handshake.name = "sink3"} : <i32>
    %trueResult_27, %falseResult_28 = cond_br %43#2, %result_13 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %44 = merge %trueResult_17 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %45 = merge %trueResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i6>
    %46 = merge %trueResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %47 = merge %trueResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i6>
    %48 = merge %trueResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_29, %index_30 = control_merge [%trueResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_30 {handshake.name = "sink4"} : <i1>
    %49:2 = fork [2] %result_29 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <>
    %50 = constant %49#0 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %51 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %52 = constant %51 {handshake.bb = 4 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %addressResult_31, %dataResult_32 = store[%47] %48 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i6>, <i32>, <i6>, <i32>
    %53 = addi %46, %52 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %54 = br %53 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %55 = br %44 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %56 = br %45 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i6>
    %57 = br %49#1 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <>
    %58 = mux %63#1 [%falseResult_22, %54] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %63#2 [%falseResult_18, %55] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %63#0 [%falseResult_20, %56] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i6>, <i6>] to <i6>
    %61 = extui %60 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %62 = constant %65 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %result_33, %index_34 = control_merge [%falseResult_28, %57]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %63:3 = fork [3] %index_34 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i1>
    %64 = source {handshake.bb = 5 : ui32, handshake.name = "source3"} : <>
    %65 = source {handshake.bb = 5 : ui32, handshake.name = "source4"} : <>
    %66 = addi %61, %62 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i7>
    %67:2 = fork [2] %66 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i7>
    %68 = trunci %67#0 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i7> to <i6>
    %69 = constant %64 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = -64 : i7} : <>, <i7>
    %70 = cmpi ult, %67#1, %69 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i7>
    %71:4 = fork [4] %70 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %71#0, %68 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i6>
    sink %falseResult_36 {handshake.name = "sink5"} : <i6>
    %trueResult_37, %falseResult_38 = cond_br %71#1, %58 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_39, %falseResult_40 = cond_br %71#2, %59 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink6"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %71#3, %result_33 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %72 = merge %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %result_43, %index_44 = control_merge [%falseResult_42]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_44 {handshake.name = "sink7"} : <i1>
    %73:2 = fork [2] %result_43 {handshake.bb = 6 : ui32, handshake.name = "fork19"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %72, %memEnd_0, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

