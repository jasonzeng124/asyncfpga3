module {
  handshake.func @nest3(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 74565 : i32} : <>, <i32>
    %2 = cmpi sgt, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %3 = mux %index [%trueResult, %trueResult_114] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%trueResult_0, %trueResult_116] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%trueResult_2, %trueResult_118] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%trueResult_4, %trueResult_120] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_122]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %8 = cmpi sgt, %6, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %8, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %8, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %8, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %8, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %8, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %8, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %9 = mux %index_21 [%trueResult_8, %trueResult_100] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %index_21 [%trueResult_10, %trueResult_102] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %index_21 [%trueResult_12, %trueResult_104] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %index_21 [%trueResult_14, %trueResult_106] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %index_21 [%trueResult_16, %trueResult_108] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_110]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %14 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %15 = constant %14 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %16 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %18 = xori %13, %9 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %19 = andi %18, %15 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i32>
    %20 = cmpi ugt, %19, %17 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %20, %11 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %20, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %20, %13 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %20, %9 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %20, %10 {handshake.bb = 2 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %20, %19 {handshake.bb = 2 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %20, %result_20 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %21 = merge %trueResult_22 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %22 = merge %trueResult_24 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %23 = merge %trueResult_26 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %24 = merge %trueResult_28 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %25 = merge %trueResult_30 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %26 = merge %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %result_36, %index_37 = control_merge [%trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %27 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %31 = constant %result_36 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %32 = addi %26, %30 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %33 = andi %26, %28 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %34 = cmpi ult, %32, %28 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %34, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %34, %25 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %34, %21 {handshake.bb = 3 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %34, %22 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %34, %23 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %34, %24 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %34, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %34, %result_36 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %34, %26 {handshake.bb = 3 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %35 = merge %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %36 = merge %falseResult_45 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %37 = merge %falseResult_47 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %38 = merge %falseResult_49 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %39 = merge %falseResult_41 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %40 = merge %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %41 = merge %falseResult_51 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %result_56, %index_57 = control_merge [%falseResult_53]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %42 = constant %result_56 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %43 = subi %40, %41 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %44 = br %42 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %45 = br %39 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %46 = br %35 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %47 = br %36 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %48 = br %37 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %49 = br %38 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %50 = br %41 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %51 = br %43 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %52 = br %result_56 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <>
    %53 = mux %index_59 [%44, %trueResult_60] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %index_59 [%45, %trueResult_62] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %index_59 [%46, %trueResult_64] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = mux %index_59 [%47, %trueResult_66] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = mux %index_59 [%48, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %index_59 [%49, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %index_59 [%50, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %index_59 [%51, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %result_58, %index_59 = control_merge [%52, %trueResult_76]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %61 = source {handshake.bb = 5 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %65 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 5 : i32} : <>, <i32>
    %67 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %69 = shrui %54, %66 {handshake.bb = 5 : ui32, handshake.name = "shrui0"} : <i32>
    %70 = xori %54, %69 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %71 = shli %57, %64 {handshake.bb = 5 : ui32, handshake.name = "shli0"} : <i32>
    %72 = shli %58, %62 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %73 = xori %71, %72 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %74 = xori %73, %53 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %75 = addi %70, %74 {handshake.bb = 5 : ui32, handshake.name = "addi1"} : <i32>
    %76 = addi %75, %68 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %77 = addi %53, %68 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i32>
    %78 = shrui %76, %66 {handshake.bb = 5 : ui32, handshake.name = "shrui1"} : <i32>
    %79 = xori %76, %78 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %80 = shli %57, %64 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %81 = shli %58, %62 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %82 = xori %80, %81 {handshake.bb = 5 : ui32, handshake.name = "xori5"} : <i32>
    %83 = xori %82, %77 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %84 = addi %79, %83 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %85 = addi %84, %68 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %86 = addi %53, %62 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %87 = cmpi ne, %86, %60 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %87, %86 {handshake.bb = 5 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %87, %85 {handshake.bb = 5 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %87, %55 {handshake.bb = 5 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %87, %56 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %87, %57 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %87, %58 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %87, %59 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %87, %60 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %87, %result_58 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <>
    %88 = mux %index_79 [%trueResult_38, %falseResult_63] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = mux %index_79 [%trueResult_38, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %index_79 [%trueResult_40, %falseResult_63] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %index_79 [%trueResult_42, %falseResult_65] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %index_79 [%trueResult_44, %falseResult_67] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %index_79 [%trueResult_46, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %94 = mux %index_79 [%trueResult_48, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %95 = mux %index_79 [%trueResult_50, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%trueResult_52, %falseResult_77]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %96 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %97 = constant %96 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %98 = cmpi ne, %95, %97 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_80, %falseResult_81 = cond_br %98, %91 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %98, %92 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %98, %93 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %98, %94 {handshake.bb = 6 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %98, %89 {handshake.bb = 6 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %98, %90 {handshake.bb = 6 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %98, %result_78 {handshake.bb = 6 : ui32, handshake.name = "cond_br50"} : <i1>, <>
    %trueResult_94, %falseResult_95 = cond_br %98, %88 {handshake.bb = 6 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %99 = merge %trueResult_80 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i32>
    %100 = merge %trueResult_82 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i32>
    %101 = merge %trueResult_84 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %102 = merge %trueResult_86 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %103 = merge %trueResult_88 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %104 = merge %trueResult_90 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %result_96, %index_97 = control_merge [%trueResult_92]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %105 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %106 = constant %105 {handshake.bb = 7 : ui32, handshake.name = "constant20", value = 2 : i32} : <>, <i32>
    %107 = source {handshake.bb = 7 : ui32, handshake.name = "source10"} : <>
    %108 = constant %107 {handshake.bb = 7 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %109 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %110 = constant %109 {handshake.bb = 7 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %111 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %112 = constant %111 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %113 = shrui %104, %110 {handshake.bb = 7 : ui32, handshake.name = "shrui2"} : <i32>
    %114 = xori %104, %113 {handshake.bb = 7 : ui32, handshake.name = "xori7"} : <i32>
    %115 = shli %101, %108 {handshake.bb = 7 : ui32, handshake.name = "shli4"} : <i32>
    %116 = shli %102, %106 {handshake.bb = 7 : ui32, handshake.name = "shli5"} : <i32>
    %117 = xori %115, %116 {handshake.bb = 7 : ui32, handshake.name = "xori8"} : <i32>
    %118 = xori %117, %103 {handshake.bb = 7 : ui32, handshake.name = "xori9"} : <i32>
    %119 = addi %114, %118 {handshake.bb = 7 : ui32, handshake.name = "addi7"} : <i32>
    %120 = addi %119, %112 {handshake.bb = 7 : ui32, handshake.name = "addi8"} : <i32>
    %121 = br %120 {handshake.bb = 7 : ui32, handshake.name = "br11"} : <i32>
    %122 = br %99 {handshake.bb = 7 : ui32, handshake.name = "br12"} : <i32>
    %123 = br %100 {handshake.bb = 7 : ui32, handshake.name = "br13"} : <i32>
    %124 = br %101 {handshake.bb = 7 : ui32, handshake.name = "br14"} : <i32>
    %125 = br %102 {handshake.bb = 7 : ui32, handshake.name = "br15"} : <i32>
    %126 = br %result_96 {handshake.bb = 7 : ui32, handshake.name = "br16"} : <>
    %127 = mux %index_99 [%falseResult_31, %falseResult_95, %121] {handshake.bb = 8 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %128 = mux %index_99 [%falseResult_23, %falseResult_81, %122] {handshake.bb = 8 : ui32, handshake.name = "mux26"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %129 = mux %index_99 [%falseResult_25, %falseResult_83, %123] {handshake.bb = 8 : ui32, handshake.name = "mux27"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %130 = mux %index_99 [%falseResult_27, %falseResult_85, %124] {handshake.bb = 8 : ui32, handshake.name = "mux28"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %131 = mux %index_99 [%falseResult_29, %falseResult_87, %125] {handshake.bb = 8 : ui32, handshake.name = "mux29"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_98, %index_99 = control_merge [%falseResult_35, %falseResult_93, %126]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>] to <>, <i2>
    %132 = source {handshake.bb = 8 : ui32, handshake.name = "source13"} : <>
    %133 = constant %132 {handshake.bb = 8 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %134 = addi %131, %133 {handshake.bb = 8 : ui32, handshake.name = "addi9"} : <i32>
    %135 = cmpi ne, %134, %129 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %135, %134 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %135, %127 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %135, %128 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %135, %129 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %135, %130 {handshake.bb = 8 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_110, %falseResult_111 = cond_br %135, %result_98 {handshake.bb = 8 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %136 = mux %index_113 [%falseResult_11, %falseResult_103] {handshake.bb = 9 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = mux %index_113 [%falseResult_13, %falseResult_105] {handshake.bb = 9 : ui32, handshake.name = "mux31"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %index_113 [%falseResult_15, %falseResult_107] {handshake.bb = 9 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %index_113 [%falseResult_17, %falseResult_109] {handshake.bb = 9 : ui32, handshake.name = "mux33"} : <i1>, [<i32>, <i32>] to <i32>
    %result_112, %index_113 = control_merge [%falseResult_19, %falseResult_111]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %140 = source {handshake.bb = 9 : ui32, handshake.name = "source14"} : <>
    %141 = constant %140 {handshake.bb = 9 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %142 = addi %139, %141 {handshake.bb = 9 : ui32, handshake.name = "addi10"} : <i32>
    %143 = cmpi ne, %142, %137 {handshake.bb = 9 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %143, %136 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %143, %142 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_118, %falseResult_119 = cond_br %143, %137 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %143, %138 {handshake.bb = 9 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_122, %falseResult_123 = cond_br %143, %result_112 {handshake.bb = 9 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %144 = mux %index_125 [%falseResult, %falseResult_115] {handshake.bb = 10 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %result_124, %index_125 = control_merge [%falseResult_7, %falseResult_123]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %144, %arg2 : <i32>, <>
  }
}

