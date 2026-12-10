module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 1013904242 : i32} : <>, <i32>
    %3 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = 1779033703 : i32} : <>, <i32>
    %4 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %5, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %5, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %5, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %5, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %5, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %6 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %9 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1779033703 : i32} : <>, <i32>
    %10 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1013904242 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %15 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %16 = addi %7, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %7, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %18 = cmpi ult, %16, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %18, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %18, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %18, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %18, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %18, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %18, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %18, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %18, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %19 = merge %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %20 = merge %falseResult_25 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %21 = merge %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_26, %index_27 = control_merge [%falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %22 = constant %result_26 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %23 = constant %result_26 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1779033703 : i32} : <>, <i32>
    %24 = constant %result_26 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 1013904242 : i32} : <>, <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = -2 : i32} : <>, <i32>
    %27 = constant %result_26 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %28 = subi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %29 = addi %28, %26 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %30 = br %27 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %31 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %32 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %33 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %34 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %35 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %36 = br %29 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %37 = br %result_26 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <>
    %38 = mux %index_29 [%30, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %index_29 [%31, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %index_29 [%32, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %index_29 [%33, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %index_29 [%34, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %index_29 [%35, %trueResult_40] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %index_29 [%36, %trueResult_42] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_28, %index_29 = control_merge [%37, %trueResult_44]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 2 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %49 = xori %41, %42 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %50 = addi %40, %49 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %51 = shrui %39, %48 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %52 = addi %50, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %53 = xori %42, %39 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %54 = addi %41, %53 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %55 = shrui %52, %48 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %56 = addi %54, %55 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %57 = addi %38, %46 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %58 = cmpi ne, %38, %44 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %58, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %58, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %58, %42 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %58, %39 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %58, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %58, %43 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %58, %44 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %58, %result_28 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %59 = mux %index_47 [%trueResult_10, %falseResult_39] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %index_47 [%trueResult_10, %falseResult_35] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = mux %index_47 [%trueResult_10, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = mux %index_47 [%trueResult_10, %falseResult_33] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = mux %index_47 [%trueResult_12, %falseResult_33] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %index_47 [%trueResult_14, %falseResult_35] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = mux %index_47 [%trueResult_16, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %index_47 [%trueResult_18, %falseResult_39] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = mux %index_47 [%trueResult_20, %falseResult_41] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%trueResult_22, %falseResult_45]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %68 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 0 : i32} : <>, <i32>
    %70 = cmpi ne, %67, %69 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %70, %63 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %70, %64 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %70, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %70, %66 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %70, %result_46 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %70, %59 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %70, %61 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %70, %60 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %70, %62 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %71 = merge %trueResult_48 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %72 = merge %trueResult_50 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i32>
    %73 = merge %trueResult_52 {handshake.bb = 5 : ui32, handshake.name = "merge7"} : <i32>
    %74 = merge %trueResult_54 {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i32>
    %result_66, %index_67 = control_merge [%trueResult_56]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %75 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %76 = constant %75 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %77 = xori %73, %74 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %78 = addi %72, %77 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %79 = shrui %71, %76 {handshake.bb = 5 : ui32, handshake.name = "shrui2"} : <i32>
    %80 = addi %78, %79 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %81 = br %71 {handshake.bb = 5 : ui32, handshake.name = "br10"} : <i32>
    %82 = br %74 {handshake.bb = 5 : ui32, handshake.name = "br11"} : <i32>
    %83 = br %73 {handshake.bb = 5 : ui32, handshake.name = "br12"} : <i32>
    %84 = br %80 {handshake.bb = 5 : ui32, handshake.name = "br13"} : <i32>
    %85 = br %result_66 {handshake.bb = 5 : ui32, handshake.name = "br14"} : <>
    %86 = mux %index_69 [%falseResult_5, %falseResult_59, %81] {handshake.bb = 6 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %87 = mux %index_69 [%falseResult_7, %falseResult_61, %82] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %88 = mux %index_69 [%falseResult, %falseResult_63, %83] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %89 = mux %index_69 [%falseResult_9, %falseResult_65, %84] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%falseResult_3, %falseResult_57, %85]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %90 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %91 = constant %90 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %92 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %93 = constant %92 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %94 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %95 = constant %94 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %96 = shli %87, %95 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %97 = shli %86, %91 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %98 = xori %96, %97 {handshake.bb = 6 : ui32, handshake.name = "xori3"} : <i32>
    %99 = shli %89, %93 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %100 = xori %98, %99 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %101 = xori %100, %88 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %101, %arg2 : <i32>, <>
  }
}

