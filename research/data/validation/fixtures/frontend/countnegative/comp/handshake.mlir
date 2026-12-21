module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], resNames = ["Array_end", "result_end", "end"]} {
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%122, %addressResult_59, %dataResult_60, %addressResult_61, %dataResult_62, %addressResult_63, %dataResult_64, %addressResult_65, %dataResult_66) %result_57 {connectedBlocks = [7 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_19, %addressResult_23) %result_57 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %2 = br %arg4 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %3 = mux %index [%1, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%1, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%1, %trueResult_49] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%1, %trueResult_51] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %index [%1, %trueResult_53] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_55]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %9 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %10 = br %3 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %11 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %12 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %13 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %14 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i32>
    %15 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i32>
    %16 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <i64>
    %17 = br %result {handshake.bb = 1 : ui32, handshake.name = "br13"} : <>
    %18 = mux %index_2 [%10, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_2 [%11, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = mux %index_2 [%12, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %index_2 [%13, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %index_2 [%14, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %index_2 [%15, %trueResult_37] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = mux %index_2 [%16, %trueResult_39] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_1, %index_2 = control_merge [%17, %trueResult_41]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %31 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %32 = shli %24, %30 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %33 = shli %24, %28 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %34 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i64>
    %35 = addi %34, %31 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i64>
    %36 = trunci %35 {handshake.bb = 2 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%36] %outputs#0 {handshake.bb = 2 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %37 = cmpi sgt, %dataResult, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %37, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_3, %falseResult_4 = cond_br %37, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %trueResult_5, %falseResult_6 = cond_br %37, %18 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_7, %falseResult_8 = cond_br %37, %19 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %37, %20 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %37, %21 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %37, %22 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %37, %result_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %38 = merge %trueResult {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %39 = merge %trueResult_3 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i64>
    %40 = merge %trueResult_5 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %41 = merge %trueResult_7 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %42 = merge %trueResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %43 = merge %trueResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %44 = merge %trueResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %result_17, %index_18 = control_merge [%trueResult_15]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %51 = extui %38 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %52 = extui %42 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %53 = shli %51, %50 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %54 = shli %51, %48 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %55 = addi %53, %54 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i64>
    %56 = addi %55, %52 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %57 = trunci %56 {handshake.bb = 3 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_19, %dataResult_20 = load[%57] %outputs#1 {handshake.bb = 3 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %58 = addi %43, %dataResult_20 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %59 = addi %41, %46 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %60 = br %44 {handshake.bb = 3 : ui32, handshake.name = "br14"} : <i32>
    %61 = br %58 {handshake.bb = 3 : ui32, handshake.name = "br15"} : <i32>
    %62 = br %59 {handshake.bb = 3 : ui32, handshake.name = "br16"} : <i32>
    %63 = br %40 {handshake.bb = 3 : ui32, handshake.name = "br17"} : <i32>
    %64 = br %38 {handshake.bb = 3 : ui32, handshake.name = "br18"} : <i32>
    %65 = br %39 {handshake.bb = 3 : ui32, handshake.name = "br19"} : <i64>
    %66 = br %42 {handshake.bb = 3 : ui32, handshake.name = "br20"} : <i32>
    %67 = br %result_17 {handshake.bb = 3 : ui32, handshake.name = "br21"} : <>
    %68 = merge %falseResult {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %69 = merge %falseResult_4 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i64>
    %70 = merge %falseResult_6 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %71 = merge %falseResult_8 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %72 = merge %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %73 = merge %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %74 = merge %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %result_21, %index_22 = control_merge [%falseResult_16]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %79 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %80 = constant %79 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %81 = extui %68 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %82 = extui %72 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %83 = shli %81, %80 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %84 = shli %81, %78 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %85 = addi %83, %84 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i64>
    %86 = addi %85, %82 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i64>
    %87 = trunci %86 {handshake.bb = 4 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_23, %dataResult_24 = load[%87] %outputs#2 {handshake.bb = 4 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %88 = addi %74, %dataResult_24 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %89 = addi %70, %76 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %90 = br %88 {handshake.bb = 4 : ui32, handshake.name = "br22"} : <i32>
    %91 = br %73 {handshake.bb = 4 : ui32, handshake.name = "br23"} : <i32>
    %92 = br %71 {handshake.bb = 4 : ui32, handshake.name = "br24"} : <i32>
    %93 = br %89 {handshake.bb = 4 : ui32, handshake.name = "br25"} : <i32>
    %94 = br %68 {handshake.bb = 4 : ui32, handshake.name = "br26"} : <i32>
    %95 = br %69 {handshake.bb = 4 : ui32, handshake.name = "br27"} : <i64>
    %96 = br %72 {handshake.bb = 4 : ui32, handshake.name = "br28"} : <i32>
    %97 = br %result_21 {handshake.bb = 4 : ui32, handshake.name = "br29"} : <>
    %98 = mux %index_26 [%60, %90] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %99 = mux %index_26 [%61, %91] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %100 = mux %index_26 [%62, %92] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %101 = mux %index_26 [%63, %93] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %index_26 [%64, %94] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %index_26 [%65, %95] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %104 = mux %index_26 [%66, %96] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_25, %index_26 = control_merge [%67, %97]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %105 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %106 = constant %105 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 20 : i32} : <>, <i32>
    %107 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %108 = constant %107 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %109 = addi %104, %108 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %110 = cmpi ult, %109, %106 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_27, %falseResult_28 = cond_br %110, %101 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_29, %falseResult_30 = cond_br %110, %100 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_31, %falseResult_32 = cond_br %110, %109 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %110, %99 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %110, %98 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_37, %falseResult_38 = cond_br %110, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_39, %falseResult_40 = cond_br %110, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %trueResult_41, %falseResult_42 = cond_br %110, %result_25 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %111 = merge %falseResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge14"} : <i32>
    %112 = merge %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge15"} : <i32>
    %113 = merge %falseResult_30 {handshake.bb = 6 : ui32, handshake.name = "merge16"} : <i32>
    %114 = merge %falseResult_28 {handshake.bb = 6 : ui32, handshake.name = "merge17"} : <i32>
    %115 = merge %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge18"} : <i32>
    %result_43, %index_44 = control_merge [%falseResult_42]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %116 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %117 = constant %116 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 20 : i32} : <>, <i32>
    %118 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %119 = constant %118 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %120 = addi %115, %119 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %121 = cmpi ult, %120, %117 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_45, %falseResult_46 = cond_br %121, %114 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_47, %falseResult_48 = cond_br %121, %113 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %121, %120 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_51, %falseResult_52 = cond_br %121, %112 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_53, %falseResult_54 = cond_br %121, %111 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_55, %falseResult_56 = cond_br %121, %result_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %122 = constant %result_57 {handshake.bb = 7 : ui32, handshake.name = "constant1", value = 4 : i32} : <>, <i32>
    %123 = merge %falseResult_54 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %124 = merge %falseResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %125 = merge %falseResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge21"} : <i32>
    %126 = merge %falseResult_46 {handshake.bb = 7 : ui32, handshake.name = "merge22"} : <i32>
    %result_57, %index_58 = control_merge [%falseResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %127 = constant %result_57 {handshake.bb = 7 : ui32, handshake.name = "constant25", value = 0 : i32} : <>, <i32>
    %128 = constant %result_57 {handshake.bb = 7 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %129 = constant %result_57 {handshake.bb = 7 : ui32, handshake.name = "constant27", value = 2 : i32} : <>, <i32>
    %130 = constant %result_57 {handshake.bb = 7 : ui32, handshake.name = "constant28", value = 3 : i32} : <>, <i32>
    %addressResult_59, %dataResult_60 = store[%127] %124 {handshake.bb = 7 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_61, %dataResult_62 = store[%128] %125 {handshake.bb = 7 : ui32, handshake.name = "store4"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_63, %dataResult_64 = store[%129] %123 {handshake.bb = 7 : ui32, handshake.name = "store5"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_65, %dataResult_66 = store[%130] %126 {handshake.bb = 7 : ui32, handshake.name = "store6"} : <i32>, <i32>, <i32>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %arg4 : <>, <>, <>
  }
}

