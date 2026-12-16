module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %3 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %4 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %9 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %10 = addi %4, %8 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %11 = andi %4, %6 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %12 = cmpi ult, %10, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %12, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %12, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %12, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %12, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %13 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %15 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %16 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %19 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %20 = constant %result_14 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %21 = subi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %22 = addi %21, %17 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %23 = shrui %22, %19 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %24 = shli %23, %19 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %25 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %26 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %27 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %28 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %29 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %30 = br %result_14 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <>
    %31 = mux %index_17 [%25, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_17 [%26, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_17 [%27, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %index_17 [%28, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %index_17 [%29, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%30, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %42 = shli %31, %39 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %43 = xori %31, %42 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %44 = addi %43, %32 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %45 = addi %32, %41 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %46 = shli %44, %39 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %47 = xori %44, %46 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %48 = addi %47, %45 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %49 = addi %32, %37 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %50 = cmpi ne, %49, %34 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %50, %48 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %50, %49 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %50, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %50, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %50, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %50, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %51 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %52 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %53 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %54 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %55 = constant %54 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i32} : <>, <i32>
    %56 = addi %53, %55 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %57 = br %51 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %58 = br %56 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %59 = br %52 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %60 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %61 = mux %index_33 [%trueResult_4, %57] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = mux %index_33 [%trueResult_6, %57] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = mux %index_33 [%trueResult_4, %58] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %index_33 [%trueResult_8, %59] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_10, %60]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %65 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %66 = constant %65 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 7 : i32} : <>, <i32>
    %67 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %68 = constant %67 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 0 : i32} : <>, <i32>
    %69 = cmpi ne, %64, %68 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %70 = shli %62, %66 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %71 = xori %62, %70 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %72 = addi %71, %63 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %73 = select %69[%72, %61] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %74 = br %73 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i32>
    %75 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <>
    %76 = mux %index_35 [%falseResult, %74] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %75]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %77 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %78 = constant %77 {handshake.bb = 6 : ui32, handshake.name = "constant21", value = 255 : i32} : <>, <i32>
    %79 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %80 = constant %79 {handshake.bb = 6 : ui32, handshake.name = "constant22", value = 0 : i32} : <>, <i32>
    %81 = andi %76, %78 {handshake.bb = 6 : ui32, handshake.name = "andi1"} : <i32>
    %82 = cmpi ugt, %81, %80 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %82, %76 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %82, %81 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %82, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %83 = merge %trueResult_36 {handshake.bb = 7 : ui32, handshake.name = "merge8"} : <i32>
    %84 = merge %trueResult_38 {handshake.bb = 7 : ui32, handshake.name = "merge9"} : <i32>
    %result_42, %index_43 = control_merge [%trueResult_40]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %85 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %86 = constant %85 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %87 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %88 = constant %87 {handshake.bb = 7 : ui32, handshake.name = "constant24", value = -1 : i32} : <>, <i32>
    %89 = constant %result_42 {handshake.bb = 7 : ui32, handshake.name = "constant25", value = 0 : i32} : <>, <i32>
    %90 = addi %84, %88 {handshake.bb = 7 : ui32, handshake.name = "addi8"} : <i32>
    %91 = andi %84, %86 {handshake.bb = 7 : ui32, handshake.name = "andi2"} : <i32>
    %92 = cmpi ult, %90, %86 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %92, %89 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %92, %83 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %92, %91 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %92, %result_42 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_52, %falseResult_53 = cond_br %92, %84 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %93 = merge %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "merge10"} : <i32>
    %94 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge11"} : <i32>
    %95 = merge %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "merge12"} : <i32>
    %result_54, %index_55 = control_merge [%falseResult_51]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %96 = constant %result_54 {handshake.bb = 8 : ui32, handshake.name = "constant26", value = 0 : i32} : <>, <i32>
    %97 = subi %94, %95 {handshake.bb = 8 : ui32, handshake.name = "subi1"} : <i32>
    %98 = br %96 {handshake.bb = 8 : ui32, handshake.name = "br17"} : <i32>
    %99 = br %93 {handshake.bb = 8 : ui32, handshake.name = "br18"} : <i32>
    %100 = br %95 {handshake.bb = 8 : ui32, handshake.name = "br19"} : <i32>
    %101 = br %97 {handshake.bb = 8 : ui32, handshake.name = "br20"} : <i32>
    %102 = br %result_54 {handshake.bb = 8 : ui32, handshake.name = "br21"} : <>
    %103 = mux %index_57 [%98, %trueResult_58] {handshake.bb = 9 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %index_57 [%99, %trueResult_60] {handshake.bb = 9 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %index_57 [%100, %trueResult_62] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %index_57 [%101, %trueResult_64] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %result_56, %index_57 = control_merge [%102, %trueResult_66]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %107 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %108 = constant %107 {handshake.bb = 9 : ui32, handshake.name = "constant27", value = 40503 : i32} : <>, <i32>
    %109 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %110 = constant %109 {handshake.bb = 9 : ui32, handshake.name = "constant28", value = 3 : i32} : <>, <i32>
    %111 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %112 = constant %111 {handshake.bb = 9 : ui32, handshake.name = "constant29", value = 2 : i32} : <>, <i32>
    %113 = shrui %104, %110 {handshake.bb = 9 : ui32, handshake.name = "shrui1"} : <i32>
    %114 = xori %104, %113 {handshake.bb = 9 : ui32, handshake.name = "xori3"} : <i32>
    %115 = addi %114, %108 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %116 = shrui %115, %110 {handshake.bb = 9 : ui32, handshake.name = "shrui2"} : <i32>
    %117 = xori %115, %116 {handshake.bb = 9 : ui32, handshake.name = "xori4"} : <i32>
    %118 = addi %117, %108 {handshake.bb = 9 : ui32, handshake.name = "addi10"} : <i32>
    %119 = addi %103, %112 {handshake.bb = 9 : ui32, handshake.name = "addi11"} : <i32>
    %120 = cmpi ne, %119, %106 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %120, %119 {handshake.bb = 9 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %120, %118 {handshake.bb = 9 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %120, %105 {handshake.bb = 9 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %120, %106 {handshake.bb = 9 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %120, %result_56 {handshake.bb = 9 : ui32, handshake.name = "cond_br32"} : <i1>, <>
    %121 = mux %index_69 [%trueResult_44, %falseResult_61] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %index_69 [%trueResult_46, %falseResult_61] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %index_69 [%trueResult_48, %falseResult_63] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%trueResult_50, %falseResult_67]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %124 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %125 = constant %124 {handshake.bb = 10 : ui32, handshake.name = "constant30", value = 40503 : i32} : <>, <i32>
    %126 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %127 = constant %126 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 3 : i32} : <>, <i32>
    %128 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %129 = constant %128 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %130 = cmpi ne, %123, %129 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %131 = shrui %122, %127 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %132 = xori %122, %131 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %133 = addi %132, %125 {handshake.bb = 10 : ui32, handshake.name = "addi12"} : <i32>
    %134 = select %130[%133, %121] {handshake.bb = 10 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %135 = br %134 {handshake.bb = 10 : ui32, handshake.name = "br22"} : <i32>
    %136 = br %result_68 {handshake.bb = 10 : ui32, handshake.name = "br23"} : <>
    %137 = mux %index_71 [%falseResult_37, %135] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%falseResult_41, %136]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 11 : ui32, handshake.name = "end0"} %137, %arg2 : <i32>, <>
  }
}

