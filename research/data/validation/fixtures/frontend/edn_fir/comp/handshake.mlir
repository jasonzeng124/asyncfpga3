module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%36, %addressResult_19, %dataResult_20) %result_25 {connectedBlocks = [3 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %result_25 {connectedBlocks = [2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %result_25 {connectedBlocks = [2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %0 = constant %arg6 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i64>
    %2 = br %arg6 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %3 = mux %index [%1, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%2, %trueResult_23]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 0 : i64} : <>, <i64>
    %5 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i64>
    %6 = br %3 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i64>
    %7 = br %result {handshake.bb = 1 : ui32, handshake.name = "br6"} : <>
    %8 = mux %index_4 [%5, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %9 = mux %index_4 [%5, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %10 = mux %index_4 [%6, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %result_3, %index_4 = control_merge [%7, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %11 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %12 = constant %11 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 50 : i64} : <>, <i64>
    %13 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 2 : i64} : <>, <i64>
    %15 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i64} : <>, <i64>
    %17 = addi %10, %9 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i64>
    %18 = trunci %17 {handshake.bb = 2 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%18] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.name = "load0"} : <i32>, <i16>, <i32>, <i16>
    %19 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %20 = trunci %9 {handshake.bb = 2 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_5, %dataResult_6 = load[%20] %outputs#0 {handshake.bb = 2 : ui32, handshake.name = "load1"} : <i32>, <i16>, <i32>, <i16>
    %21 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %22 = muli %19, %21 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %23 = extsi %22 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %24 = addi %8, %23 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %25 = addi %9, %16 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i64>
    %26 = addi %10, %25 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i64>
    %27 = trunci %26 {handshake.bb = 2 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_7, %dataResult_8 = load[%27] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.name = "load2"} : <i32>, <i16>, <i32>, <i16>
    %28 = extsi %dataResult_8 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %29 = trunci %25 {handshake.bb = 2 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_9, %dataResult_10 = load[%29] %outputs#1 {handshake.bb = 2 : ui32, handshake.name = "load3"} : <i32>, <i16>, <i32>, <i16>
    %30 = extsi %dataResult_10 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %31 = muli %28, %30 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %32 = extsi %31 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %33 = addi %24, %32 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %34 = addi %9, %14 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %35 = cmpi ult, %34, %12 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %35, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_11, %falseResult_12 = cond_br %35, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    %trueResult_13, %falseResult_14 = cond_br %35, %10 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %trueResult_15, %falseResult_16 = cond_br %35, %result_3 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %36 = constant %result_17 {handshake.bb = 3 : ui32, handshake.name = "constant1", value = 1 : i32} : <>, <i32>
    %37 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i64>
    %38 = merge %falseResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i64>
    %result_17, %index_18 = control_merge [%falseResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 15 : i64} : <>, <i64>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 50 : i64} : <>, <i64>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %45 = shrui %37, %40 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %46 = trunci %45 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %47 = trunci %38 {handshake.bb = 3 : ui32, handshake.name = "index_cast4"} : <i64> to <i32>
    %addressResult_19, %dataResult_20 = store[%47] %46 {handshake.bb = 3 : ui32, handshake.name = "store4"} : <i32>, <i32>, <i32>, <i32>
    %48 = addi %38, %44 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %49 = cmpi ult, %48, %42 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i64>
    %trueResult_21, %falseResult_22 = cond_br %49, %48 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_23, %falseResult_24 = cond_br %49, %result_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %result_25, %index_26 = control_merge [%falseResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %arg6 : <>, <>, <>, <>
  }
}

