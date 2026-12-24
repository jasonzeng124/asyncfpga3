module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = cmpi sgt, %arg1, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %1, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %1, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %1, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %1, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %2 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %3 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %4 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %5 = constant %4 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %9 = addi %3, %7 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %10 = andi %3, %5 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %11 = cmpi ult, %9, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %11, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %11, %2 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %11, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %11, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %11, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %12 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %13 = merge %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %14 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_16, %index_17 = control_merge [%falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %15 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = -2 : i32} : <>, <i32>
    %17 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %19 = constant %result_16 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %20 = subi %13, %14 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %21 = addi %20, %16 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %22 = shrui %21, %18 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %23 = shli %22, %18 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %24 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %25 = br %12 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %26 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %27 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %28 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %29 = br %result_16 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %30 = mux %index_19 [%24, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_19 [%24, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_19 [%25, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_19 [%26, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %index_19 [%27, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %index_19 [%28, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%29, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 90 : i32} : <>, <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %42 = muli %31, %32 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %43 = xori %30, %39 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %44 = addi %42, %43 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %45 = addi %30, %41 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %46 = muli %44, %32 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %47 = xori %45, %39 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %48 = addi %46, %47 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %49 = addi %30, %37 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %50 = cmpi ne, %49, %34 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %50, %49 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %50, %48 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %50, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %50, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %50, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %50, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %50, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %51 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %52 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %53 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %54 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_34, %index_35 = control_merge [%falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %55 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %56 = constant %55 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %57 = addi %54, %56 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %58 = br %51 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %59 = br %57 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %60 = br %52 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %61 = br %53 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %62 = br %result_34 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <>
    %63 = mux %index_37 [%trueResult_6, %58] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %index_37 [%trueResult_6, %59] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = mux %index_37 [%trueResult_6, %58] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %index_37 [%trueResult_8, %60] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = mux %index_37 [%trueResult_10, %61] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%trueResult_12, %62]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %68 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 90 : i32} : <>, <i32>
    %70 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %71 = constant %70 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %72 = cmpi ne, %67, %71 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %73 = muli %65, %66 {handshake.bb = 5 : ui32, handshake.name = "muli2"} : <i32>
    %74 = xori %64, %69 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %75 = addi %73, %74 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %76 = select %72[%75, %63] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %77 = br %76 {handshake.bb = 5 : ui32, handshake.name = "br14"} : <i32>
    %78 = br %result_36 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <>
    %79 = mux %index_39 [%falseResult_5, %77] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %78]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %79, %arg2 : <i32>, <>
  }
}

