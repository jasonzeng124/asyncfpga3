module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %3 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %4 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %7 = cmpi eq, %4, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %7, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %7, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %7, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %8 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %9 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %10 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %12 = constant %result_10 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %13 = ori %8, %9 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i32>
    %14 = andi %13, %11 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i32>
    %15 = cmpi eq, %14, %12 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %15, %8 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %15, %9 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %15, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %15, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %16 = mux %index_21 [%trueResult_12, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %index_21 [%trueResult_14, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %index_21 [%trueResult_16, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %19 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %22 = constant %21 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %23 = shrsi %16, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %24 = shrsi %17, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %25 = addi %18, %20 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %26 = ori %23, %24 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %27 = andi %26, %20 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %28 = cmpi eq, %27, %22 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %28, %18 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %28, %23 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %28, %24 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %28, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %28, %25 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %29 = merge %trueResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %30 = merge %trueResult_24 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %31 = merge %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_28]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %32 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %33 = constant %32 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %34 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %35 = constant %34 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %36 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %37 = constant %36 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %38 = shrsi %30, %35 {handshake.bb = 4 : ui32, handshake.name = "shrsi2"} : <i32>
    %39 = shrsi %31, %35 {handshake.bb = 4 : ui32, handshake.name = "shrsi3"} : <i32>
    %40 = addi %29, %33 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %41 = ori %38, %39 {handshake.bb = 4 : ui32, handshake.name = "ori2"} : <i32>
    %42 = andi %41, %35 {handshake.bb = 4 : ui32, handshake.name = "andi2"} : <i32>
    %43 = cmpi eq, %42, %37 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %43, %38 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %43, %39 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %43, %40 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %43, %result_32 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %44 = mux %index_43 [%falseResult_17, %falseResult_31, %falseResult_39] {handshake.bb = 5 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %45 = mux %index_43 [%falseResult_15, %falseResult_27, %falseResult_37] {handshake.bb = 5 : ui32, handshake.name = "mux4"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %46 = mux %index_43 [%falseResult_13, %falseResult_25, %falseResult_35] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_42, %index_43 = control_merge [%falseResult_19, %falseResult_29, %falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>] to <>, <i2>
    %47 = br %46 {handshake.bb = 5 : ui32, handshake.name = "br4"} : <i32>
    %48 = br %44 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %49 = br %45 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %50 = br %result_42 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %51 = mux %index_45 [%47, %falseResult_67] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %index_45 [%48, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %index_45 [%49, %falseResult_63] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%50, %falseResult_65]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %54 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %55 = constant %54 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %57 = constant %56 {handshake.bb = 6 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %58 = cmpi slt, %51, %55 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %59 = andi %51, %55 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i32>
    %60 = cmpi ne, %59, %57 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i32>
    %61 = ori %60, %58 {handshake.bb = 6 : ui32, handshake.name = "ori3"} : <i1>
    %62 = shrsi %51, %55 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %61, %51 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %61, %52 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %61, %53 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %61, %result_44 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %61, %62 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %63 = merge %falseResult_49 {handshake.bb = 7 : ui32, handshake.name = "merge7"} : <i32>
    %64 = merge %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "merge8"} : <i32>
    %65 = merge %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "merge9"} : <i32>
    %result_56, %index_57 = control_merge [%falseResult_53]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %66 = source {handshake.bb = 7 : ui32, handshake.name = "source10"} : <>
    %67 = constant %66 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %69 = constant %68 {handshake.bb = 7 : ui32, handshake.name = "constant15", value = 0 : i32} : <>, <i32>
    %70 = cmpi slt, %65, %67 {handshake.bb = 7 : ui32, handshake.name = "cmpi7"} : <i32>
    %71 = andi %65, %67 {handshake.bb = 7 : ui32, handshake.name = "andi4"} : <i32>
    %72 = cmpi ne, %71, %69 {handshake.bb = 7 : ui32, handshake.name = "cmpi8"} : <i32>
    %73 = ori %72, %70 {handshake.bb = 7 : ui32, handshake.name = "ori4"} : <i1>
    %74 = shrsi %65, %67 {handshake.bb = 7 : ui32, handshake.name = "shrsi5"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %73, %65 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %73, %63 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %73, %64 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %73, %result_56 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %73, %74 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %75 = mux %index_69 [%trueResult_46, %trueResult_58] {handshake.bb = 8 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = mux %index_69 [%trueResult_48, %trueResult_60] {handshake.bb = 8 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %index_69 [%trueResult_50, %trueResult_62] {handshake.bb = 8 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%trueResult_52, %trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    %78 = br %77 {handshake.bb = 8 : ui32, handshake.name = "br8"} : <i32>
    %79 = br %76 {handshake.bb = 8 : ui32, handshake.name = "br9"} : <i32>
    %80 = br %75 {handshake.bb = 8 : ui32, handshake.name = "br10"} : <i32>
    %81 = br %result_68 {handshake.bb = 8 : ui32, handshake.name = "br11"} : <>
    %82 = mux %index_71 [%78, %falseResult_93] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %83 = mux %index_71 [%79, %falseResult_87] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %84 = mux %index_71 [%80, %falseResult_89] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%81, %falseResult_91]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %85 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %86 = constant %85 {handshake.bb = 9 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %87 = source {handshake.bb = 9 : ui32, handshake.name = "source13"} : <>
    %88 = constant %87 {handshake.bb = 9 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %89 = cmpi slt, %82, %86 {handshake.bb = 9 : ui32, handshake.name = "cmpi9"} : <i32>
    %90 = andi %82, %86 {handshake.bb = 9 : ui32, handshake.name = "andi5"} : <i32>
    %91 = cmpi ne, %90, %88 {handshake.bb = 9 : ui32, handshake.name = "cmpi10"} : <i32>
    %92 = ori %91, %89 {handshake.bb = 9 : ui32, handshake.name = "ori5"} : <i1>
    %93 = shrsi %82, %86 {handshake.bb = 9 : ui32, handshake.name = "shrsi6"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %92, %82 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %92, %83 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %92, %84 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %92, %result_70 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %92, %93 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %94 = merge %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "merge10"} : <i32>
    %95 = merge %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "merge11"} : <i32>
    %96 = merge %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "merge12"} : <i32>
    %result_82, %index_83 = control_merge [%falseResult_79]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    %97 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %98 = constant %97 {handshake.bb = 10 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %99 = source {handshake.bb = 10 : ui32, handshake.name = "source15"} : <>
    %100 = constant %99 {handshake.bb = 10 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %101 = cmpi slt, %96, %98 {handshake.bb = 10 : ui32, handshake.name = "cmpi11"} : <i32>
    %102 = andi %96, %98 {handshake.bb = 10 : ui32, handshake.name = "andi6"} : <i32>
    %103 = cmpi ne, %102, %100 {handshake.bb = 10 : ui32, handshake.name = "cmpi12"} : <i32>
    %104 = ori %103, %101 {handshake.bb = 10 : ui32, handshake.name = "ori6"} : <i1>
    %105 = shrsi %96, %98 {handshake.bb = 10 : ui32, handshake.name = "shrsi7"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %104, %96 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %104, %94 {handshake.bb = 10 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %104, %95 {handshake.bb = 10 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %104, %result_82 {handshake.bb = 10 : ui32, handshake.name = "cond_br50"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %104, %105 {handshake.bb = 10 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %106 = mux %index_95 [%trueResult_72, %trueResult_84] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %index_95 [%trueResult_74, %trueResult_86] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %index_95 [%trueResult_76, %trueResult_88] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%trueResult_78, %trueResult_90]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %109 = source {handshake.bb = 11 : ui32, handshake.name = "source16"} : <>
    %110 = constant %109 {handshake.bb = 11 : ui32, handshake.name = "constant20", value = 0 : i32} : <>, <i32>
    %111 = cmpi eq, %108, %110 {handshake.bb = 11 : ui32, handshake.name = "cmpi13"} : <i32>
    %trueResult_96, %falseResult_97 = cond_br %111, %106 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %111, %107 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %111, %result_94 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <>
    %trueResult_102, %falseResult_103 = cond_br %111, %108 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    %112 = mux %index_105 [%trueResult_118, %trueResult_132] {handshake.bb = 12 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %index_105 [%trueResult_120, %trueResult_134] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %index_105 [%trueResult_122, %trueResult_136] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = mux %index_105 [%trueResult_124, %trueResult_138] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%trueResult_126, %trueResult_140]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %116 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %117 = constant %116 {handshake.bb = 12 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %118 = cmpi slt, %114, %115 {handshake.bb = 12 : ui32, handshake.name = "cmpi14"} : <i32>
    %119 = select %118[%114, %115] {handshake.bb = 12 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %120 = cmpi eq, %112, %117 {handshake.bb = 12 : ui32, handshake.name = "cmpi15"} : <i32>
    %trueResult_106, %falseResult_107 = cond_br %120, %119 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %120, %113 {handshake.bb = 12 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %trueResult_110, %falseResult_111 = cond_br %120, %result_104 {handshake.bb = 12 : ui32, handshake.name = "cond_br58"} : <i1>, <>
    %trueResult_112, %falseResult_113 = cond_br %120, %112 {handshake.bb = 12 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %121 = mux %index_115 [%falseResult_103, %falseResult_113] {handshake.bb = 13 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %index_115 [%falseResult_97, %falseResult_107] {handshake.bb = 13 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %index_115 [%falseResult_99, %falseResult_109] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %result_114, %index_115 = control_merge [%falseResult_101, %falseResult_111]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    %124 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %125 = constant %124 {handshake.bb = 13 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %126 = source {handshake.bb = 13 : ui32, handshake.name = "source19"} : <>
    %127 = constant %126 {handshake.bb = 13 : ui32, handshake.name = "constant23", value = 0 : i32} : <>, <i32>
    %128 = subi %121, %122 {handshake.bb = 13 : ui32, handshake.name = "subi0"} : <i32>
    %129 = cmpi sgt, %128, %125 {handshake.bb = 13 : ui32, handshake.name = "cmpi16"} : <i32>
    %130 = subi %127, %128 {handshake.bb = 13 : ui32, handshake.name = "subi1"} : <i32>
    %131 = select %129[%128, %130] {handshake.bb = 13 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %132 = br %131 {handshake.bb = 13 : ui32, handshake.name = "br12"} : <i32>
    %133 = br %123 {handshake.bb = 13 : ui32, handshake.name = "br13"} : <i32>
    %134 = br %121 {handshake.bb = 13 : ui32, handshake.name = "br14"} : <i32>
    %135 = br %122 {handshake.bb = 13 : ui32, handshake.name = "br15"} : <i32>
    %136 = br %result_114 {handshake.bb = 13 : ui32, handshake.name = "br16"} : <>
    %137 = mux %index_117 [%132, %falseResult_143] {handshake.bb = 14 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %index_117 [%133, %falseResult_135] {handshake.bb = 14 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %index_117 [%134, %falseResult_137] {handshake.bb = 14 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %index_117 [%135, %falseResult_139] {handshake.bb = 14 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %result_116, %index_117 = control_merge [%136, %falseResult_141]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>, <>] to <>, <i1>
    %141 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %142 = constant %141 {handshake.bb = 14 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %143 = source {handshake.bb = 14 : ui32, handshake.name = "source21"} : <>
    %144 = constant %143 {handshake.bb = 14 : ui32, handshake.name = "constant25", value = 0 : i32} : <>, <i32>
    %145 = cmpi slt, %137, %142 {handshake.bb = 14 : ui32, handshake.name = "cmpi17"} : <i32>
    %146 = andi %137, %142 {handshake.bb = 14 : ui32, handshake.name = "andi7"} : <i32>
    %147 = cmpi ne, %146, %144 {handshake.bb = 14 : ui32, handshake.name = "cmpi18"} : <i32>
    %148 = ori %147, %145 {handshake.bb = 14 : ui32, handshake.name = "ori7"} : <i1>
    %149 = shrsi %137, %142 {handshake.bb = 14 : ui32, handshake.name = "shrsi8"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %148, %137 {handshake.bb = 14 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %148, %138 {handshake.bb = 14 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_122, %falseResult_123 = cond_br %148, %139 {handshake.bb = 14 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %148, %140 {handshake.bb = 14 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    %trueResult_126, %falseResult_127 = cond_br %148, %result_116 {handshake.bb = 14 : ui32, handshake.name = "cond_br64"} : <i1>, <>
    %trueResult_128, %falseResult_129 = cond_br %148, %149 {handshake.bb = 14 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %150 = merge %falseResult_121 {handshake.bb = 15 : ui32, handshake.name = "merge13"} : <i32>
    %151 = merge %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "merge14"} : <i32>
    %152 = merge %falseResult_125 {handshake.bb = 15 : ui32, handshake.name = "merge15"} : <i32>
    %153 = merge %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "merge16"} : <i32>
    %result_130, %index_131 = control_merge [%falseResult_127]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>] to <>, <i1>
    %154 = source {handshake.bb = 15 : ui32, handshake.name = "source22"} : <>
    %155 = constant %154 {handshake.bb = 15 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %156 = source {handshake.bb = 15 : ui32, handshake.name = "source23"} : <>
    %157 = constant %156 {handshake.bb = 15 : ui32, handshake.name = "constant27", value = 0 : i32} : <>, <i32>
    %158 = cmpi slt, %153, %155 {handshake.bb = 15 : ui32, handshake.name = "cmpi19"} : <i32>
    %159 = andi %153, %155 {handshake.bb = 15 : ui32, handshake.name = "andi8"} : <i32>
    %160 = cmpi ne, %159, %157 {handshake.bb = 15 : ui32, handshake.name = "cmpi20"} : <i32>
    %161 = ori %160, %158 {handshake.bb = 15 : ui32, handshake.name = "ori8"} : <i1>
    %162 = shrsi %153, %155 {handshake.bb = 15 : ui32, handshake.name = "shrsi9"} : <i32>
    %trueResult_132, %falseResult_133 = cond_br %161, %153 {handshake.bb = 15 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    %trueResult_134, %falseResult_135 = cond_br %161, %150 {handshake.bb = 15 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    %trueResult_136, %falseResult_137 = cond_br %161, %151 {handshake.bb = 15 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    %trueResult_138, %falseResult_139 = cond_br %161, %152 {handshake.bb = 15 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    %trueResult_140, %falseResult_141 = cond_br %161, %result_130 {handshake.bb = 15 : ui32, handshake.name = "cond_br70"} : <i1>, <>
    %trueResult_142, %falseResult_143 = cond_br %161, %162 {handshake.bb = 15 : ui32, handshake.name = "cond_br71"} : <i1>, <i32>
    %163 = mux %index_145 [%trueResult_96, %trueResult_106] {handshake.bb = 16 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = mux %index_145 [%trueResult_98, %trueResult_108] {handshake.bb = 16 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_144, %index_145 = control_merge [%trueResult_100, %trueResult_110]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>, <>] to <>, <i1>
    %165 = shli %163, %164 {handshake.bb = 16 : ui32, handshake.name = "shli0"} : <i32>
    %166 = br %165 {handshake.bb = 16 : ui32, handshake.name = "br17"} : <i32>
    %167 = br %result_144 {handshake.bb = 16 : ui32, handshake.name = "br18"} : <>
    %168 = mux %index_147 [%trueResult, %trueResult_4, %166] {handshake.bb = 17 : ui32, handshake.name = "mux31"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_146, %index_147 = control_merge [%trueResult_0, %trueResult_6, %167]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %168, %arg2 : <i32>, <>
  }
}

