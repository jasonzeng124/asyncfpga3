module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_56) %result_96 {connectedBlocks = [6 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_8) %result_96 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i32>
    %2 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <i32>
    %3 = br %arg5 {handshake.bb = 0 : ui32, handshake.name = "br7"} : <>
    %4 = mux %index [%1, %trueResult_88] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%2, %trueResult_90] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%3, %trueResult_92]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %7 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %8 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %9 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %10 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i32>
    %11 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i64>
    %12 = br %result {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %13 = mux %index_3 [%8, %trueResult_76] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %index_3 [%9, %trueResult_78] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %index_3 [%10, %trueResult_80] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %index_3 [%11, %trueResult_82] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %result_2, %index_3 = control_merge [%12, %trueResult_84]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %17 = constant %result_2 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %18 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %19 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %20 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %21 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i32>
    %22 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i64>
    %23 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <i32>
    %24 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br18"} : <i64>
    %25 = br %result_2 {handshake.bb = 2 : ui32, handshake.name = "br19"} : <>
    %26 = mux %index_5 [%19, %trueResult_60] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %index_5 [%20, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %index_5 [%21, %trueResult_64] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %index_5 [%22, %trueResult_66] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %30 = mux %index_5 [%23, %trueResult_68] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_5 [%24, %trueResult_70] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_4, %index_5 = control_merge [%25, %trueResult_72]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %32 = constant %result_4 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %34 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %35 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %36 = constant %35 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %37 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %38 = constant %37 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %43 = extui %26 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %44 = shli %29, %42 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %45 = shli %29, %40 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %46 = addi %44, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %47 = addi %29, %46 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %48 = shli %29, %38 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %49 = shli %29, %34 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %50 = shli %29, %36 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %51 = addi %49, %50 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i64>
    %52 = addi %48, %51 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i64>
    %53 = addi %47, %52 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i64>
    %54 = shli %31, %40 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %55 = shli %31, %38 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %56 = addi %54, %55 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i64>
    %57 = addi %31, %56 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i64>
    %58 = shli %43, %42 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %59 = addi %43, %58 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i64>
    %60 = addi %53, %57 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %61 = addi %60, %59 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %62 = trunci %61 {handshake.bb = 3 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%62] %outputs_0#0 {handshake.bb = 3 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %63 = br %32 {handshake.bb = 3 : ui32, handshake.name = "br20"} : <i32>
    %64 = br %dataResult {handshake.bb = 3 : ui32, handshake.name = "br21"} : <i32>
    %65 = br %27 {handshake.bb = 3 : ui32, handshake.name = "br22"} : <i32>
    %66 = br %28 {handshake.bb = 3 : ui32, handshake.name = "br23"} : <i32>
    %67 = br %29 {handshake.bb = 3 : ui32, handshake.name = "br24"} : <i64>
    %68 = br %30 {handshake.bb = 3 : ui32, handshake.name = "br25"} : <i32>
    %69 = br %31 {handshake.bb = 3 : ui32, handshake.name = "br26"} : <i64>
    %70 = br %26 {handshake.bb = 3 : ui32, handshake.name = "br27"} : <i32>
    %71 = br %43 {handshake.bb = 3 : ui32, handshake.name = "br28"} : <i64>
    %72 = br %result_4 {handshake.bb = 3 : ui32, handshake.name = "br29"} : <>
    %73 = mux %index_7 [%63, %trueResult] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = mux %index_7 [%64, %trueResult_10] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = mux %index_7 [%65, %trueResult_12] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = mux %index_7 [%66, %trueResult_14] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %index_7 [%67, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i64>, <i64>] to <i64>
    %78 = mux %index_7 [%68, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = mux %index_7 [%69, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i64>, <i64>] to <i64>
    %80 = mux %index_7 [%70, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = mux %index_7 [%71, %trueResult_24] {handshake.bb = 4 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %result_6, %index_7 = control_merge [%72, %trueResult_26]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %82 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %83 = constant %82 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %85 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %86 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %87 = constant %86 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 5 : i64} : <>, <i64>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %89 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 6 : i64} : <>, <i64>
    %90 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %91 = constant %90 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 4 : i64} : <>, <i64>
    %92 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %93 = constant %92 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 3 : i64} : <>, <i64>
    %94 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %95 = constant %94 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 2 : i64} : <>, <i64>
    %96 = addi %73, %85 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %97 = cmpi ult, %96, %83 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %98 = select %97[%96, %73] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %99 = extui %98 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %100 = shli %77, %95 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %101 = shli %77, %93 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %102 = addi %100, %101 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i64>
    %103 = addi %77, %102 {handshake.bb = 4 : ui32, handshake.name = "addi22"} : <i64>
    %104 = shli %77, %91 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %105 = shli %77, %87 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %106 = shli %77, %89 {handshake.bb = 4 : ui32, handshake.name = "shli12"} : <i64>
    %107 = addi %105, %106 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i64>
    %108 = addi %104, %107 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i64>
    %109 = addi %103, %108 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i64>
    %110 = shli %79, %93 {handshake.bb = 4 : ui32, handshake.name = "shli13"} : <i64>
    %111 = shli %79, %91 {handshake.bb = 4 : ui32, handshake.name = "shli14"} : <i64>
    %112 = addi %110, %111 {handshake.bb = 4 : ui32, handshake.name = "addi26"} : <i64>
    %113 = addi %79, %112 {handshake.bb = 4 : ui32, handshake.name = "addi27"} : <i64>
    %114 = shli %81, %95 {handshake.bb = 4 : ui32, handshake.name = "shli15"} : <i64>
    %115 = addi %81, %114 {handshake.bb = 4 : ui32, handshake.name = "addi28"} : <i64>
    %116 = addi %109, %113 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i64>
    %117 = addi %115, %99 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i64>
    %118 = addi %116, %117 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i64>
    %119 = trunci %118 {handshake.bb = 4 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_8, %dataResult_9 = load[%119] %outputs_0#1 {handshake.bb = 4 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %120 = cmpi eq, %74, %75 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %121 = cmpi ne, %74, %75 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %122 = andi %121, %97 {handshake.bb = 4 : ui32, handshake.name = "andi0"} : <i1>
    %trueResult, %falseResult = cond_br %122, %96 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %122, %dataResult_9 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %122, %75 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %122, %76 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %122, %77 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %122, %78 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %122, %79 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %122, %80 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %122, %81 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %122, %result_6 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %122, %73 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %122, %74 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %122, %120 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %123 = merge %falseResult_13 {handshake.bb = 5 : ui32, handshake.name = "merge0"} : <i32>
    %124 = merge %falseResult_15 {handshake.bb = 5 : ui32, handshake.name = "merge1"} : <i32>
    %125 = merge %falseResult_17 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i64>
    %126 = merge %falseResult_19 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %127 = merge %falseResult_21 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i64>
    %128 = merge %falseResult_23 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %129 = merge %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i32>
    %130 = merge %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "merge7"} : <i32>
    %131 = merge %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i1>
    %result_34, %index_35 = control_merge [%falseResult_27]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %131, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %131, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %131, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %131, %129 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %131, %130 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %131, %result_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %131, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %131, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %131, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    %132 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %133 = merge %trueResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %134 = merge %trueResult_40 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %135 = merge %trueResult_42 {handshake.bb = 6 : ui32, handshake.name = "merge12"} : <i32>
    %136 = merge %trueResult_44 {handshake.bb = 6 : ui32, handshake.name = "merge13"} : <i32>
    %result_54, %index_55 = control_merge [%trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %137 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %138 = constant %137 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 5 : i64} : <>, <i64>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %140 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 6 : i64} : <>, <i64>
    %141 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %142 = constant %141 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 4 : i64} : <>, <i64>
    %143 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %144 = constant %143 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 3 : i64} : <>, <i64>
    %145 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %146 = constant %145 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 2 : i64} : <>, <i64>
    %147 = extui %132 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %148 = extui %133 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %149 = extui %134 {handshake.bb = 6 : ui32, handshake.name = "extui6"} : <i32> to <i64>
    %150 = extui %135 {handshake.bb = 6 : ui32, handshake.name = "extui7"} : <i32> to <i64>
    %151 = shli %147, %146 {handshake.bb = 6 : ui32, handshake.name = "shli16"} : <i64>
    %152 = shli %147, %144 {handshake.bb = 6 : ui32, handshake.name = "shli17"} : <i64>
    %153 = addi %151, %152 {handshake.bb = 6 : ui32, handshake.name = "addi29"} : <i64>
    %154 = addi %147, %153 {handshake.bb = 6 : ui32, handshake.name = "addi30"} : <i64>
    %155 = shli %147, %142 {handshake.bb = 6 : ui32, handshake.name = "shli18"} : <i64>
    %156 = shli %147, %138 {handshake.bb = 6 : ui32, handshake.name = "shli19"} : <i64>
    %157 = shli %147, %140 {handshake.bb = 6 : ui32, handshake.name = "shli20"} : <i64>
    %158 = addi %156, %157 {handshake.bb = 6 : ui32, handshake.name = "addi31"} : <i64>
    %159 = addi %155, %158 {handshake.bb = 6 : ui32, handshake.name = "addi32"} : <i64>
    %160 = addi %154, %159 {handshake.bb = 6 : ui32, handshake.name = "addi33"} : <i64>
    %161 = shli %148, %144 {handshake.bb = 6 : ui32, handshake.name = "shli21"} : <i64>
    %162 = shli %148, %142 {handshake.bb = 6 : ui32, handshake.name = "shli22"} : <i64>
    %163 = addi %161, %162 {handshake.bb = 6 : ui32, handshake.name = "addi34"} : <i64>
    %164 = addi %148, %163 {handshake.bb = 6 : ui32, handshake.name = "addi35"} : <i64>
    %165 = shli %149, %146 {handshake.bb = 6 : ui32, handshake.name = "shli23"} : <i64>
    %166 = addi %149, %165 {handshake.bb = 6 : ui32, handshake.name = "addi36"} : <i64>
    %167 = addi %160, %164 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i64>
    %168 = addi %166, %150 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i64>
    %169 = addi %167, %168 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i64>
    %170 = trunci %169 {handshake.bb = 6 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_56, %dataResult_57 = load[%170] %outputs {handshake.bb = 6 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %171 = addi %dataResult_57, %136 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %172 = br %171 {handshake.bb = 6 : ui32, handshake.name = "br30"} : <i32>
    %173 = br %result_54 {handshake.bb = 6 : ui32, handshake.name = "br31"} : <>
    %174 = merge %falseResult_49 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i32>
    %175 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %176 = merge %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i64>
    %177 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %178 = merge %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i64>
    %179 = merge %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %result_58, %index_59 = control_merge [%falseResult_47]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %180 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %181 = constant %180 {handshake.bb = 7 : ui32, handshake.name = "constant31", value = 5 : i32} : <>, <i32>
    %182 = source {handshake.bb = 7 : ui32, handshake.name = "source18"} : <>
    %183 = constant %182 {handshake.bb = 7 : ui32, handshake.name = "constant32", value = 1 : i32} : <>, <i32>
    %184 = addi %179, %183 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i32>
    %185 = cmpi ult, %184, %181 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %185, %184 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %185, %174 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %185, %175 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %185, %176 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <i64>
    %trueResult_68, %falseResult_69 = cond_br %185, %177 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %185, %178 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %185, %result_58 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %186 = merge %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i32>
    %187 = merge %falseResult_65 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %188 = merge %falseResult_67 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i64>
    %189 = merge %falseResult_69 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i32>
    %result_74, %index_75 = control_merge [%falseResult_73]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %190 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %191 = constant %190 {handshake.bb = 8 : ui32, handshake.name = "constant33", value = 5 : i32} : <>, <i32>
    %192 = source {handshake.bb = 8 : ui32, handshake.name = "source20"} : <>
    %193 = constant %192 {handshake.bb = 8 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %194 = addi %189, %193 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i32>
    %195 = cmpi ult, %194, %191 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %195, %194 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %195, %186 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %195, %187 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %195, %188 {handshake.bb = 8 : ui32, handshake.name = "cond_br37"} : <i1>, <i64>
    %trueResult_84, %falseResult_85 = cond_br %195, %result_74 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <>
    %196 = merge %falseResult_79 {handshake.bb = 9 : ui32, handshake.name = "merge24"} : <i32>
    %197 = merge %falseResult_81 {handshake.bb = 9 : ui32, handshake.name = "merge25"} : <i32>
    %result_86, %index_87 = control_merge [%falseResult_85]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    %198 = constant %result_86 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = -1 : i32} : <>, <i32>
    %199 = source {handshake.bb = 9 : ui32, handshake.name = "source21"} : <>
    %200 = constant %199 {handshake.bb = 9 : ui32, handshake.name = "constant36", value = 5 : i32} : <>, <i32>
    %201 = source {handshake.bb = 9 : ui32, handshake.name = "source22"} : <>
    %202 = constant %201 {handshake.bb = 9 : ui32, handshake.name = "constant37", value = 1 : i32} : <>, <i32>
    %203 = addi %197, %202 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i32>
    %204 = cmpi ult, %203, %200 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_88, %falseResult_89 = cond_br %204, %203 {handshake.bb = 9 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %204, %196 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %204, %result_86 {handshake.bb = 9 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_94, %falseResult_95 = cond_br %204, %198 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %205 = mux %index_97 [%172, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %result_96, %index_97 = control_merge [%173, %falseResult_93]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %205, %memEnd_1, %memEnd, %arg5 : <i32>, <>, <>, <>
  }
}

