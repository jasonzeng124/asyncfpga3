module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %4 = mux %index [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %5 = mux %index [%falseResult, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i64} : <>, <i64>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i64} : <>, <i64>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %20 = andi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %21 = cmpi eq, %20, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %22 = shrsi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %23 = shli %4, %13 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %24 = addi %4, %23 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %25 = addi %24, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %26 = select %21[%22, %25] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %27 = addi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %28 = cmpi eq, %26, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %29 = andi %26, %13 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %30 = cmpi eq, %29, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %31 = shrsi %26, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %32 = shli %26, %13 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %33 = addi %26, %32 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %34 = addi %33, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %35 = select %30[%31, %34] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %36 = addi %5, %15 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %37 = cmpi eq, %35, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %38 = select %28[%26, %35] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %39 = select %28[%27, %36] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %40 = cmpi ne, %26, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %41 = andi %40, %37 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %42 = ori %28, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %43 = andi %35, %13 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %44 = cmpi eq, %43, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %45 = shrsi %35, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %46 = shli %35, %13 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %47 = addi %35, %46 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %48 = addi %47, %13 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %49 = select %44[%45, %48] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %50 = addi %5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %51 = cmpi eq, %49, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %52 = select %42[%38, %49] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %53 = select %42[%39, %50] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %54 = xori %42, %7 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %55 = andi %54, %51 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %56 = ori %42, %55 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %57 = andi %49, %13 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %58 = cmpi eq, %57, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %59 = shrsi %49, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %60 = shli %49, %13 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %61 = addi %49, %60 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %62 = addi %61, %13 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %63 = select %58[%59, %62] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %64 = addi %5, %19 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %65 = cmpi eq, %63, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %66 = select %56[%52, %63] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %67 = select %56[%53, %64] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %68 = xori %56, %7 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %69 = andi %68, %65 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %70 = ori %56, %69 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %70, %67 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %70, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %70, %66 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %71 = mux %index_11 [%trueResult, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %71, %arg1 : <i32>, <>
  }
}

