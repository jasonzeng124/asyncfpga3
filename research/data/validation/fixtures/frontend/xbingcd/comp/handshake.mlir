module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %1 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %2 = cmpi eq, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %2, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_0, %falseResult_1 = cond_br %2, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %trueResult_6, %falseResult_7 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %3 = mux %index [%falseResult_5, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %4 = mux %index [%falseResult_1, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %5 = mux %index [%falseResult, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %6 = mux %index [%falseResult_5, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = mux %index [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 0 : i64} : <>, <i64>
    %14 = andi %5, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %15 = cmpi eq, %14, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %16 = shrui %5, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %17 = shrui %4, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %18 = xori %5, %7 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %19 = shrui %18, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %20 = andi %5, %7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %21 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %22 = shrui %4, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %23 = addi %22, %6 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %24 = select %15[%16, %21] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %25 = select %15[%17, %23] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %26 = shrui %3, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %27 = cmpi eq, %26, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %28 = andi %24, %11 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %29 = cmpi eq, %28, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %30 = shrui %24, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %31 = shrui %25, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %32 = xori %24, %7 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %33 = shrui %32, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %34 = andi %24, %7 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %35 = addi %33, %34 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %36 = shrui %25, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %37 = addi %36, %6 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %38 = select %29[%30, %35] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %39 = select %29[%31, %37] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %40 = shrui %26, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %41 = cmpi eq, %40, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %42 = select %27[%24, %38] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %43 = select %27[%25, %39] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %44 = select %27[%26, %40] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %45 = cmpi ne, %26, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %46 = andi %45, %41 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %47 = ori %27, %46 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %48 = andi %38, %11 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %49 = cmpi eq, %48, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %50 = shrui %38, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %51 = shrui %39, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %52 = xori %38, %7 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %53 = shrui %52, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %54 = andi %38, %7 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %55 = addi %53, %54 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %56 = shrui %39, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %57 = addi %56, %6 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %58 = select %49[%50, %55] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %59 = select %49[%51, %57] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %60 = shrui %40, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %61 = cmpi eq, %60, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %62 = select %47[%42, %58] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %63 = select %47[%43, %59] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %64 = select %47[%44, %60] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %65 = xori %47, %9 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %66 = andi %65, %61 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %67 = ori %47, %66 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %68 = andi %58, %11 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %69 = cmpi eq, %68, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %70 = shrui %58, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %71 = shrui %59, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %72 = xori %58, %7 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %73 = shrui %72, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %74 = andi %58, %7 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %75 = addi %73, %74 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %76 = shrui %59, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %77 = addi %76, %6 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %78 = select %69[%70, %75] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %79 = select %69[%71, %77] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %80 = shrui %60, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %81 = cmpi eq, %80, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %82 = select %67[%62, %78] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %83 = select %67[%63, %79] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %84 = select %67[%64, %80] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %85 = xori %67, %9 {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %86 = andi %85, %81 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %87 = ori %67, %86 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %87, %82 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %87, %83 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %87, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %87, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %87, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %87, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %88 = mux %index_21 [%trueResult, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %89 = mux %index_21 [%trueResult_0, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %91 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %92 = xori %88, %89 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %93 = shrui %92, %91 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %94 = xori %89, %93 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %95 = xori %94, %88 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %96, %arg2 : <i32>, <>
  }
}

