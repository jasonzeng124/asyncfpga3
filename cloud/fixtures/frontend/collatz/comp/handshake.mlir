module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %2 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %3 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %4 = mux %index [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%falseResult, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 3 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %18 = andi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %19 = cmpi eq, %18, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = shrsi %4, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %21 = shli %4, %13 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %22 = addi %4, %21 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %23 = addi %22, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = select %19[%20, %23] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %25 = addi %5, %13 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %26 = cmpi eq, %24, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %27 = andi %24, %13 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i32>
    %28 = cmpi eq, %27, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %29 = shrsi %24, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %30 = shli %24, %13 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %31 = addi %24, %30 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %32 = addi %31, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %33 = select %28[%29, %32] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %34 = addi %5, %15 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %35 = cmpi eq, %33, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %36 = select %26[%24, %33] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %37 = select %26[%25, %34] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %38 = cmpi ne, %24, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %39 = andi %38, %35 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %40 = ori %26, %39 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %41 = andi %33, %13 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i32>
    %42 = cmpi eq, %41, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %43 = shrsi %33, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %44 = shli %33, %13 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %45 = addi %33, %44 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %46 = addi %45, %13 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %47 = select %42[%43, %46] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %48 = addi %5, %9 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %49 = cmpi eq, %47, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %50 = select %40[%36, %47] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %51 = select %40[%37, %48] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %52 = xori %40, %7 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %53 = andi %52, %49 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %54 = ori %40, %53 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %55 = andi %47, %13 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i32>
    %56 = cmpi eq, %55, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %57 = shrsi %47, %13 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %58 = shli %47, %13 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %59 = addi %47, %58 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %60 = addi %59, %13 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %61 = select %56[%57, %60] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %62 = addi %5, %17 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %63 = cmpi eq, %61, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %64 = select %54[%50, %61] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %65 = select %54[%51, %62] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %66 = xori %54, %7 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %67 = andi %66, %63 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %68 = ori %54, %67 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %68, %65 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %68, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %68, %64 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %69 = mux %index_11 [%trueResult, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %69, %arg1 : <i32>, <>
  }
}

