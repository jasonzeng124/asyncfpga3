module {
  handshake.func @nested_conditionals_1(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:2 = lsq[%arg0 : memref<100xi32>] (%arg2, %result, %addressResult, %addressResult_0, %dataResult_1, %result_6)  {groupSizes = [2 : i32], handshake.name = "lsq0"} : (!handshake.control<>, !handshake.control<>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.control<>) -> (!handshake.channel<i32>, !handshake.control<>)
    %1 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %3 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %4 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%3, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%4, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 100 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 5 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 8 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 0 : i32} : <>, <i32>
    %23 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %24 = trunci %23 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%24] %0#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %25 = addi %dataResult, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = cmpi sgt, %dataResult, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %27 = cmpi sgt, %6, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = shli %25, %14 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %29 = addi %25, %6 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %30 = select %27[%28, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %31 = cmpi eq, %6, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %32 = addi %dataResult, %12 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %33 = muli %25, %6 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %34 = select %31[%32, %33] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %35 = select %26[%30, %34] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %36 = addi %35, %10 {dynamatic.predict = {location = "end", marker = 0 : i32, type = "", values = ""}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %37 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_0, %dataResult_1 = store[%38] %36 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %39 = addi %5, %14 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %40 = cmpi ult, %39, %8 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult, %falseResult = cond_br %40, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %40, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %40, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %result_6, %index_7 = control_merge [%falseResult_5]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %0#1, %arg3 : <>, <>
  }
}

