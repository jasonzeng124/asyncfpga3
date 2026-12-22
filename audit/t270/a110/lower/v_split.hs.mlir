module {
  handshake.func @gy7(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["p", "q", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -2147483648 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = -5 : i32} : <>, <i32>
    %3 = cmpi eq, %arg1, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %3, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %4 = mux %index [%falseResult, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%falseResult_5, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%falseResult_9, %falseResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_7, %falseResult_19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 254 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -2147483608 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 28 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1640531535 : i32} : <>, <i32>
    %17 = muli %4, %16 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %18 = xori %17, %6 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %19 = shrsi %18, %14 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %20 = cmpi sgt, %4, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = addi %4, %10 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %21, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %23 = cmpi eq, %22, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %24 = cmpi sle, %4, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %25 = andi %24, %23 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %26 = ori %20, %25 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %26, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %26, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %26, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %26, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %26, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %26, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %27 = merge %trueResult_10 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %28 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %29 = merge %trueResult_14 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %30 = merge %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %31 = constant %result_22 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -5 : i32} : <>, <i32>
    %32 = constant %result_22 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = -2147483606 : i32} : <>, <i32>
    %33 = constant %result_22 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = -2147483438 : i32} : <>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %29, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %29, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %29, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %29, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %29, %result_22 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %29, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %29, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %34 = merge %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %35 = merge %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %36 = merge %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %37 = merge %falseResult_37 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_33]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %38 = br %36 {handshake.bb = 3 : ui32, handshake.name = "br0"} : <i32>
    %39 = br %35 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %40 = br %37 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <i32>
    %41 = br %34 {handshake.bb = 3 : ui32, handshake.name = "br3"} : <i32>
    %42 = br %result_38 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <>
    %43 = mux %index_41 [%trueResult, %trueResult_24, %38] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %44 = mux %index_41 [%trueResult_0, %trueResult_26, %39] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %45 = mux %index_41 [%trueResult_2, %trueResult_28, %40] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %46 = mux %index_41 [%trueResult_4, %trueResult_30, %41] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_40, %index_41 = control_merge [%trueResult_6, %trueResult_32, %42]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    %47 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 33 : i32} : <>, <i32>
    %49 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %50 = constant %49 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = -1640531527 : i32} : <>, <i32>
    %51 = xori %46, %50 {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i32>
    %52 = addi %43, %48 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %53 = addi %52, %45 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %54 = addi %53, %51 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %55 = xori %54, %44 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %56 = xori %55, %51 {handshake.bb = 4 : ui32, handshake.name = "xori3"} : <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %56, %arg2 : <i32>, <>
  }
}

