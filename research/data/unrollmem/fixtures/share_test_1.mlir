module {
  handshake.func @share_test_1(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:4, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult_2, %addressResult_6, %addressResult_18, %addressResult_22) %74#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:4, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult, %addressResult_4, %addressResult_16, %addressResult_20) %74#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %5 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i10>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %7 = mux %12#1 [%4, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %12#0 [%5, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i10>, <i10>] to <i10>
    %9:5 = fork [5] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i10>
    %10 = extui %9#4 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i10> to <i11>
    %11 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i11} : <>, <i11>
    %result, %index = control_merge [%6, %trueResult_10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %addressResult, %dataResult = load[%9#3] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %22 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -25 : i10} : <>, <i10>
    %23 = subi %22, %9#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i10>
    %addressResult_2, %dataResult_3 = load[%23] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %24 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = shli %25#1, %18#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %27 = addi %25#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %28 = addi %7, %27 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %29 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i10} : <>, <i10>
    %30 = addi %9#1, %29 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_4, %dataResult_5 = load[%30] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %31 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -26 : i10} : <>, <i10>
    %32 = subi %31, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i10>
    %addressResult_6, %dataResult_7 = load[%32] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %33 = muli %dataResult_5, %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %35 = shli %34#1, %18#0 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %36 = addi %34#0, %35 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %37 = addi %28, %36 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %38 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i11>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i11>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %41 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1000 : i11} : <>, <i11>
    %42 = cmpi ult, %39#1, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult, %falseResult = cond_br %43#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %43#0, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i10>
    sink %falseResult_9 {handshake.name = "sink0"} : <i10>
    %trueResult_10, %falseResult_11 = cond_br %43#2, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %44 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = false} : <>, <i1>
    %trueResult_12, %falseResult_13 = cond_br %43#3, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_12 {handshake.name = "sink1"} : <i1>
    %45 = extui %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i10>
    %46 = mux %51#1 [%falseResult, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %51#0 [%45, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i10>, <i10>] to <i10>
    %48:5 = fork [5] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i10>
    %49 = extui %48#4 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i10> to <i11>
    %50 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 2 : i11} : <>, <i11>
    %result_14, %index_15 = control_merge [%falseResult_11, %trueResult_28]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %51:2 = fork [2] %index_15 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %57 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -25 : i10} : <>, <i10>
    %58 = subi %57, %48#0 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i10>
    %addressResult_16, %dataResult_17 = load[%58] %outputs_0#2 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_18, %dataResult_19 = load[%48#3] %outputs#2 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : <i10>, <i32>, <i10>, <i32>
    %59 = muli %dataResult_17, %dataResult_19 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %60 = addi %46, %59 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %61 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i10} : <>, <i10>
    %62 = addi %48#1, %61 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %63 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = -26 : i10} : <>, <i10>
    %64 = subi %63, %48#2 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i10>
    %addressResult_20, %dataResult_21 = load[%64] %outputs_0#3 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_22, %dataResult_23 = load[%62] %outputs#3 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load7"} : <i10>, <i32>, <i10>, <i32>
    %65 = muli %dataResult_21, %dataResult_23 {handshake.bb = 2 : ui32, handshake.name = "muli5"} : <i32>
    %66 = addi %60, %65 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %67 = addi %49, %50 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i11>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i11>
    %69 = trunci %68#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i11> to <i10>
    %70 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant23", value = 1000 : i11} : <>, <i11>
    %71 = cmpi ult, %68#1, %70 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i11>
    %72:3 = fork [3] %71 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %72#1, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %72#0, %69 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i10>
    sink %falseResult_27 {handshake.name = "sink2"} : <i10>
    %trueResult_28, %falseResult_29 = cond_br %72#2, %result_14 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %73 = merge %falseResult_25 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink3"} : <i1>
    %74:2 = fork [2] %result_30 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %73, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

