module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %4 = mux %index [%falseResult, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i64} : <>, <i64>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i64} : <>, <i64>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %20 = addi %4, %11 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = addi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %22 = andi %5, %21 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %23 = cmpi eq, %22, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %24 = addi %4, %15 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %25 = addi %22, %9 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %26 = andi %22, %25 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %27 = cmpi eq, %26, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %28 = select %23[%20, %24] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %29 = select %23[%22, %26] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %30 = cmpi ne, %22, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %31 = andi %30, %27 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %32 = ori %23, %31 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %33 = addi %4, %17 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %34 = addi %26, %9 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %35 = andi %26, %34 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %36 = cmpi eq, %35, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %37 = select %32[%28, %33] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %38 = select %32[%29, %35] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %39 = xori %32, %7 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %40 = andi %39, %36 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %41 = ori %32, %40 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %42 = addi %4, %19 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %43 = addi %35, %9 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %44 = andi %35, %43 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %45 = cmpi eq, %44, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %46 = select %41[%37, %42] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %47 = select %41[%38, %44] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %48 = xori %41, %7 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %49 = andi %48, %45 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %50 = ori %41, %49 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %50, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %50, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %50, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %51 = mux %index_11 [%trueResult, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %51, %arg1 : <i32>, <>
  }
}

