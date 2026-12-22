module {
  handshake.func @nested_conditionals_2(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2:2 = lsq[%arg0 : memref<100xi32>] (%arg2, %25#0, %addressResult, %addressResult_0, %dataResult_1, %result_8)  {groupSizes = [2 : i32], handshake.name = "lsq1"} : (!handshake.control<>, !handshake.control<>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.control<>) -> (!handshake.channel<i32>, !handshake.control<>)
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = 3 : i32} : <>, <i32>
    %7 = shli %1#2, %4 {handshake.bb = 0 : ui32, handshake.name = "shli2"} : <i32>
    %8 = shli %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "shli3"} : <i32>
    %9 = addi %7, %8 {handshake.bb = 0 : ui32, handshake.name = "addi4"} : <i32>
    %10 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = false} : <>, <i1>
    %11 = br %10 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %13 = br %1#0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %14 = br %9 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %15 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %16 = mux %24#0 [%12, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %17:3 = fork [3] %16 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %18 = extui %17#2 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %19 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i8} : <>, <i8>
    %20 = mux %24#1 [%13, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %22 = mux %24#2 [%14, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%15, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %35 = constant %34#1 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %addressResult, %dataResult = load[%17#1] %2#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : false}]>, handshake.mem_interface = #handshake.mem_interface<LSQ: 0>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %37:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %38 = shli %37#0, %36#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %40 = cmpi sgt, %37#1, %36#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %41 = cmpi sgt, %21#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %42 = shli %37#2, %28 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %43 = addi %39#1, %21#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %44 = select %41[%42, %43] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %45 = addi %23#1, %39#0 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %46 = select %40[%44, %45] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %47 = addi %46, %32 {dynamatic.predict = {location = "end", marker = 0 : i32, type = "", values = ""}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %addressResult_0, %dataResult_1 = store[%17#0] %47 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<LSQ: 0>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %48 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i8>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i8>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %51 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 100 : i8} : <>, <i8>
    %52 = cmpi ult, %49#1, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i8>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult, %falseResult = cond_br %53#0, %50 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_2, %falseResult_3 = cond_br %53#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %53#2, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %53#3, %25#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %result_8, %index_9 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink3"} : <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %2#1, %0#1 : <>, <>
  }
}

