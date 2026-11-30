module {
  handshake.func @isprime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %4 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i32} : <>, <i32>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %9 = cmpi slt, %4, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %9, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %9, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %9, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %9, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %10 = merge %falseResult_93 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %11 = merge %falseResult_95 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_91]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %12 = constant %result_12 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %13 = muli %11, %11 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %14 = cmpi sgt, %13, %10 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %14, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %14, %result_12 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %14, %11 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %14, %10 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %15 = mux %index_23 [%falseResult_9, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %index_23 [%falseResult_11, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %17 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %19 = shrsi %16, %18 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %20 = br %15 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %21 = br %16 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <i32>
    %22 = br %19 {handshake.bb = 3 : ui32, handshake.name = "br3"} : <i32>
    %23 = br %result_22 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <>
    %24 = mux %index_25 [%20, %falseResult_49] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %index_25 [%21, %falseResult_43] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %index_25 [%20, %falseResult_45] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %index_25 [%22, %falseResult_51] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%23, %falseResult_47]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %28 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %29 = constant %28 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %30 = cmpi sgt, %24, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %31 = shli %24, %29 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %30, %24 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %30, %25 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %30, %26 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %30, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %30, %27 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %30, %31 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %32 = merge %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %33 = merge %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %34 = merge %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %35 = merge %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_33]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %36 = source {handshake.bb = 5 : ui32, handshake.name = "source4"} : <>
    %37 = constant %36 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %38 = cmpi sgt, %35, %34 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %39 = shli %35, %37 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %38, %35 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %38, %32 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %38, %33 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %38, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %38, %39 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %38, %34 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %40 = mux %index_53 [%trueResult_26, %trueResult_40] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %index_53 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %index_53 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_32, %trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %43 = cmpi slt, %40, %42 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %43, %41 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %43, %42 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %43, %result_52 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_60, %falseResult_61 = cond_br %43, %40 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %44 = mux %index_63 [%falseResult_61, %falseResult_85] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %index_63 [%falseResult_55, %falseResult_77] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %index_63 [%falseResult_55, %falseResult_79] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %index_63 [%falseResult_57, %falseResult_81] {handshake.bb = 7 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_59, %falseResult_83]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %48 = source {handshake.bb = 7 : ui32, handshake.name = "source5"} : <>
    %49 = constant %48 {handshake.bb = 7 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %50 = cmpi slt, %45, %44 {handshake.bb = 7 : ui32, handshake.name = "cmpi6"} : <i32>
    %51 = subi %45, %44 {handshake.bb = 7 : ui32, handshake.name = "subi0"} : <i32>
    %52 = select %50[%45, %51] {handshake.bb = 7 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %53 = shrsi %44, %49 {handshake.bb = 7 : ui32, handshake.name = "shrsi1"} : <i32>
    %54 = cmpi slt, %53, %47 {handshake.bb = 7 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %54, %52 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %54, %46 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %54, %47 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %54, %result_62 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %54, %53 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %55 = merge %falseResult_67 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %56 = merge %falseResult_69 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %57 = merge %falseResult_65 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %58 = merge %falseResult_73 {handshake.bb = 8 : ui32, handshake.name = "merge10"} : <i32>
    %result_74, %index_75 = control_merge [%falseResult_71]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %59 = source {handshake.bb = 8 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 8 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %61 = cmpi slt, %57, %58 {handshake.bb = 8 : ui32, handshake.name = "cmpi8"} : <i32>
    %62 = subi %57, %58 {handshake.bb = 8 : ui32, handshake.name = "subi1"} : <i32>
    %63 = select %61[%57, %62] {handshake.bb = 8 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %64 = shrsi %58, %60 {handshake.bb = 8 : ui32, handshake.name = "shrsi2"} : <i32>
    %65 = cmpi slt, %64, %56 {handshake.bb = 8 : ui32, handshake.name = "cmpi9"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %65, %63 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %65, %55 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %65, %56 {handshake.bb = 8 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %65, %result_74 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_84, %falseResult_85 = cond_br %65, %64 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %66 = mux %index_87 [%trueResult_54, %trueResult_64, %trueResult_76] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %67 = mux %index_87 [%trueResult_54, %trueResult_66, %trueResult_78] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %68 = mux %index_87 [%trueResult_56, %trueResult_68, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_86, %index_87 = control_merge [%trueResult_58, %trueResult_70, %trueResult_82]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>] to <>, <i2>
    %69 = constant %result_86 {handshake.bb = 9 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %70 = source {handshake.bb = 9 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 9 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %72 = cmpi eq, %66, %69 {handshake.bb = 9 : ui32, handshake.name = "cmpi10"} : <i32>
    %73 = addi %68, %71 {handshake.bb = 9 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult_88, %falseResult_89 = cond_br %72, %69 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %72, %result_86 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %72, %67 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %72, %73 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %74 = mux %index_97 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_88] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %result_96, %index_97 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_90]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>, <>, <>] to <>, <i2>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %74, %arg1 : <i32>, <>
  }
}

