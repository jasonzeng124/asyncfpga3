module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %24 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %25 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i1>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %28:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -2 : i32} : <>, <i32>
    %31 = subi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %32 = addi %31, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %33 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %34 = br %33 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %35 = extui %34 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %36 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %37 = br %26#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %38 = br %32 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %39 = br %28#1 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %40 = mux %47#1 [%35, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %42 = mux %47#2 [%36, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %44 = mux %47#0 [%37, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %45 = mux %47#3 [%38, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %result_16, %index_17 = control_merge [%39, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:4 = fork [4] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 17 : i32} : <>, <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 13 : i32} : <>, <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = shli %43#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %60 = xori %43#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %62 = shrui %61#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %63 = xori %61#0, %62 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %65 = shli %64#1, %52#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %66 = xori %64#0, %65 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %68 = shli %67#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %69 = xori %67#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %71 = shrui %70#1, %55#0 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %72 = xori %70#0, %71 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %74 = shli %73#1, %52#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %75 = xori %73#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %76 = addi %41#1, %49 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %77 = cmpi ne, %41#0, %46#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %78:5 = fork [5] %77 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %78#4, %76 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %78#3, %75 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %79:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %78#0, %44 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %78#2, %46#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %78#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %80 = mux %83#1 [%22, %79#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = mux %83#2 [%trueResult_6, %79#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %82 = mux %83#0 [%trueResult_8, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %83:3 = fork [3] %index_29 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %85 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %86 = cmpi ne, %82, %85 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i1>
    %87:3 = fork [3] %86 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %87#0, %81 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink7"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %87#1, %result_28 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %87#2, %80 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink8"} : <i32>
    %88 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %result_36, %index_37 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink9"} : <i1>
    %90 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %91 = constant %90 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %92 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %93 = constant %92 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %94 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %95 = constant %94 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %96 = shli %89#1, %95 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i32>
    %97 = xori %89#0, %96 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %99 = shrui %98#1, %93 {handshake.bb = 5 : ui32, handshake.name = "shrui2"} : <i32>
    %100 = xori %98#0, %99 {handshake.bb = 5 : ui32, handshake.name = "xori7"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %102 = shli %101#1, %91 {handshake.bb = 5 : ui32, handshake.name = "shli5"} : <i32>
    %103 = xori %101#0, %102 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %104 = br %103 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <i32>
    %105 = br %result_36 {handshake.bb = 5 : ui32, handshake.name = "br8"} : <>
    %106 = mux %index_39 [%falseResult, %falseResult_35, %104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %falseResult_33, %105]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_38 {handshake.name = "sink10"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %106, %0#0 : <i32>, <>
  }
}

