module {
  handshake.func @isprime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %4 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 4 : i32} : <>, <i32>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %9 = cmpi slt, %4, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %9, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %9, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %9, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %9, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %10 = merge %falseResult_67 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %11 = merge %falseResult_69 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_65]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %12 = constant %result_12 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %13 = muli %10, %10 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %14 = cmpi sgt, %13, %11 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %14, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %14, %result_12 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %14, %10 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %14, %11 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %15 = mux %index_23 [%falseResult_9, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %index_23 [%falseResult_11, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %17 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %19 = shrsi %16, %18 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %20 = br %15 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %21 = br %16 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <i32>
    %22 = br %19 {handshake.bb = 3 : ui32, handshake.name = "br3"} : <i32>
    %23 = br %result_22 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <>
    %24 = mux %index_25 [%20, %falseResult_35] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %index_25 [%21, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %index_25 [%20, %falseResult_31] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %index_25 [%22, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%23, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %28 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %29 = constant %28 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %30 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %31 = constant %30 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %32 = cmpi sgt, %24, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %33 = shli %24, %31 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i32>
    %34 = cmpi sgt, %33, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %35 = shli %33, %31 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i32>
    %36 = select %32[%24, %33] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37 = select %32[%33, %35] {handshake.bb = 4 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %38 = cmpi sle, %24, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi17"} : <i32>
    %39 = andi %38, %34 {handshake.bb = 4 : ui32, handshake.name = "andi0"} : <i1>
    %40 = ori %32, %39 {handshake.bb = 4 : ui32, handshake.name = "ori0"} : <i1>
    %41 = cmpi sgt, %35, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %42 = shli %35, %31 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i32>
    %43 = select %40[%36, %35] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %44 = select %40[%37, %42] {handshake.bb = 4 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %45 = xori %40, %29 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i1>
    %46 = andi %45, %41 {handshake.bb = 4 : ui32, handshake.name = "andi1"} : <i1>
    %47 = ori %40, %46 {handshake.bb = 4 : ui32, handshake.name = "ori1"} : <i1>
    %48 = cmpi sgt, %42, %27 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %49 = shli %42, %31 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i32>
    %50 = select %47[%43, %42] {handshake.bb = 4 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %51 = select %47[%44, %49] {handshake.bb = 4 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %52 = xori %47, %29 {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i1>
    %53 = andi %52, %48 {handshake.bb = 4 : ui32, handshake.name = "andi2"} : <i1>
    %54 = ori %47, %53 {handshake.bb = 4 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %54, %50 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %54, %25 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %54, %26 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %54, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %54, %51 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %54, %27 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %55 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %56 = merge %trueResult_28 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %57 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %result_38, %index_39 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %58 = cmpi slt, %55, %57 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %58, %56 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %58, %57 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %58, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %58, %55 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %59 = mux %index_49 [%falseResult_47, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %index_49 [%falseResult_41, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = mux %index_49 [%falseResult_41, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = mux %index_49 [%falseResult_43, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_48, %index_49 = control_merge [%falseResult_45, %falseResult_57]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %63 = source {handshake.bb = 6 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %65 = source {handshake.bb = 6 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 6 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %67 = cmpi slt, %60, %59 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %68 = subi %60, %59 {handshake.bb = 6 : ui32, handshake.name = "subi0"} : <i32>
    %69 = select %67[%60, %68] {handshake.bb = 6 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %70 = shrsi %59, %66 {handshake.bb = 6 : ui32, handshake.name = "shrsi1"} : <i32>
    %71 = cmpi slt, %70, %62 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %72 = cmpi slt, %69, %70 {handshake.bb = 6 : ui32, handshake.name = "cmpi10"} : <i32>
    %73 = subi %69, %70 {handshake.bb = 6 : ui32, handshake.name = "subi1"} : <i32>
    %74 = select %72[%69, %73] {handshake.bb = 6 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %75 = shrsi %70, %66 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %76 = cmpi slt, %75, %62 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %77 = select %71[%69, %74] {handshake.bb = 6 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %78 = select %71[%70, %75] {handshake.bb = 6 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %79 = cmpi sge, %70, %62 {handshake.bb = 6 : ui32, handshake.name = "cmpi18"} : <i32>
    %80 = andi %79, %76 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i1>
    %81 = ori %71, %80 {handshake.bb = 6 : ui32, handshake.name = "ori3"} : <i1>
    %82 = cmpi slt, %74, %75 {handshake.bb = 6 : ui32, handshake.name = "cmpi12"} : <i32>
    %83 = subi %74, %75 {handshake.bb = 6 : ui32, handshake.name = "subi2"} : <i32>
    %84 = select %82[%74, %83] {handshake.bb = 6 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %85 = shrsi %75, %66 {handshake.bb = 6 : ui32, handshake.name = "shrsi3"} : <i32>
    %86 = cmpi slt, %85, %62 {handshake.bb = 6 : ui32, handshake.name = "cmpi13"} : <i32>
    %87 = select %81[%77, %84] {handshake.bb = 6 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %88 = select %81[%78, %85] {handshake.bb = 6 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %89 = xori %81, %64 {handshake.bb = 6 : ui32, handshake.name = "xori2"} : <i1>
    %90 = andi %89, %86 {handshake.bb = 6 : ui32, handshake.name = "andi4"} : <i1>
    %91 = ori %81, %90 {handshake.bb = 6 : ui32, handshake.name = "ori4"} : <i1>
    %92 = cmpi slt, %84, %85 {handshake.bb = 6 : ui32, handshake.name = "cmpi14"} : <i32>
    %93 = subi %84, %85 {handshake.bb = 6 : ui32, handshake.name = "subi3"} : <i32>
    %94 = select %92[%84, %93] {handshake.bb = 6 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %95 = shrsi %85, %66 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %96 = cmpi slt, %95, %62 {handshake.bb = 6 : ui32, handshake.name = "cmpi15"} : <i32>
    %97 = select %91[%87, %94] {handshake.bb = 6 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %98 = select %91[%88, %95] {handshake.bb = 6 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %99 = xori %91, %64 {handshake.bb = 6 : ui32, handshake.name = "xori3"} : <i1>
    %100 = andi %99, %96 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i1>
    %101 = ori %91, %100 {handshake.bb = 6 : ui32, handshake.name = "ori5"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %101, %97 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %101, %61 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %101, %62 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %101, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %101, %98 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %102 = mux %index_61 [%trueResult_40, %trueResult_50] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %index_61 [%trueResult_40, %trueResult_52] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %index_61 [%trueResult_42, %trueResult_54] {handshake.bb = 7 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%trueResult_44, %trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %105 = constant %result_60 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %106 = source {handshake.bb = 7 : ui32, handshake.name = "source7"} : <>
    %107 = constant %106 {handshake.bb = 7 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %108 = cmpi eq, %102, %105 {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i32>
    %109 = addi %104, %107 {handshake.bb = 7 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %108, %105 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %108, %result_60 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %108, %109 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %108, %103 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %110 = mux %index_71 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_62] {handshake.bb = 8 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>, <>] to <>, <i2>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %110, %arg1 : <i32>, <>
  }
}

