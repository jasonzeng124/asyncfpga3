module {
  handshake.func @nested_conditionals_2(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:2 = lsq[%arg0 : memref<100xi32>] (%arg2, %result, %addressResult, %addressResult_0, %dataResult_1, %result_8)  {groupSizes = [2 : i32], handshake.name = "lsq0"} : (!handshake.control<>, !handshake.control<>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.control<>) -> (!handshake.channel<i32>, !handshake.control<>)
    %1 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %2 = constant %1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = 3 : i32} : <>, <i32>
    %5 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %6 = shli %arg1, %2 {handshake.bb = 0 : ui32, handshake.name = "shli2"} : <i32>
    %7 = shli %arg1, %4 {handshake.bb = 0 : ui32, handshake.name = "shli3"} : <i32>
    %8 = addi %6, %7 {handshake.bb = 0 : ui32, handshake.name = "addi4"} : <i32>
    %9 = br %5 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %10 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %11 = br %8 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %12 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %13 = mux %index [%9, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %index [%10, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %index [%11, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%12, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 100 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 5 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %26 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %27 = trunci %26 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%27] %0#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %28 = shli %dataResult, %25 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %29 = cmpi sgt, %dataResult, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %30 = cmpi sgt, %14, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %31 = shli %dataResult, %19 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %32 = addi %28, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %33 = select %30[%31, %32] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %34 = addi %15, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %35 = select %29[%33, %34] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %36 = addi %35, %23 {dynamatic.predict = {location = "end", marker = 0 : i32, type = "", values = ""}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %37 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_0, %dataResult_1 = store[%38] %36 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %39 = addi %13, %25 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %40 = cmpi ult, %39, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult, %falseResult = cond_br %40, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %40, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %40, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %40, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %result_8, %index_9 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %0#1, %arg3 : <>, <>
  }
}

