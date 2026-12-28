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
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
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
    %29 = subi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %30 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %31 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %34 = br %26#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %urcmpi20s = source {handshake.bb = 2 : ui32, handshake.name = "sourceurcmpi20"} : <>
    %urcmpi20c = constant %urcmpi20s {handshake.bb = 2 : ui32, handshake.name = "constanturcmpi20", value = -2 : i32} : <>, <i32>
    %urcmpi20d = addi %29, %urcmpi20c {handshake.bb = 2 : ui32, handshake.name = "addiurcmpi20"} : <i32>
    %35 = br %urcmpi20d {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %36 = br %28#1 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %37 = mux %43#1 [%32, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %43#2 [%33, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = mux %43#0 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %41 = mux %43#3 [%35, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result_16, %index_17 = control_merge [%36, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %43:4 = fork [4] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 5 : i32} : <>, <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 17 : i32} : <>, <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 13 : i32} : <>, <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = shli %39#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %56 = xori %39#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = shrui %57#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %59 = xori %57#0, %58 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = shli %60#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %62 = xori %60#0, %61 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = shli %63#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %65 = xori %63#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %67 = shrui %66#1, %51#0 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %70 = shli %69#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %71 = xori %69#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %urcmpi2f:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "forkurcmpi2f"} : <i32>
    %72 = addi %urcmpi2f#0, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %74 = cmpi ne, %urcmpi2f#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %75:5 = fork [5] %74 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %75#4, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %75#3, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %76:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %75#0, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %75#2, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %75#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %77 = mux %80#1 [%22, %76#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = mux %80#2 [%trueResult_6, %76#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = mux %80#0 [%trueResult_8, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i1>, <i1>] to <i1>
    %result_28, %index_29 = control_merge [%trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %80:3 = fork [3] %index_29 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %81 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %82 = constant %81 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %83 = cmpi ne, %79, %82 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i1>
    %84:3 = fork [3] %83 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %84#0, %78 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink7"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %84#1, %result_28 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %84#2, %77 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink8"} : <i32>
    %85 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %result_36, %index_37 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink9"} : <i1>
    %87 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %88 = constant %87 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %89 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %90 = constant %89 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 17 : i32} : <>, <i32>
    %91 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %92 = constant %91 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 13 : i32} : <>, <i32>
    %93 = shli %86#1, %92 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i32>
    %94 = xori %86#0, %93 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %96 = shrui %95#1, %90 {handshake.bb = 5 : ui32, handshake.name = "shrui2"} : <i32>
    %97 = xori %95#0, %96 {handshake.bb = 5 : ui32, handshake.name = "xori7"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %99 = shli %98#1, %88 {handshake.bb = 5 : ui32, handshake.name = "shli5"} : <i32>
    %100 = xori %98#0, %99 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %101 = br %100 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <i32>
    %102 = br %result_36 {handshake.bb = 5 : ui32, handshake.name = "br8"} : <>
    %103 = mux %index_39 [%falseResult, %falseResult_35, %101] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %falseResult_33, %102]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_38 {handshake.name = "sink10"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %103, %0#0 : <i32>, <>
  }
}

