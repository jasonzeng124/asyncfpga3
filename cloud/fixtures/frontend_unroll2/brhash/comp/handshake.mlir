module {
  handshake.func @brhash(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %3 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %4 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %9 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %10 = addi %4, %8 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %11 = andi %4, %6 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %12 = cmpi ult, %10, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %12, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %12, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %12, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %12, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %13 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %15 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %16 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %19 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %20 = constant %result_14 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %21 = subi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %22 = addi %21, %17 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %23 = shrui %22, %19 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %24 = shli %23, %19 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %25 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %26 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %27 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i32>
    %28 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %29 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i32>
    %30 = br %result_14 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <>
    %31 = mux %index_17 [%25, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_17 [%26, %trueResult_58] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_17 [%27, %trueResult_60] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %index_17 [%28, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %index_17 [%29, %trueResult_64] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%30, %trueResult_66]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %40 = andi %32, %37 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %41 = cmpi eq, %40, %39 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %41, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %41, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %41, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %41, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %41, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %41, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %42 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %43 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %44 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %45 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %46 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %47 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %48 = constant %47 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %49 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %50 = constant %49 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = -306674912 : i32} : <>, <i32>
    %51 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %52 = constant %51 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %53 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %54 = constant %53 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %55 = shrui %46, %52 {handshake.bb = 4 : ui32, handshake.name = "shrui1"} : <i32>
    %56 = xori %55, %50 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i32>
    %57 = shli %56, %54 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i32>
    %58 = addi %56, %57 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i32>
    %59 = addi %58, %45 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %60 = shrui %59, %48 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %61 = xori %59, %60 {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i32>
    %62 = br %61 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %63 = br %42 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i32>
    %64 = br %43 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %65 = br %44 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %66 = br %45 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %67 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <>
    %68 = merge %trueResult_18 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i32>
    %69 = merge %trueResult_20 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %70 = merge %trueResult_22 {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %71 = merge %trueResult_24 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i32>
    %72 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_28]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %73 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %74 = constant %73 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 625341585 : i32} : <>, <i32>
    %75 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %76 = constant %75 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 5 : i32} : <>, <i32>
    %77 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %78 = constant %77 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %80 = constant %79 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 9 : i32} : <>, <i32>
    %81 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %82 = constant %81 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %83 = shli %72, %80 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %84 = xori %72, %83 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %85 = shrui %84, %78 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %86 = shli %71, %82 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %87 = addi %85, %86 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i32>
    %88 = shli %87, %76 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %89 = xori %87, %88 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %90 = xori %89, %74 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %91 = br %90 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %92 = br %68 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %93 = br %69 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <i32>
    %94 = br %70 {handshake.bb = 5 : ui32, handshake.name = "br23"} : <i32>
    %95 = br %71 {handshake.bb = 5 : ui32, handshake.name = "br24"} : <i32>
    %96 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br25"} : <>
    %97 = mux %index_35 [%62, %91] {handshake.bb = 6 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %98 = mux %index_35 [%63, %92] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %99 = mux %index_35 [%64, %93] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %100 = mux %index_35 [%65, %94] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %101 = mux %index_35 [%66, %95] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%67, %96]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %102 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %103 = constant %102 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %104 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %105 = constant %104 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 0 : i32} : <>, <i32>
    %106 = addi %101, %103 {handshake.bb = 6 : ui32, handshake.name = "addi4"} : <i32>
    %107 = andi %97, %103 {handshake.bb = 6 : ui32, handshake.name = "andi2"} : <i32>
    %108 = cmpi eq, %107, %105 {handshake.bb = 6 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %108, %98 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %108, %99 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %108, %100 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %108, %101 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %108, %97 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %108, %106 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %108, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %109 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %110 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %111 = merge %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %112 = merge %falseResult_43 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %113 = merge %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %114 = merge %falseResult_47 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %result_50, %index_51 = control_merge [%falseResult_49]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %115 = source {handshake.bb = 7 : ui32, handshake.name = "source18"} : <>
    %116 = constant %115 {handshake.bb = 7 : ui32, handshake.name = "constant31", value = 13 : i32} : <>, <i32>
    %117 = source {handshake.bb = 7 : ui32, handshake.name = "source19"} : <>
    %118 = constant %117 {handshake.bb = 7 : ui32, handshake.name = "constant32", value = -306674912 : i32} : <>, <i32>
    %119 = source {handshake.bb = 7 : ui32, handshake.name = "source20"} : <>
    %120 = constant %119 {handshake.bb = 7 : ui32, handshake.name = "constant33", value = 1 : i32} : <>, <i32>
    %121 = source {handshake.bb = 7 : ui32, handshake.name = "source21"} : <>
    %122 = constant %121 {handshake.bb = 7 : ui32, handshake.name = "constant34", value = 4 : i32} : <>, <i32>
    %123 = shrui %113, %120 {handshake.bb = 7 : ui32, handshake.name = "shrui4"} : <i32>
    %124 = xori %123, %118 {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i32>
    %125 = shli %124, %122 {handshake.bb = 7 : ui32, handshake.name = "shli11"} : <i32>
    %126 = addi %124, %125 {handshake.bb = 7 : ui32, handshake.name = "addi12"} : <i32>
    %127 = addi %126, %114 {handshake.bb = 7 : ui32, handshake.name = "addi5"} : <i32>
    %128 = shrui %127, %116 {handshake.bb = 7 : ui32, handshake.name = "shrui5"} : <i32>
    %129 = xori %127, %128 {handshake.bb = 7 : ui32, handshake.name = "xori6"} : <i32>
    %130 = br %129 {handshake.bb = 7 : ui32, handshake.name = "br26"} : <i32>
    %131 = br %109 {handshake.bb = 7 : ui32, handshake.name = "br27"} : <i32>
    %132 = br %110 {handshake.bb = 7 : ui32, handshake.name = "br28"} : <i32>
    %133 = br %111 {handshake.bb = 7 : ui32, handshake.name = "br29"} : <i32>
    %134 = br %112 {handshake.bb = 7 : ui32, handshake.name = "br30"} : <i32>
    %135 = br %result_50 {handshake.bb = 7 : ui32, handshake.name = "br31"} : <>
    %136 = merge %trueResult_36 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %137 = merge %trueResult_38 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i32>
    %138 = merge %trueResult_40 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i32>
    %139 = merge %trueResult_42 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i32>
    %140 = merge %trueResult_44 {handshake.bb = 8 : ui32, handshake.name = "merge25"} : <i32>
    %141 = merge %trueResult_46 {handshake.bb = 8 : ui32, handshake.name = "merge26"} : <i32>
    %result_52, %index_53 = control_merge [%trueResult_48]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %142 = source {handshake.bb = 8 : ui32, handshake.name = "source22"} : <>
    %143 = constant %142 {handshake.bb = 8 : ui32, handshake.name = "constant35", value = 625341585 : i32} : <>, <i32>
    %144 = source {handshake.bb = 8 : ui32, handshake.name = "source23"} : <>
    %145 = constant %144 {handshake.bb = 8 : ui32, handshake.name = "constant36", value = 5 : i32} : <>, <i32>
    %146 = source {handshake.bb = 8 : ui32, handshake.name = "source24"} : <>
    %147 = constant %146 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 2 : i32} : <>, <i32>
    %148 = source {handshake.bb = 8 : ui32, handshake.name = "source25"} : <>
    %149 = constant %148 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 9 : i32} : <>, <i32>
    %150 = source {handshake.bb = 8 : ui32, handshake.name = "source26"} : <>
    %151 = constant %150 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = 1 : i32} : <>, <i32>
    %152 = shli %140, %149 {handshake.bb = 8 : ui32, handshake.name = "shli4"} : <i32>
    %153 = xori %140, %152 {handshake.bb = 8 : ui32, handshake.name = "xori7"} : <i32>
    %154 = shrui %153, %147 {handshake.bb = 8 : ui32, handshake.name = "shrui6"} : <i32>
    %155 = shli %141, %151 {handshake.bb = 8 : ui32, handshake.name = "shli5"} : <i32>
    %156 = addi %154, %155 {handshake.bb = 8 : ui32, handshake.name = "addi6"} : <i32>
    %157 = shli %156, %145 {handshake.bb = 8 : ui32, handshake.name = "shli6"} : <i32>
    %158 = xori %156, %157 {handshake.bb = 8 : ui32, handshake.name = "xori8"} : <i32>
    %159 = xori %158, %143 {handshake.bb = 8 : ui32, handshake.name = "xori9"} : <i32>
    %160 = br %159 {handshake.bb = 8 : ui32, handshake.name = "br32"} : <i32>
    %161 = br %136 {handshake.bb = 8 : ui32, handshake.name = "br33"} : <i32>
    %162 = br %137 {handshake.bb = 8 : ui32, handshake.name = "br34"} : <i32>
    %163 = br %138 {handshake.bb = 8 : ui32, handshake.name = "br35"} : <i32>
    %164 = br %139 {handshake.bb = 8 : ui32, handshake.name = "br36"} : <i32>
    %165 = br %result_52 {handshake.bb = 8 : ui32, handshake.name = "br37"} : <>
    %166 = mux %index_55 [%130, %160] {handshake.bb = 9 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %167 = mux %index_55 [%131, %161] {handshake.bb = 9 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %index_55 [%132, %162] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %index_55 [%133, %163] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = mux %index_55 [%134, %164] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_54, %index_55 = control_merge [%135, %165]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %171 = source {handshake.bb = 9 : ui32, handshake.name = "source27"} : <>
    %172 = constant %171 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = 2 : i32} : <>, <i32>
    %173 = addi %170, %172 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %174 = cmpi ne, %173, %168 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %174, %173 {handshake.bb = 9 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %174, %166 {handshake.bb = 9 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %174, %167 {handshake.bb = 9 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %174, %168 {handshake.bb = 9 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %174, %169 {handshake.bb = 9 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %174, %result_54 {handshake.bb = 9 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %175 = merge %falseResult_59 {handshake.bb = 10 : ui32, handshake.name = "merge27"} : <i32>
    %176 = merge %falseResult_61 {handshake.bb = 10 : ui32, handshake.name = "merge28"} : <i32>
    %177 = merge %falseResult_65 {handshake.bb = 10 : ui32, handshake.name = "merge29"} : <i32>
    %result_68, %index_69 = control_merge [%falseResult_67]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    %178 = source {handshake.bb = 10 : ui32, handshake.name = "source28"} : <>
    %179 = constant %178 {handshake.bb = 10 : ui32, handshake.name = "constant41", value = 2 : i32} : <>, <i32>
    %180 = addi %177, %179 {handshake.bb = 10 : ui32, handshake.name = "addi8"} : <i32>
    %181 = br %175 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i32>
    %182 = br %180 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i32>
    %183 = br %176 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <i32>
    %184 = br %result_68 {handshake.bb = 10 : ui32, handshake.name = "br41"} : <>
    %185 = mux %index_71 [%trueResult_4, %181] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = mux %index_71 [%trueResult_4, %182] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %187 = mux %index_71 [%trueResult_6, %181] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %188 = mux %index_71 [%trueResult_8, %183] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%trueResult_10, %184]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %189 = source {handshake.bb = 11 : ui32, handshake.name = "source29"} : <>
    %190 = constant %189 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = 0 : i32} : <>, <i32>
    %191 = cmpi ne, %188, %190 {handshake.bb = 11 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %191, %186 {handshake.bb = 11 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %191, %187 {handshake.bb = 11 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %191, %result_70 {handshake.bb = 11 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %trueResult_78, %falseResult_79 = cond_br %191, %185 {handshake.bb = 11 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %192 = merge %trueResult_72 {handshake.bb = 12 : ui32, handshake.name = "merge30"} : <i32>
    %193 = merge %trueResult_74 {handshake.bb = 12 : ui32, handshake.name = "merge31"} : <i32>
    %result_80, %index_81 = control_merge [%trueResult_76]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>] to <>, <i1>
    %194 = source {handshake.bb = 12 : ui32, handshake.name = "source30"} : <>
    %195 = constant %194 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 1 : i32} : <>, <i32>
    %196 = source {handshake.bb = 12 : ui32, handshake.name = "source31"} : <>
    %197 = constant %196 {handshake.bb = 12 : ui32, handshake.name = "constant44", value = 0 : i32} : <>, <i32>
    %198 = andi %193, %195 {handshake.bb = 12 : ui32, handshake.name = "andi3"} : <i32>
    %199 = cmpi eq, %198, %197 {handshake.bb = 12 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %199, %192 {handshake.bb = 12 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %199, %193 {handshake.bb = 12 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %199, %result_80 {handshake.bb = 12 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %200 = merge %falseResult_83 {handshake.bb = 13 : ui32, handshake.name = "merge32"} : <i32>
    %201 = merge %falseResult_85 {handshake.bb = 13 : ui32, handshake.name = "merge33"} : <i32>
    %result_88, %index_89 = control_merge [%falseResult_87]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>] to <>, <i1>
    %202 = source {handshake.bb = 13 : ui32, handshake.name = "source32"} : <>
    %203 = constant %202 {handshake.bb = 13 : ui32, handshake.name = "constant45", value = 13 : i32} : <>, <i32>
    %204 = source {handshake.bb = 13 : ui32, handshake.name = "source33"} : <>
    %205 = constant %204 {handshake.bb = 13 : ui32, handshake.name = "constant46", value = -306674912 : i32} : <>, <i32>
    %206 = source {handshake.bb = 13 : ui32, handshake.name = "source34"} : <>
    %207 = constant %206 {handshake.bb = 13 : ui32, handshake.name = "constant47", value = 1 : i32} : <>, <i32>
    %208 = source {handshake.bb = 13 : ui32, handshake.name = "source35"} : <>
    %209 = constant %208 {handshake.bb = 13 : ui32, handshake.name = "constant48", value = 4 : i32} : <>, <i32>
    %210 = shrui %201, %207 {handshake.bb = 13 : ui32, handshake.name = "shrui7"} : <i32>
    %211 = xori %210, %205 {handshake.bb = 13 : ui32, handshake.name = "xori10"} : <i32>
    %212 = shli %211, %209 {handshake.bb = 13 : ui32, handshake.name = "shli12"} : <i32>
    %213 = addi %211, %212 {handshake.bb = 13 : ui32, handshake.name = "addi13"} : <i32>
    %214 = addi %213, %200 {handshake.bb = 13 : ui32, handshake.name = "addi9"} : <i32>
    %215 = shrui %214, %203 {handshake.bb = 13 : ui32, handshake.name = "shrui8"} : <i32>
    %216 = xori %214, %215 {handshake.bb = 13 : ui32, handshake.name = "xori11"} : <i32>
    %217 = br %216 {handshake.bb = 13 : ui32, handshake.name = "br42"} : <i32>
    %218 = br %result_88 {handshake.bb = 13 : ui32, handshake.name = "br43"} : <>
    %219 = merge %trueResult_82 {handshake.bb = 14 : ui32, handshake.name = "merge34"} : <i32>
    %220 = merge %trueResult_84 {handshake.bb = 14 : ui32, handshake.name = "merge35"} : <i32>
    %result_90, %index_91 = control_merge [%trueResult_86]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>] to <>, <i1>
    %221 = source {handshake.bb = 14 : ui32, handshake.name = "source36"} : <>
    %222 = constant %221 {handshake.bb = 14 : ui32, handshake.name = "constant49", value = 625341585 : i32} : <>, <i32>
    %223 = source {handshake.bb = 14 : ui32, handshake.name = "source37"} : <>
    %224 = constant %223 {handshake.bb = 14 : ui32, handshake.name = "constant50", value = 5 : i32} : <>, <i32>
    %225 = source {handshake.bb = 14 : ui32, handshake.name = "source38"} : <>
    %226 = constant %225 {handshake.bb = 14 : ui32, handshake.name = "constant51", value = 2 : i32} : <>, <i32>
    %227 = source {handshake.bb = 14 : ui32, handshake.name = "source39"} : <>
    %228 = constant %227 {handshake.bb = 14 : ui32, handshake.name = "constant52", value = 9 : i32} : <>, <i32>
    %229 = source {handshake.bb = 14 : ui32, handshake.name = "source40"} : <>
    %230 = constant %229 {handshake.bb = 14 : ui32, handshake.name = "constant53", value = 1 : i32} : <>, <i32>
    %231 = shli %220, %228 {handshake.bb = 14 : ui32, handshake.name = "shli7"} : <i32>
    %232 = xori %220, %231 {handshake.bb = 14 : ui32, handshake.name = "xori12"} : <i32>
    %233 = shrui %232, %226 {handshake.bb = 14 : ui32, handshake.name = "shrui9"} : <i32>
    %234 = shli %219, %230 {handshake.bb = 14 : ui32, handshake.name = "shli8"} : <i32>
    %235 = addi %233, %234 {handshake.bb = 14 : ui32, handshake.name = "addi10"} : <i32>
    %236 = shli %235, %224 {handshake.bb = 14 : ui32, handshake.name = "shli9"} : <i32>
    %237 = xori %235, %236 {handshake.bb = 14 : ui32, handshake.name = "xori13"} : <i32>
    %238 = xori %237, %222 {handshake.bb = 14 : ui32, handshake.name = "xori14"} : <i32>
    %239 = br %238 {handshake.bb = 14 : ui32, handshake.name = "br44"} : <i32>
    %240 = br %result_90 {handshake.bb = 14 : ui32, handshake.name = "br45"} : <>
    %241 = mux %index_93 [%falseResult, %falseResult_79, %217, %239] {handshake.bb = 15 : ui32, handshake.name = "mux19"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %result_92, %index_93 = control_merge [%falseResult_3, %falseResult_77, %218, %240]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>, <>, <>, <>] to <>, <i2>
    end {handshake.bb = 15 : ui32, handshake.name = "end0"} %241, %arg2 : <i32>, <>
  }
}

