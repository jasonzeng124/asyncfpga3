module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %4 = mux %index [%trueResult, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%trueResult_0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_40]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %10 = andi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %11 = cmpi eq, %10, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %11, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %11, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %11, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %12 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %13 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %14 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %15 = constant %14 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 3 : i32} : <>, <i32>
    %16 = andi %12, %15 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i32>
    %17 = cmpi eq, %16, %15 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %17, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %17, %13 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %17, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %18 = mux %index_19 [%trueResult_12, %falseResult_27] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_19 [%trueResult_14, %falseResult_29] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%trueResult_16, %falseResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %20 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %21 = constant %20 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %26 = shrsi %18, %25 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %27 = addi %19, %25 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %28 = andi %26, %23 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i32>
    %29 = cmpi ne, %28, %23 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %30 = shrsi %26, %25 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %31 = addi %19, %21 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %32 = andi %30, %23 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i32>
    %33 = cmpi ne, %32, %23 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %34 = ori %29, %33 {handshake.bb = 3 : ui32, handshake.name = "ori0"} : <i1>
    %35 = select %29[%27, %31] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %36 = select %29[%26, %30] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %34, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %34, %36 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %34, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %34, %30 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %34, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %37 = mux %index_31 [%falseResult_15, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %index_31 [%falseResult_13, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_17, %trueResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %39 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %40 = constant %39 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %41 = addi %38, %40 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %42 = br %37 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %43 = br %41 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %44 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <>
    %45 = merge %trueResult_4 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i32>
    %46 = merge %trueResult_6 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_8]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %47 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %48 = constant %47 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %49 = shrsi %45, %48 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %50 = br %46 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %51 = br %49 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %52 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %53 = mux %index_35 [%42, %50] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %index_35 [%43, %51] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%44, %52]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %55 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %56 = constant %55 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %57 = addi %53, %56 {handshake.bb = 6 : ui32, handshake.name = "addi3"} : <i32>
    %58 = cmpi sgt, %54, %56 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %58, %54 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %58, %57 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %58, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %59 = mux %index_43 [%falseResult_1, %falseResult_39] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_42, %index_43 = control_merge [%falseResult_3, %falseResult_41]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %59, %arg1 : <i32>, <>
  }
}

