module {
  handshake.func @nest3(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %2 = constant %1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -1 : i32} : <>, <i32>
    %3 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 74565 : i32} : <>, <i32>
    %4 = cmpi sgt, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = addi %arg1, %2 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %6 = addi %arg0, %2 {handshake.bb = 0 : ui32, handshake.name = "addi1"} : <i32>
    %trueResult, %falseResult = cond_br %4, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %4, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %4, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %4, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %4, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %4, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %7 = mux %index [%trueResult, %trueResult_128] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %index [%trueResult_0, %trueResult_130] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %index [%trueResult_2, %trueResult_132] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %index [%trueResult_4, %trueResult_134] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %index [%trueResult_6, %trueResult_136] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_8, %trueResult_138]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %13 = cmpi sgt, %9, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %13, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %13, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %13, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %13, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %13, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %13, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %13, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %14 = mux %index_25 [%trueResult_10, %trueResult_112] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %index_25 [%trueResult_12, %trueResult_114] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %index_25 [%trueResult_14, %trueResult_116] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %index_25 [%trueResult_16, %trueResult_118] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %index_25 [%trueResult_18, %trueResult_120] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_25 [%trueResult_20, %trueResult_122] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%trueResult_22, %trueResult_124]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %21 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %24 = xori %19, %14 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %25 = andi %24, %21 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i32>
    %26 = cmpi ugt, %25, %23 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %26, %16 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %26, %17 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %26, %18 {handshake.bb = 2 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %26, %19 {handshake.bb = 2 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %26, %14 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %26, %15 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %26, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %26, %result_24 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %27 = merge %trueResult_26 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %28 = merge %trueResult_28 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %29 = merge %trueResult_30 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %30 = merge %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %31 = merge %trueResult_34 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %32 = merge %trueResult_36 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %33 = merge %trueResult_38 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %result_42, %index_43 = control_merge [%trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %38 = constant %result_42 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %39 = addi %33, %37 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %40 = andi %33, %35 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %41 = cmpi ult, %39, %35 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %41, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %41, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %41, %27 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %41, %28 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %41, %29 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %41, %30 {handshake.bb = 3 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %41, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %41, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %41, %result_42 {handshake.bb = 3 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %41, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %42 = merge %falseResult_49 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %43 = merge %falseResult_51 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %44 = merge %falseResult_53 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %45 = merge %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %46 = merge %falseResult_57 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %47 = merge %falseResult_47 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %48 = merge %falseResult_63 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %49 = merge %falseResult_59 {handshake.bb = 4 : ui32, handshake.name = "merge14"} : <i32>
    %result_64, %index_65 = control_merge [%falseResult_61]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %50 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = -2 : i32} : <>, <i32>
    %52 = constant %result_64 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 0 : i32} : <>, <i32>
    %53 = subi %48, %49 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %54 = addi %53, %51 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %55 = br %52 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %56 = br %47 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %57 = br %42 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %58 = br %43 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %59 = br %44 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %60 = br %45 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %61 = br %46 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %62 = br %49 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %63 = br %54 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %64 = br %result_64 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <>
    %65 = mux %index_67 [%55, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %index_67 [%56, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = mux %index_67 [%57, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = mux %index_67 [%58, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = mux %index_67 [%59, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = mux %index_67 [%60, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = mux %index_67 [%61, %trueResult_80] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = mux %index_67 [%62, %trueResult_82] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = mux %index_67 [%63, %trueResult_84] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %result_66, %index_67 = control_merge [%64, %trueResult_86]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %74 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %75 = constant %74 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %76 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %77 = constant %76 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %78 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %79 = constant %78 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %80 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %81 = constant %80 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %82 = shrui %66, %79 {handshake.bb = 5 : ui32, handshake.name = "shrui0"} : <i32>
    %83 = xori %66, %82 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %84 = shli %70, %77 {handshake.bb = 5 : ui32, handshake.name = "shli0"} : <i32>
    %85 = shli %71, %75 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %86 = xori %84, %85 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %87 = xori %86, %65 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %88 = addi %83, %87 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %89 = addi %88, %81 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %90 = addi %65, %81 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %91 = shrui %89, %79 {handshake.bb = 5 : ui32, handshake.name = "shrui1"} : <i32>
    %92 = xori %89, %91 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %93 = shli %70, %77 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %94 = shli %71, %75 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %95 = xori %93, %94 {handshake.bb = 5 : ui32, handshake.name = "xori5"} : <i32>
    %96 = xori %95, %90 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %97 = addi %92, %96 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %98 = addi %97, %81 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %99 = addi %65, %75 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %100 = cmpi ne, %65, %73 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %100, %99 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %100, %98 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %100, %67 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %100, %68 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %100, %69 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %100, %70 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %100, %71 {handshake.bb = 5 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %100, %72 {handshake.bb = 5 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %100, %73 {handshake.bb = 5 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %100, %result_66 {handshake.bb = 5 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %101 = mux %index_89 [%trueResult_44, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %index_89 [%trueResult_44, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %index_89 [%trueResult_46, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %index_89 [%trueResult_48, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %index_89 [%trueResult_50, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %index_89 [%trueResult_52, %falseResult_77] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %index_89 [%trueResult_54, %falseResult_79] {handshake.bb = 6 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %index_89 [%trueResult_56, %falseResult_81] {handshake.bb = 6 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %index_89 [%trueResult_58, %falseResult_83] {handshake.bb = 6 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %result_88, %index_89 = control_merge [%trueResult_60, %falseResult_87]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %110 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %111 = constant %110 {handshake.bb = 6 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %112 = cmpi ne, %109, %111 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %112, %104 {handshake.bb = 6 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %112, %105 {handshake.bb = 6 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %112, %106 {handshake.bb = 6 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %112, %107 {handshake.bb = 6 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %112, %108 {handshake.bb = 6 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %112, %102 {handshake.bb = 6 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %112, %103 {handshake.bb = 6 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %112, %result_88 {handshake.bb = 6 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %trueResult_106, %falseResult_107 = cond_br %112, %101 {handshake.bb = 6 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %113 = merge %trueResult_90 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %114 = merge %trueResult_92 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %115 = merge %trueResult_94 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %116 = merge %trueResult_96 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %117 = merge %trueResult_98 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %118 = merge %trueResult_100 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %119 = merge %trueResult_102 {handshake.bb = 7 : ui32, handshake.name = "merge21"} : <i32>
    %result_108, %index_109 = control_merge [%trueResult_104]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %120 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %121 = constant %120 {handshake.bb = 7 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %122 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %123 = constant %122 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %124 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %125 = constant %124 {handshake.bb = 7 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %126 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %127 = constant %126 {handshake.bb = 7 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %128 = shrui %119, %125 {handshake.bb = 7 : ui32, handshake.name = "shrui2"} : <i32>
    %129 = xori %119, %128 {handshake.bb = 7 : ui32, handshake.name = "xori7"} : <i32>
    %130 = shli %116, %123 {handshake.bb = 7 : ui32, handshake.name = "shli4"} : <i32>
    %131 = shli %117, %121 {handshake.bb = 7 : ui32, handshake.name = "shli5"} : <i32>
    %132 = xori %130, %131 {handshake.bb = 7 : ui32, handshake.name = "xori8"} : <i32>
    %133 = xori %132, %118 {handshake.bb = 7 : ui32, handshake.name = "xori9"} : <i32>
    %134 = addi %129, %133 {handshake.bb = 7 : ui32, handshake.name = "addi10"} : <i32>
    %135 = addi %134, %127 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i32>
    %136 = br %135 {handshake.bb = 7 : ui32, handshake.name = "br12"} : <i32>
    %137 = br %113 {handshake.bb = 7 : ui32, handshake.name = "br13"} : <i32>
    %138 = br %114 {handshake.bb = 7 : ui32, handshake.name = "br14"} : <i32>
    %139 = br %115 {handshake.bb = 7 : ui32, handshake.name = "br15"} : <i32>
    %140 = br %116 {handshake.bb = 7 : ui32, handshake.name = "br16"} : <i32>
    %141 = br %117 {handshake.bb = 7 : ui32, handshake.name = "br17"} : <i32>
    %142 = br %result_108 {handshake.bb = 7 : ui32, handshake.name = "br18"} : <>
    %143 = mux %index_111 [%falseResult_37, %falseResult_107, %136] {handshake.bb = 8 : ui32, handshake.name = "mux29"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %144 = mux %index_111 [%falseResult_27, %falseResult_91, %137] {handshake.bb = 8 : ui32, handshake.name = "mux30"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %145 = mux %index_111 [%falseResult_29, %falseResult_93, %138] {handshake.bb = 8 : ui32, handshake.name = "mux31"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %146 = mux %index_111 [%falseResult_31, %falseResult_95, %139] {handshake.bb = 8 : ui32, handshake.name = "mux32"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %147 = mux %index_111 [%falseResult_33, %falseResult_97, %140] {handshake.bb = 8 : ui32, handshake.name = "mux33"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %148 = mux %index_111 [%falseResult_35, %falseResult_99, %141] {handshake.bb = 8 : ui32, handshake.name = "mux34"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_110, %index_111 = control_merge [%falseResult_41, %falseResult_105, %142]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>] to <>, <i2>
    %149 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %150 = constant %149 {handshake.bb = 8 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %151 = addi %148, %150 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i32>
    %152 = cmpi ne, %148, %145 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %152, %151 {handshake.bb = 8 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %152, %143 {handshake.bb = 8 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %152, %144 {handshake.bb = 8 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_118, %falseResult_119 = cond_br %152, %145 {handshake.bb = 8 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %152, %146 {handshake.bb = 8 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %trueResult_122, %falseResult_123 = cond_br %152, %147 {handshake.bb = 8 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %152, %result_110 {handshake.bb = 8 : ui32, handshake.name = "cond_br64"} : <i1>, <>
    %153 = mux %index_127 [%falseResult_13, %falseResult_115] {handshake.bb = 9 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %index_127 [%falseResult_15, %falseResult_117] {handshake.bb = 9 : ui32, handshake.name = "mux36"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %index_127 [%falseResult_17, %falseResult_119] {handshake.bb = 9 : ui32, handshake.name = "mux37"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = mux %index_127 [%falseResult_19, %falseResult_121] {handshake.bb = 9 : ui32, handshake.name = "mux38"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = mux %index_127 [%falseResult_21, %falseResult_123] {handshake.bb = 9 : ui32, handshake.name = "mux39"} : <i1>, [<i32>, <i32>] to <i32>
    %result_126, %index_127 = control_merge [%falseResult_23, %falseResult_125]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %158 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %159 = constant %158 {handshake.bb = 9 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %160 = addi %157, %159 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i32>
    %161 = cmpi ne, %157, %156 {handshake.bb = 9 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %161, %153 {handshake.bb = 9 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_130, %falseResult_131 = cond_br %161, %160 {handshake.bb = 9 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %161, %154 {handshake.bb = 9 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    %trueResult_134, %falseResult_135 = cond_br %161, %155 {handshake.bb = 9 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    %trueResult_136, %falseResult_137 = cond_br %161, %156 {handshake.bb = 9 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    %trueResult_138, %falseResult_139 = cond_br %161, %result_126 {handshake.bb = 9 : ui32, handshake.name = "cond_br70"} : <i1>, <>
    %162 = mux %index_141 [%falseResult, %falseResult_129] {handshake.bb = 10 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_140, %index_141 = control_merge [%falseResult_9, %falseResult_139]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %162, %arg2 : <i32>, <>
  }
}

