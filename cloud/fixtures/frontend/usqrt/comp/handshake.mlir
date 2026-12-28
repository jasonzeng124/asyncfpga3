module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %1 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %2 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i64>
    %3 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i64>
    %4 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %5 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %6 = mux %index [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = mux %index [%3, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %8 = mux %index [%3, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %9 = mux %index [%4, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 32 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 30 : i64} : <>, <i64>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %22 = shli %8, %21 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %23 = shrui %6, %19 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %24 = andi %23, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %25 = ori %22, %24 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %26 = shli %6, %21 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %27 = shli %7, %15 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %28 = shli %7, %21 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %29 = ori %28, %15 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %30 = cmpi ult, %25, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %31 = subi %25, %29 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %32 = ori %27, %15 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %33 = select %30[%25, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %34 = select %30[%27, %32] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %35 = shli %33, %21 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %36 = shrui %26, %19 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %37 = andi %36, %17 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %38 = ori %35, %37 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %39 = shli %26, %21 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %40 = shli %34, %15 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %41 = shli %34, %21 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %42 = ori %41, %15 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %43 = cmpi ult, %38, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %44 = subi %38, %42 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %45 = ori %40, %15 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %46 = select %43[%38, %44] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %47 = select %43[%40, %45] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %48 = addi %9, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %49 = cmpi ult, %48, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult, %falseResult = cond_br %49, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    %trueResult_0, %falseResult_1 = cond_br %49, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %49, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    %trueResult_4, %falseResult_5 = cond_br %49, %48 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %49, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %50 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %result_8, %index_9 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %53 = shrui %50, %52 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %54 = xori %50, %53 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %55 = trunci %54 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %55, %arg1 : <i32>, <>
  }
}

