module {
  handshake.func @test_stdint(%arg0: memref<100xi8>, %arg1: !handshake.channel<i8>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<100xi8>] %arg2 (%14, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %result_10 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i8>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i8>) -> (!handshake.channel<i8>, !handshake.channel<i8>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i7>
    %4 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i8>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %6 = mux %12#0 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %7:4 = fork [4] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %8 = extui %7#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %9 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i8} : <>, <i8>
    %10 = mux %12#1 [%4, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i8>, <i8>] to <i8>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i8>
    %result, %index = control_merge [%5, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %addressResult, %dataResult = load[%7#2] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i8>, <i7>, <i8>
    %18:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i8>
    %19 = muli %18#0, %18#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i8>
    %20 = muli %19, %18#2 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i8>
    %21 = addi %20, %11#2 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i8>
    %addressResult_0, %dataResult_1 = store[%7#1] %21 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i8>, <i7>, <i8>
    %22 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i7} : <>, <i7>
    %23 = addi %7#0, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i7>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i7>
    %addressResult_2, %dataResult_3 = load[%24#1] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i8>, <i7>, <i8>
    %25:3 = fork [3] %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i8>
    %26 = muli %25#0, %25#1 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i8>
    %27 = muli %26, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i8>
    %28 = addi %27, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i8>
    %addressResult_4, %dataResult_5 = store[%24#0] %28 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i7>, <i8>, <i7>, <i8>
    %29 = addi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i8>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %31 = trunci %30#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %32 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 100 : i8} : <>, <i8>
    %33 = cmpi ult, %30#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult, %falseResult = cond_br %34#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %34#1, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i8>
    sink %falseResult_7 {handshake.name = "sink1"} : <i8>
    %trueResult_8, %falseResult_9 = cond_br %34#2, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink2"} : <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

