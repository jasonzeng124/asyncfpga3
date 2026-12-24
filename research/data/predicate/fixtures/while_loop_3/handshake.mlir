module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], resNames = ["a_end", "end"]} {
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%35, %addressResult, %dataResult) %result_6 {connectedBlocks = [2 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %0 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %3 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %4 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%2, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%3, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 4 : i32} : <>, <i32>
    %14 = muli %4, %4 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %15 = cmpi slt, %14, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %16 = addi %4, %7 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = muli %16, %16 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %18 = cmpi slt, %17, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = addi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %20 = select %15[%16, %4] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %21 = select %15[%19, %16] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %22 = andi %15, %18 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %23 = muli %19, %19 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %24 = cmpi slt, %23, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %25 = addi %4, %11 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %26 = select %22[%19, %20] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %27 = select %22[%25, %21] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %28 = andi %22, %24 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %29 = muli %25, %25 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %30 = cmpi slt, %29, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %31 = addi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %32 = select %28[%25, %26] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %33 = select %28[%31, %27] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %34 = andi %28, %30 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %trueResult, %falseResult = cond_br %34, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %34, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %34, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %34, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %35 = constant %result_6 {handshake.bb = 2 : ui32, handshake.name = "constant1", value = 1 : i32} : <>, <i32>
    %36 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_3]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %37 = constant %result_6 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = store[%37] %36 {handshake.bb = 2 : ui32, handshake.name = "store0"} : <i32>, <i32>, <i32>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %arg3 : <>, <>
  }
}

