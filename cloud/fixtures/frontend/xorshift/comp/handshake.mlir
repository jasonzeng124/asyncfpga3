module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %3 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %4 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %9 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %10 = addi %4, %8 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %11 = andi %4, %6 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %12 = cmpi ult, %10, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %12, %9 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %12, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %12, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %12, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %13 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %15 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %16 = constant %result_14 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %17 = subi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %18 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %19 = br %13 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %20 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %21 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %22 = br %result_14 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %23 = mux %index_17 [%18, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = mux %index_17 [%19, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %index_17 [%20, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %index_17 [%21, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%22, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %27 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %30 = constant %29 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 5 : i32} : <>, <i32>
    %31 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 17 : i32} : <>, <i32>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %34 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 13 : i32} : <>, <i32>
    %35 = shli %24, %34 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %36 = xori %24, %35 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %37 = shrui %36, %32 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = xori %36, %37 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %39 = shli %38, %30 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %40 = xori %38, %39 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %41 = shli %40, %34 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %42 = xori %40, %41 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %43 = shrui %42, %32 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %44 = xori %42, %43 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %45 = shli %44, %30 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %46 = xori %44, %45 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %47 = addi %23, %28 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %48 = cmpi ne, %47, %26 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %48, %47 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %48, %46 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %48, %25 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %48, %26 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %48, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %49 = mux %index_29 [%trueResult_4, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %index_29 [%trueResult_6, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = mux %index_29 [%trueResult_8, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_28, %index_29 = control_merge [%trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %52 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %53 = constant %52 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 0 : i32} : <>, <i32>
    %54 = cmpi ne, %51, %53 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %54, %50 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %54, %result_28 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %54, %49 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %55 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %result_36, %index_37 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %56 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %57 = constant %56 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %58 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %59 = constant %58 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 17 : i32} : <>, <i32>
    %60 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %61 = constant %60 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 13 : i32} : <>, <i32>
    %62 = shli %55, %61 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i32>
    %63 = xori %55, %62 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %64 = shrui %63, %59 {handshake.bb = 5 : ui32, handshake.name = "shrui2"} : <i32>
    %65 = xori %63, %64 {handshake.bb = 5 : ui32, handshake.name = "xori7"} : <i32>
    %66 = shli %65, %57 {handshake.bb = 5 : ui32, handshake.name = "shli5"} : <i32>
    %67 = xori %65, %66 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %68 = br %67 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <i32>
    %69 = br %result_36 {handshake.bb = 5 : ui32, handshake.name = "br8"} : <>
    %70 = mux %index_39 [%falseResult, %falseResult_35, %68] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %falseResult_33, %69]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %70, %arg2 : <i32>, <>
  }
}

