module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_26) %result_88 {connectedBlocks = [5 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_28) %result_88 {connectedBlocks = [4 : i32, 5 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i32>
    %2 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <i32>
    %3 = br %arg5 {handshake.bb = 0 : ui32, handshake.name = "br7"} : <>
    %4 = mux %index [%1, %trueResult_80] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%2, %trueResult_82] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%3, %trueResult_84]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %7 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %8 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %9 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %10 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i32>
    %11 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i64>
    %12 = br %result {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %13 = mux %index_3 [%8, %trueResult_68] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %index_3 [%9, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %index_3 [%10, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %index_3 [%11, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %result_2, %index_3 = control_merge [%12, %trueResult_76]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %17 = constant %result_2 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %18 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %19 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %20 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %21 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i32>
    %22 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i64>
    %23 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <i32>
    %24 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br18"} : <i64>
    %25 = br %result_2 {handshake.bb = 2 : ui32, handshake.name = "br19"} : <>
    %26 = mux %index_5 [%19, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %index_5 [%20, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %index_5 [%21, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %index_5 [%22, %trueResult_58] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %30 = mux %index_5 [%23, %trueResult_60] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_5 [%24, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_4, %index_5 = control_merge [%25, %trueResult_64]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %32 = constant %result_4 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %33 = extui %26 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %34 = br %32 {handshake.bb = 3 : ui32, handshake.name = "br20"} : <i32>
    %35 = br %27 {handshake.bb = 3 : ui32, handshake.name = "br21"} : <i32>
    %36 = br %28 {handshake.bb = 3 : ui32, handshake.name = "br22"} : <i32>
    %37 = br %29 {handshake.bb = 3 : ui32, handshake.name = "br23"} : <i64>
    %38 = br %30 {handshake.bb = 3 : ui32, handshake.name = "br24"} : <i32>
    %39 = br %31 {handshake.bb = 3 : ui32, handshake.name = "br25"} : <i64>
    %40 = br %26 {handshake.bb = 3 : ui32, handshake.name = "br26"} : <i32>
    %41 = br %33 {handshake.bb = 3 : ui32, handshake.name = "br27"} : <i64>
    %42 = br %result_4 {handshake.bb = 3 : ui32, handshake.name = "br28"} : <>
    %43 = mux %index_7 [%34, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %index_7 [%35, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %index_7 [%36, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %index_7 [%37, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i64>, <i64>] to <i64>
    %47 = mux %index_7 [%38, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %index_7 [%39, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = mux %index_7 [%40, %trueResult_44] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %index_7 [%41, %trueResult_46] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i64>, <i64>] to <i64>
    %result_6, %index_7 = control_merge [%42, %trueResult_48]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %51 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %52 = constant %51 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %53 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %54 = constant %53 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %55 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %56 = constant %55 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %57 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %58 = constant %57 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %59 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %61 = extui %43 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %62 = shli %46, %60 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %63 = shli %46, %58 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %64 = addi %62, %63 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i64>
    %65 = addi %46, %64 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i64>
    %66 = shli %46, %56 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %67 = shli %46, %52 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %68 = shli %46, %54 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %69 = addi %67, %68 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i64>
    %70 = addi %66, %69 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i64>
    %71 = addi %65, %70 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i64>
    %72 = shli %48, %58 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %73 = shli %48, %56 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %74 = addi %72, %73 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i64>
    %75 = addi %48, %74 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i64>
    %76 = shli %50, %60 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %77 = addi %50, %76 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i64>
    %78 = addi %71, %75 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i64>
    %79 = addi %77, %61 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i64>
    %80 = addi %78, %79 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i64>
    %81 = trunci %80 {handshake.bb = 4 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%81] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %82 = cmpi eq, %dataResult, %44 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %82, %45 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %82, %47 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %82, %49 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %82, %43 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %82, %result_6 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %82, %44 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %82, %46 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_20, %falseResult_21 = cond_br %82, %48 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %82, %50 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    %83 = merge %trueResult {handshake.bb = 5 : ui32, handshake.name = "merge0"} : <i32>
    %84 = merge %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "merge1"} : <i32>
    %85 = merge %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i32>
    %86 = merge %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_24, %index_25 = control_merge [%trueResult_14]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %87 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %88 = constant %87 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %89 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %91 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %92 = constant %91 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %93 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %94 = constant %93 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %95 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %96 = constant %95 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %97 = extui %83 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %98 = extui %84 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %99 = extui %85 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i32> to <i64>
    %100 = extui %86 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i32> to <i64>
    %101 = shli %97, %96 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %102 = shli %97, %94 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %103 = addi %101, %102 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i64>
    %104 = addi %97, %103 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i64>
    %105 = shli %97, %92 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %106 = shli %97, %88 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %107 = shli %97, %90 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %108 = addi %106, %107 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i64>
    %109 = addi %105, %108 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i64>
    %110 = addi %104, %109 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i64>
    %111 = shli %98, %94 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %112 = shli %98, %92 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %113 = addi %111, %112 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i64>
    %114 = addi %98, %113 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i64>
    %115 = shli %99, %96 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %116 = addi %99, %115 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i64>
    %117 = addi %110, %114 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i64>
    %118 = addi %116, %100 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i64>
    %119 = addi %117, %118 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i64>
    %120 = trunci %119 {handshake.bb = 5 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_26, %dataResult_27 = load[%120] %outputs {handshake.bb = 5 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %121 = extui %83 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i32> to <i64>
    %122 = extui %84 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i32> to <i64>
    %123 = extui %85 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i32> to <i64>
    %124 = extui %86 {handshake.bb = 5 : ui32, handshake.name = "extui11"} : <i32> to <i64>
    %125 = shli %121, %96 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %126 = shli %121, %94 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %127 = addi %125, %126 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i64>
    %128 = addi %121, %127 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i64>
    %129 = shli %121, %92 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %130 = shli %121, %88 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %131 = shli %121, %90 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %132 = addi %130, %131 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i64>
    %133 = addi %129, %132 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i64>
    %134 = addi %128, %133 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i64>
    %135 = shli %122, %94 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %136 = shli %122, %92 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %137 = addi %135, %136 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i64>
    %138 = addi %122, %137 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i64>
    %139 = shli %123, %96 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %140 = addi %123, %139 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i64>
    %141 = addi %134, %138 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %142 = addi %140, %124 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %143 = addi %141, %142 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i64>
    %144 = trunci %143 {handshake.bb = 5 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_28, %dataResult_29 = load[%144] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %145 = addi %dataResult_27, %dataResult_29 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %146 = br %145 {handshake.bb = 5 : ui32, handshake.name = "br29"} : <i32>
    %147 = br %result_24 {handshake.bb = 5 : ui32, handshake.name = "br30"} : <>
    %148 = merge %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %149 = merge %falseResult {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %150 = merge %falseResult_19 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i64>
    %151 = merge %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "merge7"} : <i32>
    %152 = merge %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "merge8"} : <i64>
    %153 = merge %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %154 = merge %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i64>
    %155 = merge %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_15]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %156 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %157 = constant %156 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %158 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %159 = constant %158 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %160 = addi %155, %159 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %161 = cmpi ult, %160, %157 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %161, %160 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %161, %148 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %161, %149 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %161, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %trueResult_40, %falseResult_41 = cond_br %161, %151 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %161, %152 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    %trueResult_44, %falseResult_45 = cond_br %161, %153 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %161, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_48, %falseResult_49 = cond_br %161, %result_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %162 = merge %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i32>
    %163 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i32>
    %164 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i64>
    %165 = merge %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %166 = merge %falseResult_43 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i64>
    %167 = merge %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %result_50, %index_51 = control_merge [%falseResult_49]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %168 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %169 = constant %168 {handshake.bb = 7 : ui32, handshake.name = "constant26", value = 5 : i32} : <>, <i32>
    %170 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %171 = constant %170 {handshake.bb = 7 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %172 = addi %167, %171 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i32>
    %173 = cmpi ult, %172, %169 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %173, %172 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %173, %162 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %173, %163 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %173, %164 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    %trueResult_60, %falseResult_61 = cond_br %173, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %173, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_64, %falseResult_65 = cond_br %173, %result_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %174 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i32>
    %175 = merge %falseResult_57 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i32>
    %176 = merge %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i64>
    %177 = merge %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %result_66, %index_67 = control_merge [%falseResult_65]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %178 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %179 = constant %178 {handshake.bb = 8 : ui32, handshake.name = "constant28", value = 5 : i32} : <>, <i32>
    %180 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %181 = constant %180 {handshake.bb = 8 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %182 = addi %177, %181 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i32>
    %183 = cmpi ult, %182, %179 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %183, %182 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %183, %174 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %183, %175 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %183, %176 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %183, %result_66 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %184 = merge %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "merge22"} : <i32>
    %185 = merge %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "merge23"} : <i32>
    %result_78, %index_79 = control_merge [%falseResult_77]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    %186 = constant %result_78 {handshake.bb = 9 : ui32, handshake.name = "constant30", value = -1 : i32} : <>, <i32>
    %187 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %188 = constant %187 {handshake.bb = 9 : ui32, handshake.name = "constant31", value = 5 : i32} : <>, <i32>
    %189 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %190 = constant %189 {handshake.bb = 9 : ui32, handshake.name = "constant32", value = 1 : i32} : <>, <i32>
    %191 = addi %185, %190 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i32>
    %192 = cmpi ult, %191, %188 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_80, %falseResult_81 = cond_br %192, %191 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %192, %184 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %192, %result_78 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %trueResult_86, %falseResult_87 = cond_br %192, %186 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %193 = mux %index_89 [%146, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_88, %index_89 = control_merge [%147, %falseResult_85]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %193, %memEnd_1, %memEnd, %arg5 : <i32>, <>, <>, <>
  }
}

