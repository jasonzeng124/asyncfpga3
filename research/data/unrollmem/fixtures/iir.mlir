module {
  handshake.func @iir(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.channel<i32>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["y", "x", "a", "b", "y_start", "x_start", "start"], resNames = ["out0", "y_end", "x_end", "end"]} {
    %0:4 = fork [4] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg5 (%addressResult_2, %addressResult_18) %57#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg4 (%addressResult, %20, %addressResult_4, %dataResult_5, %43, %addressResult_20, %dataResult_21) %57#0 {connectedBlocks = [0 : i32, 1 : i32, 2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = 0 : i10} : <>, <i10>
    %addressResult, %dataResult = load[%1] %outputs_0 {handshake.bb = 0 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %2 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %3 = br %2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %4 = extui %3 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %5 = br %dataResult {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %6 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %7 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i32>
    %8 = br %0#3 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <>
    %9 = mux %18#0 [%4, %51] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %12 = trunci %10#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %13 = mux %18#1 [%5, %52] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %18#2 [%6, %53] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %16 = mux %18#3 [%7, %54] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%8, %55]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1000 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %25 = muli %13, %15#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %addressResult_2, %dataResult_3 = load[%12] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %26 = muli %dataResult_3, %17#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %27 = addi %25, %26 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %addressResult_4, %dataResult_5 = store[%11] %28#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %29 = addi %10#3, %24 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %31 = trunci %30#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i10>
    %32 = cmpi ult, %30#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %33:6 = fork [6] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult, %falseResult = cond_br %33#5, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %33#4, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %33#3, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %33#2, %28#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %33#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i10>
    sink %falseResult_13 {handshake.name = "sink3"} : <i10>
    %trueResult_14, %falseResult_15 = cond_br %33#1, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %34 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %36 = merge %trueResult_6 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %38 = merge %trueResult_8 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %39 = merge %trueResult_10 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %40 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i10>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i10>
    %result_16, %index_17 = control_merge [%trueResult_14]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_17 {handshake.name = "sink4"} : <i1>
    %42:2 = fork [2] %result_16 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <>
    %43 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %46 = muli %39, %35#1 {handshake.bb = 2 : ui32, handshake.name = "muli2"} : <i32>
    %addressResult_18, %dataResult_19 = load[%41#1] %outputs#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %47 = muli %dataResult_19, %37#1 {handshake.bb = 2 : ui32, handshake.name = "muli3"} : <i32>
    %48 = addi %46, %47 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %addressResult_20, %dataResult_21 = store[%41#0] %49#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %50 = addi %38, %45 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %51 = br %50 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %52 = br %49#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %53 = br %35#0 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %54 = br %37#0 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i32>
    %55 = br %42#1 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <>
    %56 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %result_22, %index_23 = control_merge [%falseResult_15]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink5"} : <i1>
    %57:2 = fork [2] %result_22 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %56, %memEnd_1, %memEnd, %0#2 : <i32>, <>, <>, <>
  }
}

