module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %1 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %2 = cmpi eq, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %2, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    %trueResult_0, %falseResult_1 = cond_br %2, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_6, %falseResult_7 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %3 = mux %index [%falseResult_5, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %4 = mux %index [%falseResult_1, %falseResult_29] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %5 = mux %index [%falseResult, %falseResult_27] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %6 = mux %index [%falseResult_5, %falseResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = mux %index [%falseResult_7, %falseResult_37] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_31]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i64} : <>, <i64>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 0 : i64} : <>, <i64>
    %12 = andi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %13 = cmpi eq, %12, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %13, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %13, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %13, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %13, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %13, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %13, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %14 = merge %trueResult_8 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %15 = merge %trueResult_10 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i64>
    %16 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i64>
    %17 = merge %trueResult_14 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i64>
    %18 = merge %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %19 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %21 = shrui %18, %20 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %22 = shrui %17, %20 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %23 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i64>
    %24 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i64>
    %25 = br %14 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i64>
    %26 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i64>
    %27 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i64>
    %28 = br %result_20 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %29 = merge %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i64>
    %30 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i64>
    %31 = merge %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i64>
    %32 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge8"} : <i64>
    %33 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge9"} : <i64>
    %result_22, %index_23 = control_merge [%falseResult_19]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %36 = xori %33, %30 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %37 = shrui %36, %35 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %38 = andi %33, %30 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %39 = addi %37, %38 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %40 = shrui %32, %35 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %41 = addi %40, %29 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %42 = br %39 {handshake.bb = 3 : ui32, handshake.name = "br8"} : <i64>
    %43 = br %41 {handshake.bb = 3 : ui32, handshake.name = "br9"} : <i64>
    %44 = br %29 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <i64>
    %45 = br %30 {handshake.bb = 3 : ui32, handshake.name = "br11"} : <i64>
    %46 = br %31 {handshake.bb = 3 : ui32, handshake.name = "br12"} : <i64>
    %47 = br %result_22 {handshake.bb = 3 : ui32, handshake.name = "br13"} : <>
    %48 = mux %index_25 [%23, %42] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = mux %index_25 [%24, %43] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = mux %index_25 [%25, %44] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = mux %index_25 [%26, %45] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = mux %index_25 [%27, %46] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_24, %index_25 = control_merge [%28, %47]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %53 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %54 = constant %53 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %55 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %56 = constant %55 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %57 = shrui %52, %54 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %58 = cmpi eq, %57, %56 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %58, %48 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %58, %49 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_30, %falseResult_31 = cond_br %58, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_32, %falseResult_33 = cond_br %58, %57 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %trueResult_34, %falseResult_35 = cond_br %58, %50 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    %trueResult_36, %falseResult_37 = cond_br %58, %51 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    %59 = mux %index_39 [%trueResult, %trueResult_26] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %60 = mux %index_39 [%trueResult_0, %trueResult_28] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %result_38, %index_39 = control_merge [%trueResult_2, %trueResult_30]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %61 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %63 = xori %59, %60 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %64 = shrui %63, %62 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %65 = xori %60, %64 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %66 = xori %65, %59 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %67 = trunci %66 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %67, %arg2 : <i32>, <>
  }
}

