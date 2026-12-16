module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %3 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %4 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 0 : i32} : <>, <i32>
    %7 = cmpi eq, %4, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %7, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %7, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %7, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %8 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %9 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %10 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %12 = constant %result_10 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %13 = ori %8, %9 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i32>
    %14 = andi %13, %11 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i32>
    %15 = cmpi eq, %14, %12 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %15, %8 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %15, %9 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %15, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %15, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %16 = mux %index_21 [%trueResult_12, %falseResult_31] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %index_21 [%trueResult_14, %falseResult_33] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %index_21 [%trueResult_16, %falseResult_35] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %falseResult_29]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %19 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %22 = constant %21 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %23 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %25 = shrsi %16, %22 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %26 = shrsi %17, %22 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %27 = addi %18, %22 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %28 = ori %25, %26 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %29 = andi %28, %22 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %30 = cmpi ne, %29, %24 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %31 = shrsi %25, %22 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %32 = shrsi %26, %22 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %33 = addi %18, %20 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %34 = ori %31, %32 {handshake.bb = 3 : ui32, handshake.name = "ori2"} : <i32>
    %35 = andi %34, %22 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i32>
    %36 = cmpi ne, %35, %24 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %37 = ori %30, %36 {handshake.bb = 3 : ui32, handshake.name = "ori3"} : <i1>
    %38 = select %30[%27, %33] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39 = select %30[%26, %32] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %40 = select %30[%25, %31] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %37, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %37, %39 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %37, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %37, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %37, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %37, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %37, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %41 = mux %index_37 [%falseResult_17, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %index_37 [%falseResult_15, %trueResult_24] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %index_37 [%falseResult_13, %trueResult_26] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%falseResult_19, %trueResult_28]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %44 = br %43 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %45 = br %41 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %46 = br %42 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %47 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %48 = mux %index_39 [%44, %falseResult_61] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %index_39 [%45, %falseResult_55] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %index_39 [%46, %falseResult_57] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%47, %falseResult_59]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %51 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %52 = constant %51 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %53 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %54 = constant %53 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %55 = cmpi slt, %48, %52 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %56 = andi %48, %52 {handshake.bb = 5 : ui32, handshake.name = "andi3"} : <i32>
    %57 = cmpi ne, %56, %54 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i32>
    %58 = ori %57, %55 {handshake.bb = 5 : ui32, handshake.name = "ori4"} : <i1>
    %59 = shrsi %48, %52 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %58, %48 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %58, %49 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %58, %50 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %58, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %58, %59 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %60 = merge %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %61 = merge %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %62 = merge %falseResult_49 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %result_50, %index_51 = control_merge [%falseResult_47]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %63 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %64 = constant %63 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %65 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %66 = constant %65 {handshake.bb = 6 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %67 = cmpi slt, %62, %64 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %68 = andi %62, %64 {handshake.bb = 6 : ui32, handshake.name = "andi4"} : <i32>
    %69 = cmpi ne, %68, %66 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %70 = ori %69, %67 {handshake.bb = 6 : ui32, handshake.name = "ori5"} : <i1>
    %71 = shrsi %62, %64 {handshake.bb = 6 : ui32, handshake.name = "shrsi5"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %70, %62 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %70, %60 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %70, %61 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %70, %result_50 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %trueResult_60, %falseResult_61 = cond_br %70, %71 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %72 = mux %index_63 [%trueResult_40, %trueResult_52] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = mux %index_63 [%trueResult_42, %trueResult_54] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = mux %index_63 [%trueResult_44, %trueResult_56] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%trueResult_46, %trueResult_58]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %75 = br %74 {handshake.bb = 7 : ui32, handshake.name = "br8"} : <i32>
    %76 = br %73 {handshake.bb = 7 : ui32, handshake.name = "br9"} : <i32>
    %77 = br %72 {handshake.bb = 7 : ui32, handshake.name = "br10"} : <i32>
    %78 = br %result_62 {handshake.bb = 7 : ui32, handshake.name = "br11"} : <>
    %79 = mux %index_65 [%75, %falseResult_87] {handshake.bb = 8 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %80 = mux %index_65 [%76, %falseResult_81] {handshake.bb = 8 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = mux %index_65 [%77, %falseResult_83] {handshake.bb = 8 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_64, %index_65 = control_merge [%78, %falseResult_85]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    %82 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %83 = constant %82 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %85 = constant %84 {handshake.bb = 8 : ui32, handshake.name = "constant15", value = 0 : i32} : <>, <i32>
    %86 = cmpi slt, %79, %83 {handshake.bb = 8 : ui32, handshake.name = "cmpi9"} : <i32>
    %87 = andi %79, %83 {handshake.bb = 8 : ui32, handshake.name = "andi5"} : <i32>
    %88 = cmpi ne, %87, %85 {handshake.bb = 8 : ui32, handshake.name = "cmpi10"} : <i32>
    %89 = ori %88, %86 {handshake.bb = 8 : ui32, handshake.name = "ori6"} : <i1>
    %90 = shrsi %79, %83 {handshake.bb = 8 : ui32, handshake.name = "shrsi6"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %89, %79 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %89, %80 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %89, %81 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %89, %result_64 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <>
    %trueResult_74, %falseResult_75 = cond_br %89, %90 {handshake.bb = 8 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %91 = merge %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "merge7"} : <i32>
    %92 = merge %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "merge8"} : <i32>
    %93 = merge %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "merge9"} : <i32>
    %result_76, %index_77 = control_merge [%falseResult_73]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    %94 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %95 = constant %94 {handshake.bb = 9 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %96 = source {handshake.bb = 9 : ui32, handshake.name = "source13"} : <>
    %97 = constant %96 {handshake.bb = 9 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %98 = cmpi slt, %93, %95 {handshake.bb = 9 : ui32, handshake.name = "cmpi11"} : <i32>
    %99 = andi %93, %95 {handshake.bb = 9 : ui32, handshake.name = "andi6"} : <i32>
    %100 = cmpi ne, %99, %97 {handshake.bb = 9 : ui32, handshake.name = "cmpi12"} : <i32>
    %101 = ori %100, %98 {handshake.bb = 9 : ui32, handshake.name = "ori7"} : <i1>
    %102 = shrsi %93, %95 {handshake.bb = 9 : ui32, handshake.name = "shrsi7"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %101, %93 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %101, %91 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %101, %92 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %101, %result_76 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %trueResult_86, %falseResult_87 = cond_br %101, %102 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %103 = mux %index_89 [%trueResult_66, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %index_89 [%trueResult_68, %trueResult_80] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %index_89 [%trueResult_70, %trueResult_82] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %result_88, %index_89 = control_merge [%trueResult_72, %trueResult_84]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %106 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %107 = constant %106 {handshake.bb = 10 : ui32, handshake.name = "constant18", value = 0 : i32} : <>, <i32>
    %108 = cmpi eq, %105, %107 {handshake.bb = 10 : ui32, handshake.name = "cmpi13"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %108, %103 {handshake.bb = 10 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %108, %104 {handshake.bb = 10 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %108, %result_88 {handshake.bb = 10 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_96, %falseResult_97 = cond_br %108, %105 {handshake.bb = 10 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %109 = mux %index_99 [%trueResult_112, %trueResult_126] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %index_99 [%trueResult_114, %trueResult_128] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %index_99 [%trueResult_116, %trueResult_130] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %index_99 [%trueResult_118, %trueResult_132] {handshake.bb = 11 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %result_98, %index_99 = control_merge [%trueResult_120, %trueResult_134]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %113 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %114 = constant %113 {handshake.bb = 11 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %115 = cmpi slt, %111, %112 {handshake.bb = 11 : ui32, handshake.name = "cmpi14"} : <i32>
    %116 = select %115[%111, %112] {handshake.bb = 11 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %117 = cmpi eq, %109, %114 {handshake.bb = 11 : ui32, handshake.name = "cmpi15"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %117, %116 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %117, %110 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %117, %result_98 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %trueResult_106, %falseResult_107 = cond_br %117, %109 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %118 = mux %index_109 [%falseResult_97, %falseResult_107] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = mux %index_109 [%falseResult_91, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %120 = mux %index_109 [%falseResult_93, %falseResult_103] {handshake.bb = 12 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %result_108, %index_109 = control_merge [%falseResult_95, %falseResult_105]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %121 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %122 = constant %121 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = -1 : i32} : <>, <i32>
    %123 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %124 = constant %123 {handshake.bb = 12 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %125 = subi %118, %119 {handshake.bb = 12 : ui32, handshake.name = "subi0"} : <i32>
    %126 = cmpi sgt, %125, %122 {handshake.bb = 12 : ui32, handshake.name = "cmpi16"} : <i32>
    %127 = subi %124, %125 {handshake.bb = 12 : ui32, handshake.name = "subi1"} : <i32>
    %128 = select %126[%125, %127] {handshake.bb = 12 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %129 = br %128 {handshake.bb = 12 : ui32, handshake.name = "br12"} : <i32>
    %130 = br %120 {handshake.bb = 12 : ui32, handshake.name = "br13"} : <i32>
    %131 = br %118 {handshake.bb = 12 : ui32, handshake.name = "br14"} : <i32>
    %132 = br %119 {handshake.bb = 12 : ui32, handshake.name = "br15"} : <i32>
    %133 = br %result_108 {handshake.bb = 12 : ui32, handshake.name = "br16"} : <>
    %134 = mux %index_111 [%129, %falseResult_137] {handshake.bb = 13 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %135 = mux %index_111 [%130, %falseResult_129] {handshake.bb = 13 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %136 = mux %index_111 [%131, %falseResult_131] {handshake.bb = 13 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = mux %index_111 [%132, %falseResult_133] {handshake.bb = 13 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %result_110, %index_111 = control_merge [%133, %falseResult_135]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    %138 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %139 = constant %138 {handshake.bb = 13 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %140 = source {handshake.bb = 13 : ui32, handshake.name = "source19"} : <>
    %141 = constant %140 {handshake.bb = 13 : ui32, handshake.name = "constant23", value = 0 : i32} : <>, <i32>
    %142 = cmpi slt, %134, %139 {handshake.bb = 13 : ui32, handshake.name = "cmpi17"} : <i32>
    %143 = andi %134, %139 {handshake.bb = 13 : ui32, handshake.name = "andi7"} : <i32>
    %144 = cmpi ne, %143, %141 {handshake.bb = 13 : ui32, handshake.name = "cmpi18"} : <i32>
    %145 = ori %144, %142 {handshake.bb = 13 : ui32, handshake.name = "ori8"} : <i1>
    %146 = shrsi %134, %139 {handshake.bb = 13 : ui32, handshake.name = "shrsi8"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %145, %134 {handshake.bb = 13 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %145, %135 {handshake.bb = 13 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %145, %136 {handshake.bb = 13 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_118, %falseResult_119 = cond_br %145, %137 {handshake.bb = 13 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %145, %result_110 {handshake.bb = 13 : ui32, handshake.name = "cond_br61"} : <i1>, <>
    %trueResult_122, %falseResult_123 = cond_br %145, %146 {handshake.bb = 13 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %147 = merge %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "merge10"} : <i32>
    %148 = merge %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "merge11"} : <i32>
    %149 = merge %falseResult_119 {handshake.bb = 14 : ui32, handshake.name = "merge12"} : <i32>
    %150 = merge %falseResult_123 {handshake.bb = 14 : ui32, handshake.name = "merge13"} : <i32>
    %result_124, %index_125 = control_merge [%falseResult_121]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>] to <>, <i1>
    %151 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %152 = constant %151 {handshake.bb = 14 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %153 = source {handshake.bb = 14 : ui32, handshake.name = "source21"} : <>
    %154 = constant %153 {handshake.bb = 14 : ui32, handshake.name = "constant25", value = 0 : i32} : <>, <i32>
    %155 = cmpi slt, %150, %152 {handshake.bb = 14 : ui32, handshake.name = "cmpi19"} : <i32>
    %156 = andi %150, %152 {handshake.bb = 14 : ui32, handshake.name = "andi8"} : <i32>
    %157 = cmpi ne, %156, %154 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %158 = ori %157, %155 {handshake.bb = 14 : ui32, handshake.name = "ori9"} : <i1>
    %159 = shrsi %150, %152 {handshake.bb = 14 : ui32, handshake.name = "shrsi9"} : <i32>
    %trueResult_126, %falseResult_127 = cond_br %158, %150 {handshake.bb = 14 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    %trueResult_128, %falseResult_129 = cond_br %158, %147 {handshake.bb = 14 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    %trueResult_130, %falseResult_131 = cond_br %158, %148 {handshake.bb = 14 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %158, %149 {handshake.bb = 14 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    %trueResult_134, %falseResult_135 = cond_br %158, %result_124 {handshake.bb = 14 : ui32, handshake.name = "cond_br67"} : <i1>, <>
    %trueResult_136, %falseResult_137 = cond_br %158, %159 {handshake.bb = 14 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    %160 = mux %index_139 [%trueResult_90, %trueResult_100] {handshake.bb = 15 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = mux %index_139 [%trueResult_92, %trueResult_102] {handshake.bb = 15 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_138, %index_139 = control_merge [%trueResult_94, %trueResult_104]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>, <>] to <>, <i1>
    %162 = shli %160, %161 {handshake.bb = 15 : ui32, handshake.name = "shli0"} : <i32>
    %163 = br %162 {handshake.bb = 15 : ui32, handshake.name = "br17"} : <i32>
    %164 = br %result_138 {handshake.bb = 15 : ui32, handshake.name = "br18"} : <>
    %165 = mux %index_141 [%trueResult, %trueResult_4, %163] {handshake.bb = 16 : ui32, handshake.name = "mux31"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_140, %index_141 = control_merge [%trueResult_0, %trueResult_6, %164]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 16 : ui32, handshake.name = "end0"} %165, %arg2 : <i32>, <>
  }
}

