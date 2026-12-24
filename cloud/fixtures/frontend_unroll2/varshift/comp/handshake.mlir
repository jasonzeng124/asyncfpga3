module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 1540483477 : i32} : <>, <i32>
    %3 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %4 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %5 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %6 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1540483477 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %11 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %12 = addi %5, %10 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %13 = andi %5, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %14 = cmpi ult, %12, %8 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %14, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %14, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %14, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %14, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %14, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %14, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %15 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %16 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %17 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %18 = constant %result_18 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1540483477 : i32} : <>, <i32>
    %19 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %22 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %23 = constant %result_18 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i32} : <>, <i32>
    %24 = subi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %25 = addi %24, %20 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %26 = shrui %25, %22 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %27 = shli %26, %22 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %28 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %29 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %30 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %31 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %32 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %33 = br %27 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %34 = br %result_18 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <>
    %35 = mux %index_21 [%28, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %index_21 [%29, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %index_21 [%30, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %index_21 [%31, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %index_21 [%32, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %index_21 [%33, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%34, %trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 31 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 7 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 27 : i32} : <>, <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %51 = shrui %36, %48 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %52 = andi %51, %46 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %53 = shli %36, %52 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %54 = shrui %37, %51 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %55 = xori %53, %54 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %56 = xori %51, %44 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %57 = shrsi %36, %56 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %58 = xori %55, %57 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %59 = xori %58, %35 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %60 = addi %35, %50 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %61 = shrui %59, %48 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %62 = andi %61, %46 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i32>
    %63 = shli %59, %62 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %64 = shrui %37, %61 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %65 = xori %63, %64 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %66 = xori %61, %44 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %67 = shrsi %59, %66 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %68 = xori %65, %67 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %69 = xori %68, %60 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %70 = addi %35, %42 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %71 = cmpi ne, %70, %39 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %71, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %71, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %71, %37 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %71, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %71, %39 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %71, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %71, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %72 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %73 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %74 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %75 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_35]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %76 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %77 = constant %76 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %78 = addi %75, %77 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %79 = br %72 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %80 = br %78 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %81 = br %73 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %82 = br %74 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %83 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %84 = mux %index_39 [%trueResult_6, %79] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %85 = mux %index_39 [%trueResult_6, %80] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %86 = mux %index_39 [%trueResult_8, %79] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %87 = mux %index_39 [%trueResult_10, %81] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %88 = mux %index_39 [%trueResult_12, %82] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%trueResult_14, %83]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %89 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %90 = constant %89 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 0 : i32} : <>, <i32>
    %91 = cmpi ne, %88, %90 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %91, %87 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %91, %85 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %91, %86 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %91, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %91, %84 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %92 = merge %trueResult_40 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %93 = merge %trueResult_42 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %94 = merge %trueResult_44 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %result_50, %index_51 = control_merge [%trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %95 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %96 = constant %95 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 31 : i32} : <>, <i32>
    %97 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %98 = constant %97 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %99 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %100 = constant %99 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 27 : i32} : <>, <i32>
    %101 = shrui %94, %100 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i32>
    %102 = andi %101, %98 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i32>
    %103 = shli %94, %102 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %104 = shrui %92, %101 {handshake.bb = 6 : ui32, handshake.name = "shrui6"} : <i32>
    %105 = xori %103, %104 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %106 = xori %101, %96 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %107 = shrsi %94, %106 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %108 = xori %105, %107 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %109 = xori %108, %93 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %110 = br %109 {handshake.bb = 6 : ui32, handshake.name = "br15"} : <i32>
    %111 = br %result_50 {handshake.bb = 6 : ui32, handshake.name = "br16"} : <>
    %112 = mux %index_53 [%falseResult_5, %falseResult_49, %110] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_47, %111]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %112, %arg2 : <i32>, <>
  }
}

