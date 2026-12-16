module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -1 : i32} : <>, <i32>
    %3 = cmpi eq, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %4 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %5 = merge %falseResult_5 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %9 = cmpi sgt, %4, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %10 = subi %8, %4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %11 = select %9[%4, %10] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %12 = cmpi sgt, %5, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %13 = subi %8, %5 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %14 = select %12[%5, %13] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %15 = cmpi slt, %11, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %15, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %15, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %15, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %15, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %15, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %15, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %16 = mux %index_19 [%falseResult_15, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %index_19 [%falseResult_7, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %index_19 [%falseResult_9, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_19 [%falseResult_11, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = mux %index_19 [%falseResult_17, %falseResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%falseResult_13, %falseResult_27]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %31 = subi %16, %20 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %32 = addi %17, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %33 = cmpi slt, %31, %20 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %34 = subi %31, %20 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %35 = addi %17, %26 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = cmpi slt, %34, %20 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %37 = select %33[%31, %34] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %38 = select %33[%32, %35] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %39 = cmpi sge, %31, %20 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %40 = andi %39, %36 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %41 = ori %33, %40 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %42 = subi %34, %20 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %43 = addi %17, %28 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %44 = cmpi slt, %42, %20 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %45 = select %41[%37, %42] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %46 = select %41[%38, %43] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %47 = xori %41, %22 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %48 = andi %47, %44 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %49 = ori %41, %48 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %50 = subi %42, %20 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %51 = addi %17, %30 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %52 = cmpi slt, %50, %20 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %53 = select %49[%45, %50] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %54 = select %49[%46, %51] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %55 = xori %49, %22 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %56 = andi %55, %52 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %57 = ori %49, %56 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %57, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %57, %18 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %57, %19 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %57, %result_18 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %57, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %57, %20 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %58 = mux %index_33 [%trueResult_6, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %index_33 [%trueResult_8, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %index_33 [%trueResult_10, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_12, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %63 = xori %59, %60 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %64 = cmpi slt, %63, %62 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i32>
    %65 = subi %62, %58 {handshake.bb = 3 : ui32, handshake.name = "subi6"} : <i32>
    %66 = select %64[%65, %58] {handshake.bb = 3 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %67 = br %66 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %68 = br %result_32 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <>
    %69 = mux %index_35 [%trueResult, %67] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%trueResult_0, %68]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %69, %arg2 : <i32>, <>
  }
}

