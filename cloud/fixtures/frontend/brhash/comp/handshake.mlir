module {
  handshake.func @brhash(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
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
    %trueResult_4, %falseResult_5 = cond_br %12, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %12, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %12, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %12, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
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
    %25 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %26 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %27 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %28 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %29 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %30 = br %result_14 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %31 = mux %index_17 [%25, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_17 [%26, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_17 [%27, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %index_17 [%28, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %index_17 [%29, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%30, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 13 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = -306674912 : i32} : <>, <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 625341585 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 9 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 0 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %54 = andi %32, %49 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %55 = cmpi eq, %54, %51 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %56 = shli %32, %47 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %57 = xori %32, %56 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %58 = shrui %57, %45 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %59 = shli %31, %49 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %60 = addi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %61 = shli %60, %43 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %62 = xori %60, %61 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %63 = xori %62, %41 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %64 = shrui %32, %49 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %65 = xori %64, %39 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %66 = shli %65, %53 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %67 = addi %65, %66 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %68 = addi %67, %31 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %69 = shrui %68, %37 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %70 = xori %68, %69 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %71 = select %55[%63, %70] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %72 = addi %31, %49 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %73 = andi %71, %49 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i32>
    %74 = cmpi eq, %73, %51 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %75 = shli %71, %47 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %76 = xori %71, %75 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %77 = shrui %76, %45 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %78 = shli %72, %49 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %79 = addi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %80 = shli %79, %43 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %81 = xori %79, %80 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %82 = xori %81, %41 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %83 = shrui %71, %49 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %84 = xori %83, %39 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %85 = shli %84, %53 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %86 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %87 = addi %86, %72 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %88 = shrui %87, %37 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %89 = xori %87, %88 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %90 = select %74[%82, %89] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %91 = addi %31, %45 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %92 = cmpi ne, %91, %34 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %92, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %92, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %92, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %92, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %92, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %92, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %93 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %94 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %95 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %96 = source {handshake.bb = 4 : ui32, handshake.name = "source14"} : <>
    %97 = constant %96 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 2 : i32} : <>, <i32>
    %98 = addi %95, %97 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %99 = br %93 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %100 = br %98 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %101 = br %94 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %102 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <>
    %103 = mux %index_33 [%trueResult_4, %99] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %index_33 [%trueResult_4, %100] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %index_33 [%trueResult_6, %99] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %index_33 [%trueResult_8, %101] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_10, %102]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %107 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %108 = constant %107 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = 0 : i32} : <>, <i32>
    %109 = cmpi ne, %106, %108 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %109, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %109, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %109, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_40, %falseResult_41 = cond_br %109, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %110 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge8"} : <i32>
    %111 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %result_42, %index_43 = control_merge [%trueResult_38]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %112 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %113 = constant %112 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 13 : i32} : <>, <i32>
    %114 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %115 = constant %114 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = -306674912 : i32} : <>, <i32>
    %116 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %117 = constant %116 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 625341585 : i32} : <>, <i32>
    %118 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %119 = constant %118 {handshake.bb = 6 : ui32, handshake.name = "constant32", value = 5 : i32} : <>, <i32>
    %120 = source {handshake.bb = 6 : ui32, handshake.name = "source20"} : <>
    %121 = constant %120 {handshake.bb = 6 : ui32, handshake.name = "constant33", value = 2 : i32} : <>, <i32>
    %122 = source {handshake.bb = 6 : ui32, handshake.name = "source21"} : <>
    %123 = constant %122 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 9 : i32} : <>, <i32>
    %124 = source {handshake.bb = 6 : ui32, handshake.name = "source22"} : <>
    %125 = constant %124 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 1 : i32} : <>, <i32>
    %126 = source {handshake.bb = 6 : ui32, handshake.name = "source23"} : <>
    %127 = constant %126 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 0 : i32} : <>, <i32>
    %128 = source {handshake.bb = 6 : ui32, handshake.name = "source24"} : <>
    %129 = constant %128 {handshake.bb = 6 : ui32, handshake.name = "constant37", value = 4 : i32} : <>, <i32>
    %130 = andi %111, %125 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i32>
    %131 = cmpi eq, %130, %127 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i32>
    %132 = shli %111, %123 {handshake.bb = 6 : ui32, handshake.name = "shli7"} : <i32>
    %133 = xori %111, %132 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %134 = shrui %133, %121 {handshake.bb = 6 : ui32, handshake.name = "shrui7"} : <i32>
    %135 = shli %110, %125 {handshake.bb = 6 : ui32, handshake.name = "shli8"} : <i32>
    %136 = addi %134, %135 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %137 = shli %136, %119 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %138 = xori %136, %137 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %139 = xori %138, %117 {handshake.bb = 6 : ui32, handshake.name = "xori12"} : <i32>
    %140 = shrui %111, %125 {handshake.bb = 6 : ui32, handshake.name = "shrui8"} : <i32>
    %141 = xori %140, %115 {handshake.bb = 6 : ui32, handshake.name = "xori13"} : <i32>
    %142 = shli %141, %129 {handshake.bb = 6 : ui32, handshake.name = "shli12"} : <i32>
    %143 = addi %141, %142 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %144 = addi %143, %110 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %145 = shrui %144, %113 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %146 = xori %144, %145 {handshake.bb = 6 : ui32, handshake.name = "xori14"} : <i32>
    %147 = select %131[%139, %146] {handshake.bb = 6 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %148 = br %147 {handshake.bb = 6 : ui32, handshake.name = "br13"} : <i32>
    %149 = br %result_42 {handshake.bb = 6 : ui32, handshake.name = "br14"} : <>
    %150 = mux %index_45 [%falseResult, %falseResult_41, %148] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%falseResult_3, %falseResult_39, %149]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %150, %arg2 : <i32>, <>
  }
}

