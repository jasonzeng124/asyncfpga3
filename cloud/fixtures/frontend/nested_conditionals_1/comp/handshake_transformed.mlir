module {
  handshake.func @nested_conditionals_1(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = lsq[%arg0 : memref<100xi32>] (%arg2, %14#0, %addressResult, %addressResult_0, %dataResult_1, %result_6)  {groupSizes = [2 : i32], handshake.name = "lsq1"} : (!handshake.control<>, !handshake.control<>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.control<>) -> (!handshake.channel<i32>, !handshake.control<>)
    %2 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %3 = br %2 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %4 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %5 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %7 = mux %13#0 [%4, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %9 = extui %8#2 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %10 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i8} : <>, <i8>
    %11 = mux %13#1 [%5, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:5 = fork [5] %11 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%6, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 5 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 8 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%8#1] %1#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : false}]>, handshake.mem_interface = #handshake.mem_interface<LSQ: 0>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %31:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %32 = addi %31#0, %28 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %34 = cmpi sgt, %31#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %35 = cmpi sgt, %12#4, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %36 = shli %33#2, %22 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %37 = addi %33#1, %12#3 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %38 = select %35[%36, %37] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = cmpi eq, %12#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %40 = addi %31#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %41 = muli %33#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %42 = select %39[%40, %41] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %43 = select %34[%38, %42] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %44 = addi %43, %17 {dynamatic.predict = {location = "end", marker = 0 : i32, type = "", values = ""}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %addressResult_0, %dataResult_1 = store[%8#0] %44 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<LSQ: 0>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %45 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i8>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %48 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 100 : i8} : <>, <i8>
    %49 = cmpi ult, %46#1, %48 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i8>
    %50:3 = fork [3] %49 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult, %falseResult = cond_br %50#0, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_2, %falseResult_3 = cond_br %50#1, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %50#2, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %result_6, %index_7 = control_merge [%falseResult_5]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink2"} : <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %1#1, %0#1 : <>, <>
  }
}

