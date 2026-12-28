module {
  handshake.func @nested(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %11:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -8 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = shrui %10#1, %18#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %23 = shli %22, %18#2 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %24 = addi %23, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %25 = shrui %24, %18#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %26 = shli %25, %18#0 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %27 = addi %26, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %28 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %29 = br %28 {handshake.bb = 1 : ui32, handshake.name = "br2"} : <i1>
    %30 = extui %29 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %31 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %32 = br %31 {handshake.bb = 1 : ui32, handshake.name = "br3"} : <i1>
    %33 = extui %32 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %34 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i32>
    %35 = br %10#0 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %36 = br %21 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %37 = br %27 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %38 = br %11#2 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <>
    %39 = mux %46#0 [%30, %trueResult_114] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %46#1 [%33, %trueResult_116] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %46#2 [%34, %trueResult_118] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %46#3 [%35, %trueResult_120] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %44 = mux %46#4 [%36, %trueResult_122] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %46#5 [%37, %trueResult_124] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_6, %index_7 = control_merge [%38, %trueResult_126]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %46:6 = fork [6] %index_7 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %49 = cmpi sgt, %43#1, %48 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %50:7 = fork [7] %49 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %50#6, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %50#5, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %50#4, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %50#3, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %50#2, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %50#1, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %50#0, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %51 = merge %trueResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %52 = merge %trueResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %55 = constant %63#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = -1 : i3} : <>, <i3>
    %56 = merge %trueResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %58 = merge %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %59 = merge %trueResult_16 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %60 = merge %trueResult_18 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink4"} : <i1>
    %61:2 = fork [2] %result_22 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    %64 = constant %63#1 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %65 = andi %54, %55 {handshake.bb = 3 : ui32, handshake.name = "andi0"} : <i3>
    %66 = cmpi ult, %57#1, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %67:9 = fork [9] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %68 = constant %61#0 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %67#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i1>
    sink %falseResult_25 {handshake.name = "sink5"} : <i1>
    %69 = extui %trueResult_24 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %67#8, %60 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %67#7, %51 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %67#6, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %67#5, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %71 = trunci %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %72 = extui %71 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %67#4, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %67#3, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %67#0, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %67#2, %61#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %73 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %74 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i32>
    %76 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %77 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %78 = merge %falseResult_37 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %79 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %80 = merge %falseResult_39 {handshake.bb = 4 : ui32, handshake.name = "merge14"} : <i3>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %82 = extui %81#1 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %result_42, %index_43 = control_merge [%falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink6"} : <i1>
    %83:2 = fork [2] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <>
    %84 = subi %75#1, %82 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %85 = constant %83#0 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %86 = br %85 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i1>
    %87 = extui %86 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %88 = br %79 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %89 = br %73 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %90 = br %75#0 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %91 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %92 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %93 = br %78 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i32>
    %94 = br %81#0 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i3>
    %95 = br %84 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %96 = br %83#1 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <>
    %97 = mux %110#1 [%87, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %98:9 = fork [9] %97 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i32>
    %99 = mux %110#2 [%88, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %100:2 = fork [2] %99 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i32>
    %101 = mux %110#3 [%89, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %110#4 [%90, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %110#5 [%91, %trueResult_54] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %110#6 [%92, %trueResult_56] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %110#7 [%93, %trueResult_58] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %106:9 = fork [9] %105 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i32>
    %107 = mux %110#0 [%94, %trueResult_60] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i3>, <i3>] to <i3>
    %108 = mux %110#8 [%95, %trueResult_62] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %109:2 = fork [2] %108 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %result_44, %index_45 = control_merge [%96, %trueResult_64]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %110:9 = fork [9] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %111 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %112 = constant %111 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %114 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %117 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %118 = constant %117 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %120 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %121 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %122 = constant %121 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %124 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %125 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %126 = constant %125 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = 3 : i32} : <>, <i32>
    %127:9 = fork [9] %126 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %128 = shli %100#1, %127#8 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %129 = xori %100#0, %128 {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i32>
    %130 = addi %129, %106#8 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i32>
    %131 = addi %130, %98#8 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %133 = addi %98#7, %122 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %134 = shli %132#1, %127#7 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %135 = xori %132#0, %134 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %136 = addi %135, %106#7 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %137 = addi %136, %133 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %139 = addi %98#6, %118 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %140 = shli %138#1, %127#6 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i32>
    %141 = xori %138#0, %140 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %142 = addi %141, %106#6 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %143 = addi %142, %139 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %145 = addi %98#5, %127#5 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %146 = shli %144#1, %127#4 {handshake.bb = 5 : ui32, handshake.name = "shli5"} : <i32>
    %147 = xori %144#0, %146 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %148 = addi %147, %106#5 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %149 = addi %148, %145 {handshake.bb = 5 : ui32, handshake.name = "addi13"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %151 = addi %98#4, %116 {handshake.bb = 5 : ui32, handshake.name = "addi14"} : <i32>
    %152 = shli %150#1, %127#3 {handshake.bb = 5 : ui32, handshake.name = "shli6"} : <i32>
    %153 = xori %150#0, %152 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %154 = addi %153, %106#4 {handshake.bb = 5 : ui32, handshake.name = "addi15"} : <i32>
    %155 = addi %154, %151 {handshake.bb = 5 : ui32, handshake.name = "addi16"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %157 = addi %98#3, %114 {handshake.bb = 5 : ui32, handshake.name = "addi17"} : <i32>
    %158 = shli %156#1, %127#2 {handshake.bb = 5 : ui32, handshake.name = "shli7"} : <i32>
    %159 = xori %156#0, %158 {handshake.bb = 5 : ui32, handshake.name = "xori5"} : <i32>
    %160 = addi %159, %106#3 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %161 = addi %160, %157 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %163 = addi %98#2, %112 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %164 = shli %162#1, %127#1 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %165 = xori %162#0, %164 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %166 = addi %165, %106#2 {handshake.bb = 5 : ui32, handshake.name = "addi21"} : <i32>
    %167 = addi %166, %163 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %169 = addi %98#1, %120 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i32>
    %170 = shli %168#1, %127#0 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %171 = xori %168#0, %170 {handshake.bb = 5 : ui32, handshake.name = "xori7"} : <i32>
    %172 = addi %171, %106#1 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i32>
    %173 = addi %172, %169 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i32>
    %174 = addi %98#0, %124 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %176 = cmpi ne, %175#1, %109#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %177:10 = fork [10] %176 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %177#9, %175#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink7"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %177#8, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %178:2 = fork [2] %falseResult_49 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %177#7, %101 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %177#6, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %177#5, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %177#4, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %179:2 = fork [2] %falseResult_57 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %177#3, %106#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %177#0, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i3>
    %trueResult_62, %falseResult_63 = cond_br %177#2, %109#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %falseResult_63 {handshake.name = "sink8"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %177#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %180 = mux %190#1 [%70#0, %178#1] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %181 = mux %190#2 [%70#1, %179#1] {handshake.bb = 6 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = mux %190#3 [%trueResult_26, %178#0] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = mux %190#4 [%trueResult_28, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %184 = mux %190#5 [%trueResult_30, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %185 = mux %190#6 [%72, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = mux %190#7 [%trueResult_34, %179#0] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %187 = mux %190#8 [%trueResult_36, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %188 = mux %190#0 [%trueResult_38, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %189:2 = fork [2] %188 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i3>
    %result_66, %index_67 = control_merge [%trueResult_40, %falseResult_65]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %190:9 = fork [9] %index_67 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %191:3 = fork [3] %result_66 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <>
    %192 = constant %191#0 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 0 : i3} : <>, <i3>
    %193 = cmpi ne, %189#1, %192 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i3>
    %194:11 = fork [11] %193 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %194#1, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %falseResult_69 {handshake.name = "sink9"} : <i32>
    %trueResult_70, %falseResult_71 = cond_br %194#2, %182 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %falseResult_71 {handshake.name = "sink10"} : <i32>
    %195 = constant %191#1 {handshake.bb = 6 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_72, %falseResult_73 = cond_br %194#10, %195 {handshake.bb = 6 : ui32, handshake.name = "cond_br39"} : <i1>, <i1>
    sink %falseResult_73 {handshake.name = "sink11"} : <i1>
    %196 = extui %trueResult_72 {handshake.bb = 6 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %trueResult_74, %falseResult_75 = cond_br %194#3, %183 {handshake.bb = 6 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %194#4, %184 {handshake.bb = 6 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %194#5, %185 {handshake.bb = 6 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %194#6, %186 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %194#7, %187 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %194#0, %189#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    sink %falseResult_85 {handshake.name = "sink12"} : <i3>
    %trueResult_86, %falseResult_87 = cond_br %194#8, %191#2 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <>
    %trueResult_88, %falseResult_89 = cond_br %194#9, %180 {handshake.bb = 6 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_88 {handshake.name = "sink13"} : <i32>
    %197 = mux %211#1 [%trueResult_68, %trueResult_92] {handshake.bb = 7 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %198:2 = fork [2] %197 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %199 = mux %211#2 [%trueResult_70, %trueResult_94] {handshake.bb = 7 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %200:2 = fork [2] %199 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %201 = mux %211#3 [%196, %trueResult_96] {handshake.bb = 7 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = mux %211#4 [%trueResult_74, %trueResult_98] {handshake.bb = 7 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %203 = mux %211#5 [%trueResult_76, %trueResult_100] {handshake.bb = 7 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %204 = mux %211#6 [%trueResult_78, %trueResult_102] {handshake.bb = 7 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %205 = mux %211#7 [%trueResult_80, %trueResult_104] {handshake.bb = 7 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %206 = mux %211#8 [%trueResult_82, %trueResult_106] {handshake.bb = 7 : ui32, handshake.name = "mux31"} : <i1>, [<i32>, <i32>] to <i32>
    %207:2 = fork [2] %206 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %208 = mux %211#0 [%trueResult_84, %trueResult_108] {handshake.bb = 7 : ui32, handshake.name = "mux32"} : <i1>, [<i3>, <i3>] to <i3>
    %209:2 = fork [2] %208 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i3>
    %210 = extui %209#1 {handshake.bb = 7 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %result_90, %index_91 = control_merge [%trueResult_86, %trueResult_110]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %211:9 = fork [9] %index_91 {handshake.bb = 7 : ui32, handshake.name = "fork43"} : <i1>
    %212 = source {handshake.bb = 7 : ui32, handshake.name = "source15"} : <>
    %213 = constant %212 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = 1 : i32} : <>, <i32>
    %214:2 = fork [2] %213 {handshake.bb = 7 : ui32, handshake.name = "fork44"} : <i32>
    %215 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %216 = constant %215 {handshake.bb = 7 : ui32, handshake.name = "constant31", value = 3 : i32} : <>, <i32>
    %217 = shli %200#1, %216 {handshake.bb = 7 : ui32, handshake.name = "shli10"} : <i32>
    %218 = xori %200#0, %217 {handshake.bb = 7 : ui32, handshake.name = "xori8"} : <i32>
    %219 = addi %218, %207#1 {handshake.bb = 7 : ui32, handshake.name = "addi27"} : <i32>
    %220 = addi %219, %198#1 {handshake.bb = 7 : ui32, handshake.name = "addi28"} : <i32>
    %221 = addi %198#0, %214#1 {handshake.bb = 7 : ui32, handshake.name = "addi29"} : <i32>
    %222 = addi %201, %214#0 {handshake.bb = 7 : ui32, handshake.name = "addi30"} : <i32>
    %223:2 = fork [2] %222 {handshake.bb = 7 : ui32, handshake.name = "fork45"} : <i32>
    %224 = cmpi ne, %223#1, %210 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %225:10 = fork [10] %224 {handshake.bb = 7 : ui32, handshake.name = "fork46"} : <i1>
    %trueResult_92, %falseResult_93 = cond_br %225#9, %221 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_93 {handshake.name = "sink14"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %225#8, %220 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %225#7, %223#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %falseResult_97 {handshake.name = "sink15"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %225#6, %202 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %225#5, %203 {handshake.bb = 7 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %225#4, %204 {handshake.bb = 7 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %225#3, %205 {handshake.bb = 7 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %225#2, %207#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %225#0, %209#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br56"} : <i1>, <i3>
    sink %falseResult_109 {handshake.name = "sink16"} : <i3>
    %trueResult_110, %falseResult_111 = cond_br %225#1, %result_90 {handshake.bb = 7 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %226 = mux %233#0 [%falseResult_19, %falseResult_89, %falseResult_95] {handshake.bb = 8 : ui32, handshake.name = "mux33"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %227 = mux %233#1 [%falseResult_9, %falseResult_75, %falseResult_99] {handshake.bb = 8 : ui32, handshake.name = "mux34"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %228:2 = fork [2] %227 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %229 = mux %233#2 [%falseResult_11, %falseResult_77, %falseResult_101] {handshake.bb = 8 : ui32, handshake.name = "mux35"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %230 = mux %233#3 [%falseResult_13, %falseResult_79, %falseResult_103] {handshake.bb = 8 : ui32, handshake.name = "mux36"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %231 = mux %233#4 [%falseResult_15, %falseResult_81, %falseResult_105] {handshake.bb = 8 : ui32, handshake.name = "mux37"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %232 = mux %233#5 [%falseResult_17, %falseResult_83, %falseResult_107] {handshake.bb = 8 : ui32, handshake.name = "mux38"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_112, %index_113 = control_merge [%falseResult_21, %falseResult_87, %falseResult_111]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>] to <>, <i2>
    %233:6 = fork [6] %index_113 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i2>
    %234 = source {handshake.bb = 8 : ui32, handshake.name = "source17"} : <>
    %235 = constant %234 {handshake.bb = 8 : ui32, handshake.name = "constant32", value = 1 : i32} : <>, <i32>
    %236 = addi %232, %235 {handshake.bb = 8 : ui32, handshake.name = "addi31"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 8 : ui32, handshake.name = "fork49"} : <i32>
    %238 = cmpi ne, %237#1, %228#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i32>
    %239:7 = fork [7] %238 {handshake.bb = 8 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_114, %falseResult_115 = cond_br %239#6, %237#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink17"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %239#5, %226 {handshake.bb = 8 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_118, %falseResult_119 = cond_br %239#4, %228#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %falseResult_119 {handshake.name = "sink18"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %239#3, %229 {handshake.bb = 8 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_121 {handshake.name = "sink19"} : <i32>
    %trueResult_122, %falseResult_123 = cond_br %239#2, %230 {handshake.bb = 8 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_123 {handshake.name = "sink20"} : <i32>
    %trueResult_124, %falseResult_125 = cond_br %239#1, %231 {handshake.bb = 8 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %falseResult_125 {handshake.name = "sink21"} : <i32>
    %trueResult_126, %falseResult_127 = cond_br %239#0, %result_112 {handshake.bb = 8 : ui32, handshake.name = "cond_br64"} : <i1>, <>
    %240 = mux %index_129 [%7, %falseResult_117] {handshake.bb = 9 : ui32, handshake.name = "mux39"} : <i1>, [<i32>, <i32>] to <i32>
    %result_128, %index_129 = control_merge [%falseResult_3, %falseResult_127]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    sink %result_128 {handshake.name = "sink22"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %240, %0#1 : <i32>, <>
  }
}

