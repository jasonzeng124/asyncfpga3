module {
  handshake.func @stencil_2d(%arg0: memref<900xi32>, %arg1: memref<10xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["orig", "filter", "sol", "orig_start", "filter_start", "sol_start", "start"], resNames = ["out0", "orig_end", "filter_end", "sol_end", "end"]} {
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%91, %addressResult_41, %dataResult_42) %result_49 {connectedBlocks = [6 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<10xi32>] %arg4 (%addressResult, %addressResult_25) %result_49 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult_7, %addressResult_27) %result_49 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg6 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %2 = br %arg6 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %3 = mux %index [%1, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_45]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %5 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %6 = br %3 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %7 = br %result {handshake.bb = 1 : ui32, handshake.name = "br8"} : <>
    %8 = mux %index_4 [%5, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %index_4 [%5, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %index_4 [%6, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%7, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %11 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %12 = constant %11 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %13 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %17 = constant %result_3 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %20 = shli %8, %14 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %21 = addi %8, %20 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i32>
    %22 = shli %8, %14 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %23 = shli %8, %12 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i32>
    %24 = addi %22, %23 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i32>
    %25 = shli %8, %16 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i32>
    %26 = shli %8, %19 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i32>
    %27 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i32>
    %28 = addi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i32>
    %29 = addi %28, %10 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %30 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %31 = br %9 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i32>
    %32 = br %10 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %33 = br %8 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i32>
    %34 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %35 = br %29 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %36 = br %result_3 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <>
    %37 = mux %index_6 [%30, %75] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %index_6 [%31, %76] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %index_6 [%32, %77] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %index_6 [%33, %78] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %index_6 [%34, %79] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %index_6 [%35, %80] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_5, %index_6 = control_merge [%36, %81]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %47 = addi %41, %37 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %48 = extui %47 {handshake.bb = 3 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %49 = trunci %48 {handshake.bb = 3 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%49] %outputs#0 {handshake.bb = 3 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %50 = addi %42, %37 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %51 = extui %50 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %52 = trunci %51 {handshake.bb = 3 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_7, %dataResult_8 = load[%52] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %53 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %54 = addi %38, %53 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %55 = addi %37, %44 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %56 = cmpi ult, %55, %46 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %56, %39 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %56, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %56, %41 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %56, %42 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %56, %37 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %56, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %56, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %56, %result_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %57 = merge %trueResult {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %58 = merge %trueResult_9 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i32>
    %59 = merge %trueResult_11 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %60 = merge %trueResult_13 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %61 = merge %trueResult_15 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %62 = merge %trueResult_17 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %63 = merge %trueResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %result_23, %index_24 = control_merge [%trueResult_21]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %66 = addi %59, %63 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %67 = extui %66 {handshake.bb = 4 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %68 = trunci %67 {handshake.bb = 4 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_25, %dataResult_26 = load[%68] %outputs#1 {handshake.bb = 4 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %69 = addi %60, %63 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %70 = extui %69 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %71 = trunci %70 {handshake.bb = 4 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_27, %dataResult_28 = load[%71] %outputs_1#1 {handshake.bb = 4 : ui32, handshake.name = "load3"} : <i32>, <i32>, <i32>, <i32>
    %72 = muli %dataResult_26, %dataResult_28 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %73 = addi %62, %72 {handshake.bb = 4 : ui32, handshake.name = "addi7"} : <i32>
    %74 = addi %61, %65 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %75 = br %74 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %76 = br %73 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %77 = br %57 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %78 = br %58 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <i32>
    %79 = br %59 {handshake.bb = 4 : ui32, handshake.name = "br20"} : <i32>
    %80 = br %60 {handshake.bb = 4 : ui32, handshake.name = "br21"} : <i32>
    %81 = br %result_23 {handshake.bb = 4 : ui32, handshake.name = "br22"} : <>
    %82 = merge %falseResult_18 {handshake.bb = 5 : ui32, handshake.name = "merge7"} : <i32>
    %83 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i32>
    %84 = merge %falseResult_10 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i32>
    %result_29, %index_30 = control_merge [%falseResult_22]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %85 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %86 = constant %85 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %87 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %88 = constant %87 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %89 = addi %84, %86 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %90 = cmpi ne, %89, %88 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %90, %89 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %90, %82 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %90, %83 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_37, %falseResult_38 = cond_br %90, %result_29 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %91 = constant %result_39 {handshake.bb = 6 : ui32, handshake.name = "constant1", value = 1 : i32} : <>, <i32>
    %92 = merge %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %93 = merge %falseResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %result_39, %index_40 = control_merge [%falseResult_38]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %94 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %95 = constant %94 {handshake.bb = 6 : ui32, handshake.name = "constant18", value = 28 : i32} : <>, <i32>
    %96 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %97 = constant %96 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %98 = extui %93 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %99 = trunci %98 {handshake.bb = 6 : ui32, handshake.name = "index_cast4"} : <i64> to <i32>
    %addressResult_41, %dataResult_42 = store[%99] %92 {handshake.bb = 6 : ui32, handshake.name = "store4"} : <i32>, <i32>, <i32>, <i32>
    %100 = addi %93, %97 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %101 = cmpi ne, %100, %95 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_43, %falseResult_44 = cond_br %101, %100 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_45, %falseResult_46 = cond_br %101, %result_39 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_47, %falseResult_48 = cond_br %101, %92 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %102 = merge %falseResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i32>
    %result_49, %index_50 = control_merge [%falseResult_46]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %102, %memEnd_2, %memEnd_0, %memEnd, %arg6 : <i32>, <>, <>, <>, <>
  }
}

