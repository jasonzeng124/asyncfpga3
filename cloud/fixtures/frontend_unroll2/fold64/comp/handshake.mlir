module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 255 : i32} : <>, <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %4 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 81985529216486895 : i64} : <>, <i64>
    %5 = trunci %arg0 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %6 = andi %5, %1 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i32>
    %7 = cmpi ugt, %6, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %7, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %trueResult_0, %falseResult_1 = cond_br %7, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %7, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %7, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %8 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i64>
    %9 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %10 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i64} : <>, <i64>
    %11 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 81985529216486895 : i64} : <>, <i64>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %16 = addi %9, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %9, %13 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i32>
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %18, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_8, %falseResult_9 = cond_br %18, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %18, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %18, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %18, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %18, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %19 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i64>
    %20 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %21 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %22 = constant %result_18 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 81985529216486895 : i64} : <>, <i64>
    %23 = constant %result_18 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i32} : <>, <i32>
    %24 = subi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %25 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %26 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i64>
    %27 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i64>
    %28 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %29 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %30 = br %result_18 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %31 = mux %index_21 [%25, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_21 [%26, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %33 = mux %index_21 [%27, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %34 = mux %index_21 [%28, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %index_21 [%29, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%30, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %44 = shli %33, %43 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %45 = xori %32, %44 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %46 = addi %33, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %47 = cmpi ult, %46, %32 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %48 = shrui %32, %41 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %49 = addi %46, %48 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %50 = select %47[%49, %46] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %51 = shrui %32, %39 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %52 = xori %32, %51 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %53 = shli %50, %43 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %54 = xori %52, %53 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %55 = addi %50, %54 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %56 = cmpi ult, %55, %52 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %57 = shrui %52, %41 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %58 = addi %55, %57 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %59 = select %56[%58, %55] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60 = shrui %52, %39 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %61 = xori %52, %60 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %62 = addi %31, %37 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %63 = cmpi ne, %62, %35 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %63, %62 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %63, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %63, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %63, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %63, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %63, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %64 = mux %index_35 [%trueResult_6, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %65 = mux %index_35 [%trueResult_8, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %66 = mux %index_35 [%trueResult_10, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %67 = mux %index_35 [%trueResult_12, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%trueResult_14, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %68 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %70 = cmpi ne, %67, %69 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %70, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %trueResult_38, %falseResult_39 = cond_br %70, %66 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_40, %falseResult_41 = cond_br %70, %result_34 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %70, %64 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    %71 = merge %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i64>
    %72 = merge %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i64>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %73 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %74 = constant %73 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %75 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %76 = constant %75 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %77 = shli %72, %76 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %78 = xori %71, %77 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %79 = addi %72, %78 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %80 = cmpi ult, %79, %71 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %81 = shrui %71, %74 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %82 = addi %79, %81 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %83 = select %80[%82, %79] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %84 = br %83 {handshake.bb = 5 : ui32, handshake.name = "br8"} : <i64>
    %85 = br %result_44 {handshake.bb = 5 : ui32, handshake.name = "br9"} : <>
    %86 = mux %index_47 [%falseResult_5, %falseResult_43, %84] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_41, %85]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %87 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %88 = constant %87 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %89 = shrui %86, %88 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %90 = xori %86, %89 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %91 = trunci %90 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %91, %arg1 : <i32>, <>
  }
}

