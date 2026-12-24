module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%49, %addressResult, %dataResult) %48#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %4 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %6 = mux %10#0 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7:7 = fork [7] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = mux %10#1 [%4, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9:5 = fork [5] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%5, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 4 : i32} : <>, <i32>
    %19 = muli %7#5, %7#6 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %20 = cmpi slt, %19, %9#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %22 = addi %7#4, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %24 = muli %23#2, %23#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %25 = cmpi slt, %24, %9#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26 = addi %7#3, %14 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %28 = select %21#2[%23#1, %7#2] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %29 = select %21#1[%27#3, %23#0] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %30 = andi %21#0, %25 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %32 = muli %27#1, %27#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %33 = cmpi slt, %32, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %34 = addi %7#1, %16 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %36 = select %31#2[%27#0, %28] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %37 = select %31#1[%35#3, %29] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %38 = andi %31#0, %33 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %39:3 = fork [3] %38 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %40 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %41 = cmpi slt, %40, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %42 = addi %7#0, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %43 = select %39#2[%35#0, %36] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %44 = select %39#1[%42, %37] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %45 = andi %39#0, %41 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult, %falseResult = cond_br %46#3, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %46#2, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %46#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %46#0, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %47 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_3]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink3"} : <i1>
    %48:3 = fork [3] %result_6 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %49 = constant %48#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %50 = constant %48#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%50] %47 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

