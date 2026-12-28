module {
  handshake.func @ifneg(%arg0: memref<64xi32>, %arg1: memref<64xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "th", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<64xi32>] %arg4 (%18, %addressResult_1, %dataResult_2, %addressResult_5, %dataResult_6) %44#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg0 : memref<64xi32>] %arg3 (%addressResult, %addressResult_3) %44#0 {connectedBlocks = [1 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %5 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i6>
    %6 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %7 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %8 = mux %16#0 [%5, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %9:4 = fork [4] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i6>
    %10 = extui %9#3 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %11 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i7} : <>, <i7>
    %12 = mux %16#1 [%4, %trueResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = mux %16#2 [%6, %trueResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%7, %trueResult_11]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %17:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %18 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %23 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %addressResult, %dataResult = load[%9#2] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i6>, <i32>, <i6>, <i32>
    %25:2 = fork [2] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %26 = cmpi sgt, %25#1, %15#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %addressResult_1, %dataResult_2 = store[%9#1] %25#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i6>, <i32>, <i6>, <i32>
    %27 = addi %13#1, %24#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %28 = select %26[%27, %13#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %30 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i6} : <>, <i6>
    %31 = addi %9#0, %30 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i6>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i6>
    %addressResult_3, %dataResult_4 = load[%32#1] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i6>, <i32>, <i6>, <i32>
    %33:2 = fork [2] %dataResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %34 = cmpi sgt, %33#1, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %addressResult_5, %dataResult_6 = store[%32#0] %33#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i6>, <i32>, <i6>, <i32>
    %35 = addi %29#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %36 = select %34[%35, %29#0] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %37 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i7>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i7>
    %39 = trunci %38#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i7> to <i6>
    %40 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -64 : i7} : <>, <i7>
    %41 = cmpi ult, %38#1, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i7>
    %42:4 = fork [4] %41 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult, %falseResult = cond_br %42#0, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i6>
    sink %falseResult {handshake.name = "sink0"} : <i6>
    %trueResult_7, %falseResult_8 = cond_br %42#1, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %42#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_10 {handshake.name = "sink1"} : <i32>
    %trueResult_11, %falseResult_12 = cond_br %42#3, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %43 = merge %falseResult_8 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_13, %index_14 = control_merge [%falseResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_14 {handshake.name = "sink2"} : <i1>
    %44:2 = fork [2] %result_13 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %43, %memEnd_0, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

