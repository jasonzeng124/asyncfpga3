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
    %21 = mux %index_7 [%14, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %index_7 [%15, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %23 = mux %index_7 [%16, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %24 = mux %index_7 [%17, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %index_7 [%15, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %26 = mux %index_7 [%18, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %27 = mux %index_7 [%19, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_6, %index_7 = control_merge [%20, %trueResult_22]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 101 : i32} : <>, <i32>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %42 = addi %27, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %43 = muli %21, %42 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %44 = subi %35, %43 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %45 = extsi %44 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %46 = addi %23, %33 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i64>
    %47 = muli %25, %45 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i64>
    %48 = addi %47, %46 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %49 = shli %48, %39 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %50 = shli %48, %41 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %51 = addi %49, %50 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i64>
    %52 = divsi %44, %24 {handshake.bb = 2 : ui32, handshake.name = "divsi0"} : <i32>
    %53 = extsi %52 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %54 = addi %46, %53 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %55 = muli %54, %51 {handshake.bb = 2 : ui32, handshake.name = "muli3"} : <i64>
    %56 = muli %22, %55 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i64>
    %57 = cmpi slt, %55, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i64>
    %58 = addi %21, %37 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %59 = trunci %54 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %60 = cmpi ult, %58, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = cmpi sge, %55, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i64>
    %62 = andi %61, %60 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %62, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %62, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %62, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %62, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %62, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %62, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_20, %falseResult_21 = cond_br %62, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %62, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %62, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    %63 = merge %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i64>
    %64 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i64>
    %65 = merge %falseResult_25 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i1>
    %result_26, %index_27 = control_merge [%falseResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %66 = constant %result_26 {handshake.bb = 3 : ui32, handshake.name = "mlir.undef0", value = 0 : i64} : <>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %65, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %trueResult_30, %falseResult_31 = cond_br %65, %63 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_32, %falseResult_33 = cond_br %65, %result_26 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %65, %66 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    %67 = merge %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i64>
    %68 = merge %trueResult_30 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i64>
    %result_36, %index_37 = control_merge [%trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %69 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %70 = constant %69 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %72 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %73 = muli %67, %68 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %74 = subi %72, %73 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %75 = shrui %74, %70 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %76 = xori %75, %74 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %77 = trunci %76 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %78 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %79 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %80 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i32>
    %81 = merge %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i64>
    %82 = merge %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_5]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %83 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %84 = constant %83 {handshake.bb = 5 : ui32, handshake.name = "constant30", value = 2 : i32} : <>, <i32>
    %85 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %86 = constant %85 {handshake.bb = 5 : ui32, handshake.name = "constant31", value = 1000 : i32} : <>, <i32>
    %87 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %88 = constant %87 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %89 = constant %result_38 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 1 : i32} : <>, <i32>
    %90 = constant %result_38 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = 1 : i64} : <>, <i64>
    %91 = cmpi eq, %82, %88 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %92 = select %91[%86, %84] {handshake.bb = 5 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %93 = extui %92 {handshake.bb = 5 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %94 = trunci %81 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %95 = subi %88, %94 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %96 = br %93 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i64>
    %97 = br %89 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <i32>
    %98 = br %90 {handshake.bb = 5 : ui32, handshake.name = "br17"} : <i64>
    %99 = br %80 {handshake.bb = 5 : ui32, handshake.name = "br18"} : <i32>
    %100 = br %81 {handshake.bb = 5 : ui32, handshake.name = "br19"} : <i64>
    %101 = br %82 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %102 = br %95 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %103 = br %result_38 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <>
    %104 = mux %index_41 [%96, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %105 = mux %index_41 [%97, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %index_41 [%98, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %107 = mux %index_41 [%99, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %index_41 [%100, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %109 = mux %index_41 [%101, %trueResult_118] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %index_41 [%102, %trueResult_120] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %result_40, %index_41 = control_merge [%103, %trueResult_122]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %111 = divsi %110, %105 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %112 = extsi %111 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %113 = muli %106, %112 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %114 = cmpi eq, %105, %109 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %114, %107 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %114, %108 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %114, %109 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %114, %110 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %114, %104 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %114, %105 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %114, %113 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i64>
    %trueResult_56, %falseResult_57 = cond_br %114, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %115 = merge %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "merge11"} : <i32>
    %116 = merge %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i64>
    %117 = merge %trueResult_46 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i32>
    %118 = merge %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i32>
    %119 = merge %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i64>
    %120 = merge %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %121 = merge %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i64>
    %result_58, %index_59 = control_merge [%trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    %122 = constant %result_58 {handshake.bb = 7 : ui32, handshake.name = "constant35", value = 255 : i64} : <>, <i64>
    %123 = constant %result_58 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %124 = cmpi sgt, %115, %123 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %124, %122 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_62, %falseResult_63 = cond_br %124, %123 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %124, %115 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %124, %116 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i64>
    %trueResult_68, %falseResult_69 = cond_br %124, %117 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %124, %118 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %124, %119 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i64>
    %trueResult_74, %falseResult_75 = cond_br %124, %120 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %124, %121 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i64>
    %trueResult_78, %falseResult_79 = cond_br %124, %result_58 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %125 = merge %falseResult_43 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i32>
    %126 = merge %falseResult_45 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i64>
    %127 = merge %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i32>
    %128 = merge %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %129 = merge %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i64>
    %130 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i32>
    %131 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i64>
    %result_80, %index_81 = control_merge [%falseResult_57]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %132 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %133 = constant %132 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %134 = trunci %131 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %135 = subi %133, %134 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %136 = subi %130, %127 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %137 = divsi %135, %136 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %138 = extsi %137 {handshake.bb = 8 : ui32, handshake.name = "extsi4"} : <i32> to <i64>
    %139 = br %138 {handshake.bb = 8 : ui32, handshake.name = "br23"} : <i64>
    %140 = br %125 {handshake.bb = 8 : ui32, handshake.name = "br24"} : <i32>
    %141 = br %126 {handshake.bb = 8 : ui32, handshake.name = "br25"} : <i64>
    %142 = br %127 {handshake.bb = 8 : ui32, handshake.name = "br26"} : <i32>
    %143 = br %128 {handshake.bb = 8 : ui32, handshake.name = "br27"} : <i32>
    %144 = br %129 {handshake.bb = 8 : ui32, handshake.name = "br28"} : <i64>
    %145 = br %130 {handshake.bb = 8 : ui32, handshake.name = "br29"} : <i32>
    %146 = br %131 {handshake.bb = 8 : ui32, handshake.name = "br30"} : <i64>
    %147 = br %result_80 {handshake.bb = 8 : ui32, handshake.name = "br31"} : <>
    %148 = mux %index_83 [%trueResult_60, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %149 = mux %index_83 [%trueResult_62, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %index_83 [%trueResult_64, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %index_83 [%trueResult_66, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %152 = mux %index_83 [%trueResult_68, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %index_83 [%trueResult_70, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %index_83 [%trueResult_72, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %155 = mux %index_83 [%trueResult_74, %trueResult_98] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = mux %index_83 [%trueResult_76, %trueResult_100] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_82, %index_83 = control_merge [%trueResult_78, %trueResult_102]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %157 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %158 = constant %157 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %159 = addi %149, %152 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %160 = extsi %159 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %161 = addi %148, %160 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %162 = addi %149, %158 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %163 = cmpi slt, %162, %150 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %163, %161 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_86, %falseResult_87 = cond_br %163, %162 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %163, %150 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %163, %151 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <i64>
    %trueResult_92, %falseResult_93 = cond_br %163, %152 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %163, %153 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %163, %154 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i64>
    %trueResult_98, %falseResult_99 = cond_br %163, %155 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %163, %156 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i64>
    %trueResult_102, %falseResult_103 = cond_br %163, %result_82 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %164 = mux %index_105 [%falseResult_61, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %165 = mux %index_105 [%falseResult_65, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = mux %index_105 [%falseResult_67, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %167 = mux %index_105 [%falseResult_69, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %index_105 [%falseResult_71, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %index_105 [%falseResult_73, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %170 = mux %index_105 [%falseResult_75, %falseResult_99] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = mux %index_105 [%falseResult_77, %falseResult_101] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %result_104, %index_105 = control_merge [%falseResult_79, %falseResult_103]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %172 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %173 = constant %172 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %174 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %175 = constant %174 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %176 = addi %166, %175 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %177 = muli %176, %166 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %178 = subi %173, %166 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %179 = shli %177, %178 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %180 = muli %171, %179 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %181 = addi %164, %180 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %182 = br %181 {handshake.bb = 10 : ui32, handshake.name = "br32"} : <i64>
    %183 = br %165 {handshake.bb = 10 : ui32, handshake.name = "br33"} : <i32>
    %184 = br %166 {handshake.bb = 10 : ui32, handshake.name = "br34"} : <i64>
    %185 = br %167 {handshake.bb = 10 : ui32, handshake.name = "br35"} : <i32>
    %186 = br %168 {handshake.bb = 10 : ui32, handshake.name = "br36"} : <i32>
    %187 = br %169 {handshake.bb = 10 : ui32, handshake.name = "br37"} : <i64>
    %188 = br %170 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i32>
    %189 = br %171 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i64>
    %190 = br %result_104 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <>
    %191 = mux %index_107 [%139, %182] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %192 = mux %index_107 [%140, %183] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %193 = mux %index_107 [%141, %184] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %194 = mux %index_107 [%142, %185] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %195 = mux %index_107 [%143, %186] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %196 = mux %index_107 [%144, %187] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %197 = mux %index_107 [%145, %188] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = mux %index_107 [%146, %189] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_106, %index_107 = control_merge [%147, %190]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %199 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %200 = constant %199 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 101 : i32} : <>, <i32>
    %201 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %202 = constant %201 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %203 = addi %196, %191 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %204 = addi %197, %202 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i32>
    %205 = cmpi ult, %204, %200 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_108, %falseResult_109 = cond_br %205, %203 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %trueResult_110, %falseResult_111 = cond_br %205, %204 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_112, %falseResult_113 = cond_br %205, %198 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %trueResult_114, %falseResult_115 = cond_br %205, %192 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %205, %193 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_118, %falseResult_119 = cond_br %205, %194 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %205, %195 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_122, %falseResult_123 = cond_br %205, %result_106 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <>
    %206 = mux %index_125 [%falseResult_35, %falseResult_109] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %result_124, %index_125 = control_merge [%falseResult_33, %falseResult_123]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %207 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %208 = constant %207 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %209 = shrui %206, %208 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %210 = xori %206, %209 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %211 = trunci %210 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %212 = br %211 {handshake.bb = 12 : ui32, handshake.name = "br41"} : <i32>
    %213 = br %result_124 {handshake.bb = 12 : ui32, handshake.name = "br42"} : <>
    %214 = mux %index_127 [%78, %212] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_126, %index_127 = control_merge [%79, %213]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %214, %arg2 : <i32>, <>
  }
}

