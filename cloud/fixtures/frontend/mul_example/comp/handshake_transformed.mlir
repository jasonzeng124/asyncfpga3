module {
  handshake.func @mul_example(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%10, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %result_8 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i7>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %5 = mux %index [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %6:4 = fork [4] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %7 = extui %6#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %8 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i8} : <>, <i8>
    %result, %index = control_merge [%4, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %addressResult, %dataResult = load[%6#2] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %14:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = muli %14#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %16 = muli %15, %14#2 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %addressResult_0, %dataResult_1 = store[%6#1] %16 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %17 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i7} : <>, <i7>
    %18 = addi %6#0, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i7>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i7>
    %addressResult_2, %dataResult_3 = load[%19#1] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %20:3 = fork [3] %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %21 = muli %20#0, %20#1 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %22 = muli %21, %20#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %addressResult_4, %dataResult_5 = store[%19#0] %22 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i7>, <i32>, <i7>, <i32>
    %23 = addi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i8>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %25 = trunci %24#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %26 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 100 : i8} : <>, <i8>
    %27 = cmpi ult, %24#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult, %falseResult = cond_br %28#0, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %28#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    %result_8, %index_9 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink1"} : <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

