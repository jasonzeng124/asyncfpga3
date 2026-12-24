module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = cmpi slt, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %1, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %1, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %1, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %2 = mux %index [%falseResult, %falseResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %3 = mux %index [%falseResult_3, %falseResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%falseResult, %falseResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %7 = addi %3, %2 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %8 = shrsi %7, %6 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %9 = muli %8, %8 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %10 = cmpi eq, %9, %4 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %10, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %10, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %10, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %10, %2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %10, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %11 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %12 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %13 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %15 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %16 = constant %15 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %17 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %19 = muli %14, %14 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %20 = cmpi slt, %19, %11 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %21 = addi %14, %18 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %22 = addi %14, %16 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %23 = select %20[%21, %13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %24 = select %20[%12, %22] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %25 = cmpi sgt, %23, %24 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %25, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %25, %result_14 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %25, %11 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %25, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %26 = merge %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %27 = merge %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %28 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %result_24, %index_25 = control_merge [%falseResult_19]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %29 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %31 = addi %27, %28 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %32 = shrsi %31, %30 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %33 = muli %32, %32 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %34 = cmpi eq, %33, %26 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %34, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %34, %result_24 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %34, %26 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %34, %27 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %34, %28 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %35 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %36 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %37 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %38 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %39 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %40 = constant %39 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %42 = constant %41 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %43 = muli %38, %38 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %44 = cmpi slt, %43, %35 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %45 = addi %38, %42 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %46 = addi %38, %40 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %47 = select %44[%45, %36] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %48 = select %44[%37, %46] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %49 = cmpi sgt, %47, %48 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %49, %48 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %49, %result_36 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %49, %47 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %49, %35 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %50 = mux %index_47 [%trueResult, %trueResult_4, %trueResult_16, %trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux3"} : <i3>, [<i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_6, %trueResult_18, %trueResult_28, %trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>, <>, <>] to <>, <i3>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %50, %arg1 : <i32>, <>
  }
}

