module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %24 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %25 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i3>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i3>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %28:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %29 = subi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %30 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %31 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i1>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %34 = br %26#0 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i3>
    %35 = br %29 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %36 = br %28#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <>
    %37 = mux %43#1 [%32, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %43#2 [%33, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = mux %43#0 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %41 = mux %43#3 [%35, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result_16, %index_17 = control_merge [%36, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %43:4 = fork [4] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %48:8 = fork [8] %47 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %51:8 = fork [8] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %54:8 = fork [8] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = shli %39#1, %54#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %56 = xori %39#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = shrui %57#1, %51#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %59 = xori %57#0, %58 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = shli %60#1, %48#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %62 = xori %60#0, %61 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = shli %63#1, %54#6 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %65 = xori %63#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %67 = shrui %66#1, %51#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %70 = shli %69#1, %48#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %71 = xori %69#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %73 = shli %72#1, %54#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %74 = xori %72#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %76 = shrui %75#1, %51#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %77 = xori %75#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %79 = shli %78#1, %48#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %80 = xori %78#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %82 = shli %81#1, %54#4 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %83 = xori %81#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %85 = shrui %84#1, %51#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %86 = xori %84#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %88 = shli %87#1, %48#4 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %89 = xori %87#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %91 = shli %90#1, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %92 = xori %90#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %94 = shrui %93#1, %51#3 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %95 = xori %93#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %97 = shli %96#1, %48#3 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %98 = xori %96#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %100 = shli %99#1, %54#2 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %101 = xori %99#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %103 = shrui %102#1, %51#2 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %104 = xori %102#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %106 = shli %105#1, %48#2 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %107 = xori %105#0, %106 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %109 = shli %108#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %110 = xori %108#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %112 = shrui %111#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %113 = xori %111#0, %112 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %115 = shli %114#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %116 = xori %114#0, %115 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %118 = shli %117#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %119 = xori %117#0, %118 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %121 = shrui %120#1, %51#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %122 = xori %120#0, %121 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %124 = shli %123#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %125 = xori %123#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %126 = addi %37, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %128 = cmpi ne, %127#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %129:5 = fork [5] %128 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %129#4, %127#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %129#3, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %130:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %129#0, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %129#2, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %129#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %131 = mux %135#1 [%22, %130#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %135#2 [%trueResult_6, %130#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %135#0 [%trueResult_8, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %134:2 = fork [2] %133 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_28, %index_29 = control_merge [%trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %135:3 = fork [3] %index_29 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %136:3 = fork [3] %result_28 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %137 = constant %136#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %138 = cmpi ne, %134#1, %137 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %139:5 = fork [5] %138 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %139#1, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink7"} : <i32>
    %140 = constant %136#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %139#4, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink8"} : <i1>
    %141 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %139#0, %134#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink9"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %139#2, %136#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %139#3, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink10"} : <i32>
    %142 = mux %148#1 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %143:2 = fork [2] %142 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %144 = mux %148#2 [%141, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %148#0 [%trueResult_34, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %146:2 = fork [2] %145 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %147 = extui %146#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_48]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %148:3 = fork [3] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %149 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %150 = constant %149 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %151 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %152 = constant %151 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %153 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %154 = constant %153 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %155 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %156 = constant %155 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %157 = shli %143#1, %156 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %158 = xori %143#0, %157 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %160 = shrui %159#1, %154 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %161 = xori %159#0, %160 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %163 = shli %162#1, %152 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %164 = xori %162#0, %163 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %165 = addi %144, %150 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %167 = cmpi ne, %166#1, %147 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %168:4 = fork [4] %167 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %168#3, %164 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %168#2, %166#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink11"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %168#0, %146#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink12"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %168#1, %result_40 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %169 = mux %index_51 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_50, %index_51 = control_merge [%falseResult_3, %falseResult_37, %falseResult_49]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_50 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %169, %0#0 : <i32>, <>
  }
}

