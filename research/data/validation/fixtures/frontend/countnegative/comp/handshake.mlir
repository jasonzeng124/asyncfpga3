module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], resNames = ["Array_end", "result_end", "end"]} {
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%63, %addressResult_33, %dataResult_34, %addressResult_35, %dataResult_36, %addressResult_37, %dataResult_38, %addressResult_39, %dataResult_40) %result_31 {connectedBlocks = [4 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult) %result_31 {connectedBlocks = [2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>) -> !handshake.channel<i32>
    %0 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %2 = br %arg4 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %3 = mux %index [%1, %trueResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%1, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%1, %trueResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%1, %trueResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %index [%1, %trueResult_27] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_29]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %9 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %10 = br %3 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i32>
    %11 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %12 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %13 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %14 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %15 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %16 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i64>
    %17 = br %result {handshake.bb = 1 : ui32, handshake.name = "br11"} : <>
    %18 = mux %index_2 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_2 [%11, %trueResult_3] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = mux %index_2 [%12, %trueResult_5] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %index_2 [%13, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %index_2 [%14, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %index_2 [%15, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = mux %index_2 [%16, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_1, %index_2 = control_merge [%17, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 20 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %35 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %36 = shli %24, %34 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %37 = shli %24, %32 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %38 = addi %36, %37 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i64>
    %39 = addi %38, %35 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i64>
    %40 = trunci %39 {handshake.bb = 2 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%40] %outputs {handshake.bb = 2 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %41 = cmpi sgt, %dataResult, %30 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %42 = addi %21, %dataResult {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %43 = addi %19, %28 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %44 = addi %22, %dataResult {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %45 = addi %18, %28 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %46 = select %41[%22, %44] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = select %41[%42, %21] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %48 = select %41[%43, %19] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %49 = select %41[%18, %45] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %50 = addi %20, %28 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %51 = cmpi ult, %50, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult, %falseResult = cond_br %51, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_3, %falseResult_4 = cond_br %51, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_5, %falseResult_6 = cond_br %51, %50 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_7, %falseResult_8 = cond_br %51, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %51, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %51, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %51, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_15, %falseResult_16 = cond_br %51, %result_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %52 = merge %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %53 = merge %falseResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %54 = merge %falseResult_4 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %55 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %56 = merge %falseResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %result_17, %index_18 = control_merge [%falseResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 20 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %61 = addi %56, %60 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %62 = cmpi ult, %61, %58 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %62, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %62, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %62, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_25, %falseResult_26 = cond_br %62, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_27, %falseResult_28 = cond_br %62, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_29, %falseResult_30 = cond_br %62, %result_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %63 = constant %result_31 {handshake.bb = 4 : ui32, handshake.name = "constant1", value = 4 : i32} : <>, <i32>
    %64 = merge %falseResult_28 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %65 = merge %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %66 = merge %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %67 = merge %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_31, %index_32 = control_merge [%falseResult_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %68 = constant %result_31 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %69 = constant %result_31 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %70 = constant %result_31 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 2 : i32} : <>, <i32>
    %71 = constant %result_31 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 3 : i32} : <>, <i32>
    %addressResult_33, %dataResult_34 = store[%68] %65 {handshake.bb = 4 : ui32, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_35, %dataResult_36 = store[%69] %66 {handshake.bb = 4 : ui32, handshake.name = "store2"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_37, %dataResult_38 = store[%70] %64 {handshake.bb = 4 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_39, %dataResult_40 = store[%71] %67 {handshake.bb = 4 : ui32, handshake.name = "store4"} : <i32>, <i32>, <i32>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %arg4 : <>, <>, <>
  }
}

