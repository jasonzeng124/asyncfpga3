module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %1 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %2 = cmpi slt, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %2, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %3 = mux %index [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%falseResult, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%falseResult_5, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 6 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %20 = subi %3, %5 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %21 = addi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = addi %4, %11 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %23 = cmpi slt, %20, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24 = subi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %25 = addi %5, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %26 = addi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %27 = cmpi slt, %24, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %28 = select %23[%20, %24] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %29 = select %23[%21, %25] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %30 = select %23[%22, %26] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %31 = cmpi sge, %20, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %32 = andi %31, %27 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %33 = ori %23, %32 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %34 = subi %24, %25 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %35 = addi %5, %15 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %36 = addi %4, %17 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %37 = cmpi slt, %34, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %38 = select %33[%28, %34] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %39 = select %33[%29, %35] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %40 = select %33[%30, %36] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %41 = xori %33, %7 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %42 = andi %41, %37 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %43 = ori %33, %42 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %44 = subi %34, %35 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %45 = addi %5, %19 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %46 = addi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %47 = cmpi slt, %44, %45 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %48 = select %43[%38, %44] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %49 = select %43[%39, %45] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %50 = select %43[%40, %46] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %51 = xori %43, %7 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %52 = andi %51, %47 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %53 = ori %43, %52 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %53, %50 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %53, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %53, %48 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %53, %49 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %54 = mux %index_15 [%trueResult, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %54, %arg1 : <i32>, <>
  }
}

