module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%93, %addressResult_29, %dataResult_30) %result_47 {connectedBlocks = [4 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %result_47 {connectedBlocks = [3 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %result_47 {connectedBlocks = [3 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg6 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %2 = br %arg6 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %3 = mux %index [%1, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_45]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %4 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %5 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %6 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %7 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %8 = br %3 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %9 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i64>
    %10 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i64>
    %11 = br %result {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %12 = mux %index_4 [%7, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %index_4 [%8, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %index_4 [%9, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %index_4 [%10, %trueResult_37] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result_3, %index_4 = control_merge [%11, %trueResult_39]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16 = constant %result_3 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %17 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %18 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i32>
    %19 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %20 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i64>
    %21 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i64>
    %22 = br %12 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %23 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i64>
    %24 = br %result_3 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <>
    %25 = mux %index_6 [%18, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %index_6 [%18, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %index_6 [%19, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %index_6 [%20, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %29 = mux %index_6 [%21, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %30 = mux %index_6 [%22, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_6 [%23, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_5, %index_6 = control_merge [%24, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %32 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %33 = constant %32 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 30 : i32} : <>, <i32>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %35 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %46 = extui %25 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %47 = shli %28, %45 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %48 = shli %28, %43 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %49 = addi %47, %48 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i64>
    %50 = shli %28, %41 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %51 = shli %28, %39 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %52 = addi %50, %51 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i64>
    %53 = addi %49, %52 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i64>
    %54 = addi %53, %46 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %55 = trunci %54 {handshake.bb = 3 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%55] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %56 = extui %25 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %57 = shli %56, %45 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %58 = shli %56, %43 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %59 = addi %57, %58 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %60 = shli %56, %41 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %61 = shli %56, %39 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %62 = addi %60, %61 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i64>
    %63 = addi %59, %62 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i64>
    %64 = addi %63, %31 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %65 = trunci %64 {handshake.bb = 3 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_7, %dataResult_8 = load[%65] %outputs#0 {handshake.bb = 3 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %66 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %67 = addi %26, %66 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68 = addi %25, %37 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %69 = extui %68 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %70 = shli %28, %45 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %71 = shli %28, %43 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %72 = addi %70, %71 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i64>
    %73 = shli %28, %41 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %74 = shli %28, %39 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %75 = addi %73, %74 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i64>
    %76 = addi %72, %75 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i64>
    %77 = addi %76, %69 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_9, %dataResult_10 = load[%78] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %79 = extui %68 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i32> to <i64>
    %80 = shli %79, %45 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %81 = shli %79, %43 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %82 = addi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i64>
    %83 = shli %79, %41 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %84 = shli %79, %39 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i64>
    %86 = addi %82, %85 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i64>
    %87 = addi %86, %31 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_11, %dataResult_12 = load[%88] %outputs#1 {handshake.bb = 3 : ui32, handshake.name = "load3"} : <i32>, <i32>, <i32>, <i32>
    %89 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %90 = addi %67, %89 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %91 = addi %25, %35 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %92 = cmpi ult, %91, %33 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %92, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %92, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %92, %27 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %92, %28 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_19, %falseResult_20 = cond_br %92, %29 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_21, %falseResult_22 = cond_br %92, %30 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %92, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_25, %falseResult_26 = cond_br %92, %result_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %93 = constant %result_27 {handshake.bb = 4 : ui32, handshake.name = "constant1", value = 1 : i32} : <>, <i32>
    %94 = merge %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %95 = merge %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i32>
    %96 = merge %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i64>
    %97 = merge %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i64>
    %98 = merge %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %result_27, %index_28 = control_merge [%falseResult_26]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %104 = constant %103 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %105 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %106 = constant %105 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %107 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %108 = constant %107 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %109 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %110 = constant %109 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %111 = extui %98 {handshake.bb = 4 : ui32, handshake.name = "extui7"} : <i32> to <i64>
    %112 = shli %97, %110 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %113 = shli %97, %108 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %114 = addi %112, %113 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i64>
    %115 = shli %97, %106 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %116 = shli %97, %104 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %117 = addi %115, %116 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i64>
    %118 = addi %114, %117 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i64>
    %119 = addi %118, %111 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i64>
    %120 = trunci %119 {handshake.bb = 4 : ui32, handshake.name = "index_cast4"} : <i64> to <i32>
    %addressResult_29, %dataResult_30 = store[%120] %94 {handshake.bb = 4 : ui32, handshake.name = "store4"} : <i32>, <i32>, <i32>, <i32>
    %121 = addi %98, %102 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %122 = cmpi ne, %121, %100 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %122, %121 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %122, %95 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %122, %96 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    %trueResult_37, %falseResult_38 = cond_br %122, %97 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %trueResult_39, %falseResult_40 = cond_br %122, %result_27 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %123 = merge %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %result_41, %index_42 = control_merge [%falseResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %124 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %125 = constant %124 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %126 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %127 = constant %126 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %128 = addi %123, %127 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %129 = cmpi ne, %128, %125 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_43, %falseResult_44 = cond_br %129, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_45, %falseResult_46 = cond_br %129, %result_41 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %result_47, %index_48 = control_merge [%falseResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %arg6 : <>, <>, <>, <>
  }
}

