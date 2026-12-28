module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %4 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 0 : i32} : <>, <i32>
    %6 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -2 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %11 = addi %4, %10 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %12 = addi %4, %8 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %13 = andi %11, %6 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %14 = cmpi ult, %12, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %14, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %14, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %14, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %14, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %14, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %15 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %16 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %17 = constant %result_14 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %18 = constant %result_14 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %19 = subi %15, %16 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %20 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %21 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %22 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %23 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %24 = br %result_14 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %25 = mux %index_17 [%20, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %index_17 [%21, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %index_17 [%20, %falseResult_27] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %index_17 [%22, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %index_17 [%23, %falseResult_29] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%24, %falseResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %30 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %32 = addi %26, %25 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %33 = addi %32, %26 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %34 = addi %27, %31 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %35 = cmpi eq, %34, %29 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %35, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %35, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %35, %28 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %35, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %35, %34 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %35, %29 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %36 = mux %index_31 [%trueResult_4, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %index_31 [%trueResult_4, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %index_31 [%trueResult_6, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %index_31 [%trueResult_8, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_10, %trueResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %40 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %42 = cmpi ne, %39, %41 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %43 = addi %38, %37 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %44 = select %42[%43, %36] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %45 = br %44 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %46 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <>
    %47 = mux %index_33 [%trueResult, %45] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %46]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %47, %arg1 : <i32>, <>
  }
}

