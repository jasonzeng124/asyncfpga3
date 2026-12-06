module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%4, %addressResult, %dataResult, %addressResult_10, %dataResult_11) %result_28 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %0 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 3 : i32} : <>, <i32>
    %2 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %3 = cmpi sgt, %arg1, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %3, %arg4 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %4 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %5 = mux %index [%trueResult, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%trueResult_0, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %index [%trueResult_2, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %index [%trueResult, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %index [%trueResult_4, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 31 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 7 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 5 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %22 = shli %7, %17 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %23 = xori %7, %22 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %24 = addi %23, %5 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %25 = extui %6 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %26 = trunci %25 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = store[%26] %24 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "store0"} : <i32>, <i32>, <i32>, <i32>
    %27 = addi %6, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %28 = andi %27, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %29 = shrsi %24, %19 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %30 = addi %8, %29 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %31 = addi %5, %11 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %32 = cmpi slt, %31, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %33 = shli %24, %17 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %34 = xori %24, %33 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %35 = addi %34, %31 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %36 = select %32[%28, %6] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37 = extui %36 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %38 = select %32[%35, %24] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %39 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_10, %dataResult_11 = store[%39] %38 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %40 = addi %28, %15 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %41 = andi %40, %13 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i32>
    %42 = shrsi %35, %19 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %43 = addi %30, %42 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %44 = addi %5, %21 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %45 = cmpi slt, %44, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %46 = andi %32, %45 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %46, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %46, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %46, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %46, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %46, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %46, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %46, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %46, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    %47 = mux %index_29 [%falseResult, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %index_29 [%falseResult, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %index_29 [%falseResult_9, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%falseResult_7, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %50 = select %49[%48, %47] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %50, %memEnd, %arg4 : <i32>, <>, <>
  }
}

