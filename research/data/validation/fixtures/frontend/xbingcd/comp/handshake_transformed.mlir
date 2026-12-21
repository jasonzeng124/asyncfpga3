module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %11:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %12 = mux %20#0 [%11#1, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %20#1 [%9, %falseResult_29] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %20#2 [%6, %falseResult_27] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %17 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %18 = mux %20#3 [%11#0, %falseResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = mux %20#4 [%falseResult_7, %falseResult_37] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_31]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %25 = cmpi eq, %23, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %26#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %26#3, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %26#4, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %26#5, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %27 = merge %trueResult_8 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %28 = merge %trueResult_10 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i64>
    %29 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i64>
    %30 = merge %trueResult_14 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i64>
    %31 = merge %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_21 {handshake.name = "sink2"} : <i1>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %35 = shrui %31, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %36 = shrui %30, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %37 = br %35 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i64>
    %38 = br %36 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i64>
    %39 = br %27 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i64>
    %40 = br %28 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i64>
    %41 = br %29 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i64>
    %42 = br %result_20 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %43 = merge %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i64>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %45 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %47 = merge %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i64>
    %48 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge8"} : <i64>
    %49 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge9"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %result_22, %index_23 = control_merge [%falseResult_19]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink3"} : <i1>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %54 = xori %50#1, %46#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %55 = shrui %54, %53#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %56 = andi %50#0, %46#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %57 = addi %55, %56 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %58 = shrui %48, %53#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %59 = addi %58, %44#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %60 = br %57 {handshake.bb = 3 : ui32, handshake.name = "br8"} : <i64>
    %61 = br %59 {handshake.bb = 3 : ui32, handshake.name = "br9"} : <i64>
    %62 = br %44#0 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <i64>
    %63 = br %46#0 {handshake.bb = 3 : ui32, handshake.name = "br11"} : <i64>
    %64 = br %47 {handshake.bb = 3 : ui32, handshake.name = "br12"} : <i64>
    %65 = br %result_22 {handshake.bb = 3 : ui32, handshake.name = "br13"} : <>
    %66 = mux %71#0 [%37, %60] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %67 = mux %71#1 [%38, %61] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %68 = mux %71#2 [%39, %62] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %69 = mux %71#3 [%40, %63] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %70 = mux %71#4 [%41, %64] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_24, %index_25 = control_merge [%42, %65]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %71:5 = fork [5] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %72 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %73 = constant %72 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %74 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %75 = constant %74 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %76 = shrui %70, %73 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %77:2 = fork [2] %76 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %78 = cmpi eq, %77#1, %75 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %79:6 = fork [6] %78 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %79#5, %66 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %79#4, %67 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_30, %falseResult_31 = cond_br %79#3, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_32, %falseResult_33 = cond_br %79#2, %77#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink4"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %79#1, %68 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink5"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %79#0, %69 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    sink %trueResult_36 {handshake.name = "sink6"} : <i64>
    %80 = mux %84#0 [%7, %trueResult_26] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %81:2 = fork [2] %80 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i64>
    %82 = mux %84#1 [%10, %trueResult_28] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %83:2 = fork [2] %82 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i64>
    %result_38, %index_39 = control_merge [%trueResult_2, %trueResult_30]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %84:2 = fork [2] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    sink %result_38 {handshake.name = "sink7"} : <>
    %85 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %86 = constant %85 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %87 = xori %81#1, %83#1 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %88 = shrui %87, %86 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %89 = xori %83#0, %88 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %90 = xori %89, %81#0 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %91 = trunci %90 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %91, %0#2 : <i32>, <>
  }
}

