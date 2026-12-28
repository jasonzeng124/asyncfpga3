module {
  handshake.func @test_flatten_array(%arg0: memref<512xi32>, %arg1: memref<512xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["input", "output", "input_start", "output_start", "start"], resNames = ["input_end", "output_end", "end"]} {
    %memEnd = mem_controller[%arg1 : memref<512xi32>] %arg3 (%30, %addressResult_5, %dataResult_6, %addressResult_9, %dataResult_10) %result_43 {connectedBlocks = [3 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg0 : memref<512xi32>] %arg2 (%addressResult, %addressResult_7) %result_43 {connectedBlocks = [3 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %2 = br %arg4 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %3 = mux %index [%1, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %5 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %6 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %7 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %8 = br %3 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %9 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i64>
    %10 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i64>
    %11 = br %result {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %12 = mux %index_2 [%7, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %index_2 [%8, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %index_2 [%9, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %index_2 [%10, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result_1, %index_2 = control_merge [%11, %trueResult_35]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %17 = constant %16 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 7 : i32} : <>, <i32>
    %18 = constant %result_1 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %19 = subi %17, %12 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %20 = extsi %19 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %21 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %22 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i32>
    %23 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %24 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i64>
    %25 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i64>
    %26 = br %12 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %27 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i64>
    %28 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i64>
    %29 = br %result_1 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <>
    %30 = constant %result_3 {handshake.bb = 3 : ui32, handshake.name = "constant1", value = 2 : i32} : <>, <i32>
    %31 = mux %index_4 [%22, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_4 [%23, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_4 [%24, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %34 = mux %index_4 [%25, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %35 = mux %index_4 [%26, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %index_4 [%27, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %37 = mux %index_4 [%28, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_3, %index_4 = control_merge [%29, %trueResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 16 : i32} : <>, <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 15 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i64} : <>, <i64>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 14 : i32} : <>, <i32>
    %52 = subi %45, %31 {handshake.bb = 3 : ui32, handshake.name = "subi1"} : <i32>
    %53 = extsi %52 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %54 = shli %33, %47 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %55 = shli %36, %49 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %56 = addi %55, %53 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %57 = addi %54, %56 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %58 = trunci %57 {handshake.bb = 3 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%58] %outputs#0 {handshake.bb = 3 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %59 = extui %31 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %60 = shli %34, %47 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %61 = shli %37, %49 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %62 = addi %61, %59 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %63 = addi %60, %62 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %64 = trunci %63 {handshake.bb = 3 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_5, %dataResult_6 = store[%64] %dataResult {handshake.bb = 3 : ui32, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %65 = addi %31, %43 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %66 = subi %51, %31 {handshake.bb = 3 : ui32, handshake.name = "subi2"} : <i32>
    %67 = extsi %66 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %68 = shli %33, %47 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %69 = shli %36, %49 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %70 = addi %69, %67 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %71 = addi %68, %70 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_7, %dataResult_8 = load[%72] %outputs#1 {handshake.bb = 3 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %73 = extui %65 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %74 = shli %34, %47 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %75 = shli %37, %49 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %76 = addi %75, %73 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %77 = addi %74, %76 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_9, %dataResult_10 = store[%78] %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %79 = addi %31, %41 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %80 = cmpi ult, %79, %39 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %80, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %80, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %80, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %trueResult_15, %falseResult_16 = cond_br %80, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_17, %falseResult_18 = cond_br %80, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %80, %36 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_21, %falseResult_22 = cond_br %80, %37 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_23, %falseResult_24 = cond_br %80, %result_3 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %81 = merge %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %82 = merge %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i64>
    %83 = merge %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i64>
    %84 = merge %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %result_25, %index_26 = control_merge [%falseResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %87 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %88 = constant %87 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %89 = addi %84, %88 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %90 = cmpi ne, %89, %86 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_27, %falseResult_28 = cond_br %90, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_29, %falseResult_30 = cond_br %90, %81 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_31, %falseResult_32 = cond_br %90, %82 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    %trueResult_33, %falseResult_34 = cond_br %90, %83 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %trueResult_35, %falseResult_36 = cond_br %90, %result_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %91 = merge %falseResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %result_37, %index_38 = control_merge [%falseResult_36]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %92 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %93 = constant %92 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %94 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %95 = constant %94 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %96 = addi %91, %95 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %97 = cmpi ne, %96, %93 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_39, %falseResult_40 = cond_br %97, %96 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_41, %falseResult_42 = cond_br %97, %result_37 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %result_43, %index_44 = control_merge [%falseResult_42]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %arg4 : <>, <>, <>
  }
}

