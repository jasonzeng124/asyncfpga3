module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %4 = addi %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %5 = cmpi sgt, %arg1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %5, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %5, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %5, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %6 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i64>
    %8 = merge %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "merge2"} : <i32>
    %result, %index = control_merge [%trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %9 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 2000000 : i32} : <>, <i32>
    %10 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 30000000 : i64} : <>, <i64>
    %11 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %12 = extsi %6 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %13 = addi %12, %7 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %14 = br %11 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %15 = br %10 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i64>
    %16 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i64>
    %17 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %18 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i64>
    %19 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i32>
    %20 = br %result {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %21 = merge %falseResult_35 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i64>
    %22 = merge %falseResult_37 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %23 = merge %falseResult_39 {handshake.bb = 2 : ui32, handshake.name = "merge5"} : <i64>
    %24 = merge %falseResult_29 {handshake.bb = 2 : ui32, handshake.name = "merge6"} : <i64>
    %25 = merge %falseResult_41 {handshake.bb = 2 : ui32, handshake.name = "merge7"} : <i32>
    %26 = merge %falseResult_31 {handshake.bb = 2 : ui32, handshake.name = "merge8"} : <i64>
    %27 = merge %falseResult_43 {handshake.bb = 2 : ui32, handshake.name = "merge9"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 101 : i32} : <>, <i32>
    %30 = cmpi ult, %25, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %31 = constant %result_6 {handshake.bb = 2 : ui32, handshake.name = "mlir.undef0", value = 0 : i64} : <>, <i64>
    %trueResult_8, %falseResult_9 = cond_br %30, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %30, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %30, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %30, %22 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %30, %21 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %30, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_20, %falseResult_21 = cond_br %30, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %30, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %30, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    %32 = mux %index_27 [%14, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_27 [%15, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %34 = mux %index_27 [%16, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %35 = mux %index_27 [%17, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %index_27 [%15, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %37 = mux %index_27 [%18, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %38 = mux %index_27 [%19, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_26, %index_27 = control_merge [%20, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %51 = addi %38, %32 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %52 = muli %32, %51 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %53 = subi %44, %52 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %54 = extsi %53 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %55 = addi %34, %42 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %56 = muli %36, %54 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %57 = addi %56, %55 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %58 = shli %57, %48 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %59 = shli %57, %50 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %60 = addi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %61 = divsi %53, %35 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %62 = extsi %61 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %63 = addi %55, %62 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %64 = muli %63, %60 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %65 = muli %33, %64 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %66 = cmpi slt, %64, %40 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %67 = addi %32, %46 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %68 = trunci %63 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_28, %falseResult_29 = cond_br %66, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %trueResult_30, %falseResult_31 = cond_br %66, %37 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_32, %falseResult_33 = cond_br %66, %result_26 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %66, %60 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    %trueResult_36, %falseResult_37 = cond_br %66, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %66, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    %trueResult_40, %falseResult_41 = cond_br %66, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %66, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %69 = merge %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i64>
    %70 = merge %trueResult_30 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i64>
    %result_44, %index_45 = control_merge [%trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %72 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %75 = muli %69, %70 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %76 = subi %74, %75 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %77 = shrui %76, %72 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %78 = xori %77, %76 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %79 = trunci %78 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %80 = br %79 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %81 = br %result_44 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %82 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %83 = merge %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i64>
    %84 = merge %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %result_46, %index_47 = control_merge [%falseResult_5]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %85 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %86 = constant %85 {handshake.bb = 5 : ui32, handshake.name = "constant30", value = 2 : i32} : <>, <i32>
    %87 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %88 = constant %87 {handshake.bb = 5 : ui32, handshake.name = "constant31", value = 1000 : i32} : <>, <i32>
    %89 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %90 = constant %89 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %91 = constant %result_46 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 1 : i32} : <>, <i32>
    %92 = constant %result_46 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = 1 : i64} : <>, <i64>
    %93 = cmpi eq, %84, %90 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %94 = select %93[%88, %86] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %95 = extui %94 {handshake.bb = 5 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %96 = trunci %83 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %97 = subi %90, %96 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %98 = br %95 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i64>
    %99 = br %91 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <i32>
    %100 = br %92 {handshake.bb = 5 : ui32, handshake.name = "br17"} : <i64>
    %101 = br %82 {handshake.bb = 5 : ui32, handshake.name = "br18"} : <i32>
    %102 = br %83 {handshake.bb = 5 : ui32, handshake.name = "br19"} : <i64>
    %103 = br %84 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %104 = br %97 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %105 = br %result_46 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <>
    %106 = mux %index_49 [%98, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %107 = mux %index_49 [%99, %trueResult_118] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %index_49 [%100, %trueResult_120] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %109 = mux %index_49 [%101, %trueResult_122] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %index_49 [%102, %trueResult_124] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %111 = mux %index_49 [%103, %trueResult_126] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %index_49 [%104, %trueResult_128] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %result_48, %index_49 = control_merge [%105, %trueResult_130]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %113 = divsi %112, %107 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %114 = extsi %113 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %115 = muli %108, %114 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %116 = cmpi eq, %107, %111 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %116, %109 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %116, %110 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %trueResult_54, %falseResult_55 = cond_br %116, %111 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %116, %112 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %116, %106 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_60, %falseResult_61 = cond_br %116, %107 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %116, %115 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %trueResult_64, %falseResult_65 = cond_br %116, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %117 = merge %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %118 = merge %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i64>
    %119 = merge %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %120 = merge %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %121 = merge %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i64>
    %122 = merge %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %123 = merge %trueResult_62 {handshake.bb = 7 : ui32, handshake.name = "merge21"} : <i64>
    %result_66, %index_67 = control_merge [%trueResult_64]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %124 = constant %result_66 {handshake.bb = 7 : ui32, handshake.name = "constant35", value = 255 : i64} : <>, <i64>
    %125 = constant %result_66 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %126 = cmpi sgt, %117, %125 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %126, %124 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i64>
    %trueResult_70, %falseResult_71 = cond_br %126, %125 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %126, %117 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %126, %118 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %126, %119 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %126, %120 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %126, %121 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %126, %122 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %126, %123 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_86, %falseResult_87 = cond_br %126, %result_66 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %127 = merge %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i32>
    %128 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i64>
    %129 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i32>
    %130 = merge %falseResult_57 {handshake.bb = 8 : ui32, handshake.name = "merge25"} : <i32>
    %131 = merge %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "merge26"} : <i64>
    %132 = merge %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "merge27"} : <i32>
    %133 = merge %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "merge28"} : <i64>
    %result_88, %index_89 = control_merge [%falseResult_65]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %134 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %135 = constant %134 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %136 = trunci %133 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %137 = subi %135, %136 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %138 = subi %132, %129 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %139 = divsi %137, %138 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %140 = extsi %139 {handshake.bb = 8 : ui32, handshake.name = "extsi4"} : <i32> to <i64>
    %141 = br %140 {handshake.bb = 8 : ui32, handshake.name = "br23"} : <i64>
    %142 = br %127 {handshake.bb = 8 : ui32, handshake.name = "br24"} : <i32>
    %143 = br %128 {handshake.bb = 8 : ui32, handshake.name = "br25"} : <i64>
    %144 = br %129 {handshake.bb = 8 : ui32, handshake.name = "br26"} : <i32>
    %145 = br %130 {handshake.bb = 8 : ui32, handshake.name = "br27"} : <i32>
    %146 = br %131 {handshake.bb = 8 : ui32, handshake.name = "br28"} : <i64>
    %147 = br %132 {handshake.bb = 8 : ui32, handshake.name = "br29"} : <i32>
    %148 = br %133 {handshake.bb = 8 : ui32, handshake.name = "br30"} : <i64>
    %149 = br %result_88 {handshake.bb = 8 : ui32, handshake.name = "br31"} : <>
    %150 = mux %index_91 [%trueResult_68, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %151 = mux %index_91 [%trueResult_70, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = mux %index_91 [%trueResult_72, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %index_91 [%trueResult_74, %trueResult_98] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %154 = mux %index_91 [%trueResult_76, %trueResult_100] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %index_91 [%trueResult_78, %trueResult_102] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = mux %index_91 [%trueResult_80, %trueResult_104] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %157 = mux %index_91 [%trueResult_82, %trueResult_106] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %index_91 [%trueResult_84, %trueResult_108] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_90, %index_91 = control_merge [%trueResult_86, %trueResult_110]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %159 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %160 = constant %159 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %161 = addi %151, %154 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %162 = extsi %161 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %163 = addi %150, %162 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %164 = addi %151, %160 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %165 = cmpi slt, %164, %152 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %165, %163 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_94, %falseResult_95 = cond_br %165, %164 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %165, %152 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %165, %153 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %trueResult_100, %falseResult_101 = cond_br %165, %154 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %165, %155 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %165, %156 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %165, %157 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %165, %158 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %trueResult_110, %falseResult_111 = cond_br %165, %result_90 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %166 = mux %index_113 [%falseResult_69, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %167 = mux %index_113 [%falseResult_73, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %index_113 [%falseResult_75, %falseResult_99] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %169 = mux %index_113 [%falseResult_77, %falseResult_101] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = mux %index_113 [%falseResult_79, %falseResult_103] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = mux %index_113 [%falseResult_81, %falseResult_105] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %172 = mux %index_113 [%falseResult_83, %falseResult_107] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %173 = mux %index_113 [%falseResult_85, %falseResult_109] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %result_112, %index_113 = control_merge [%falseResult_87, %falseResult_111]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %174 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %175 = constant %174 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %176 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %177 = constant %176 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %178 = addi %168, %177 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %179 = muli %178, %168 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %180 = subi %175, %168 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %181 = shli %179, %180 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %182 = muli %173, %181 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %183 = addi %166, %182 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %184 = br %183 {handshake.bb = 10 : ui32, handshake.name = "br32"} : <i64>
    %185 = br %167 {handshake.bb = 10 : ui32, handshake.name = "br33"} : <i32>
    %186 = br %168 {handshake.bb = 10 : ui32, handshake.name = "br34"} : <i64>
    %187 = br %169 {handshake.bb = 10 : ui32, handshake.name = "br35"} : <i32>
    %188 = br %170 {handshake.bb = 10 : ui32, handshake.name = "br36"} : <i32>
    %189 = br %171 {handshake.bb = 10 : ui32, handshake.name = "br37"} : <i64>
    %190 = br %172 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i32>
    %191 = br %173 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i64>
    %192 = br %result_112 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <>
    %193 = mux %index_115 [%141, %184] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %194 = mux %index_115 [%142, %185] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %195 = mux %index_115 [%143, %186] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %196 = mux %index_115 [%144, %187] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %197 = mux %index_115 [%145, %188] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = mux %index_115 [%146, %189] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %199 = mux %index_115 [%147, %190] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %index_115 [%148, %191] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_114, %index_115 = control_merge [%149, %192]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %201 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %202 = constant %201 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 1 : i32} : <>, <i32>
    %203 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %204 = constant %203 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = 101 : i32} : <>, <i32>
    %205 = addi %198, %193 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %206 = addi %199, %202 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i32>
    %207 = cmpi ult, %206, %204 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %207, %205 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_118, %falseResult_119 = cond_br %207, %206 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %207, %200 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    %trueResult_122, %falseResult_123 = cond_br %207, %194 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %207, %195 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    %trueResult_126, %falseResult_127 = cond_br %207, %196 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_128, %falseResult_129 = cond_br %207, %197 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %trueResult_130, %falseResult_131 = cond_br %207, %result_114 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %208 = mux %index_133 [%falseResult_25, %falseResult_117] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %result_132, %index_133 = control_merge [%falseResult_23, %falseResult_131]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %209 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %210 = constant %209 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %211 = shrui %208, %210 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %212 = xori %208, %211 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %213 = trunci %212 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %214 = br %213 {handshake.bb = 12 : ui32, handshake.name = "br41"} : <i32>
    %215 = br %result_132 {handshake.bb = 12 : ui32, handshake.name = "br42"} : <>
    %216 = mux %index_135 [%80, %214] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_134, %index_135 = control_merge [%81, %215]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %216, %arg2 : <i32>, <>
  }
}

