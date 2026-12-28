module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %4 = mux %index [%trueResult, %trueResult_32] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%trueResult_0, %trueResult_34] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_36]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 0 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %10 = andi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %11 = cmpi eq, %10, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %11, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %11, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %11, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %12 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %13 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %14 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %15 = constant %14 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 3 : i32} : <>, <i32>
    %16 = andi %12, %15 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i32>
    %17 = cmpi eq, %16, %15 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %17, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %17, %13 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %17, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %18 = mux %index_19 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_19 [%trueResult_14, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%trueResult_16, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %20 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %21 = constant %20 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %23 = constant %22 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %24 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %25 = constant %24 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %26 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %27 = constant %26 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %28 = shrsi %18, %23 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %29 = addi %19, %23 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %30 = andi %28, %21 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i32>
    %31 = cmpi eq, %30, %21 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %32 = shrsi %28, %23 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %33 = addi %19, %25 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %34 = andi %32, %21 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i32>
    %35 = cmpi eq, %34, %21 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %36 = select %31[%32, %28] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37 = select %31[%33, %29] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %38 = andi %31, %35 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %39 = shrsi %32, %23 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %40 = addi %19, %21 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %41 = andi %39, %21 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i32>
    %42 = cmpi eq, %41, %21 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i32>
    %43 = select %38[%39, %36] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %44 = select %38[%40, %37] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %45 = andi %38, %42 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %46 = shrsi %39, %23 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %47 = addi %19, %27 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %48 = andi %46, %21 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i32>
    %49 = cmpi eq, %48, %21 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %50 = select %45[%46, %43] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %51 = select %45[%47, %44] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %52 = andi %45, %49 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %52, %50 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %52, %51 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %52, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %53 = mux %index_27 [%falseResult_15, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %index_27 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_26, %index_27 = control_merge [%falseResult_17, %falseResult_25]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %55 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %56 = constant %55 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %57 = addi %54, %56 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %58 = br %53 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %59 = br %57 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %60 = br %result_26 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <>
    %61 = merge %trueResult_4 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i32>
    %62 = merge %trueResult_6 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_28, %index_29 = control_merge [%trueResult_8]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    %63 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %65 = shrsi %61, %64 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %66 = br %62 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %67 = br %65 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %68 = br %result_28 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %69 = mux %index_31 [%58, %66] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = mux %index_31 [%59, %67] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%60, %68]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %71 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %72 = constant %71 {handshake.bb = 6 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %73 = addi %69, %72 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %74 = cmpi sgt, %70, %72 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %74, %70 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %74, %73 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %74, %result_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %75 = mux %index_39 [%falseResult_1, %falseResult_35] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %falseResult_37]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %75, %arg1 : <i32>, <>
  }
}

