module {
  handshake.func @brhash(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %25 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %26 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i2>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %29:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %35 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = addi %36#1, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %38 = shrui %37, %32#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = shli %38, %32#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %40 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %41 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %43 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i2>
    %45 = br %36#0 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <>
    %48 = mux %56#1 [%42, %trueResult_96] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %56#2 [%43, %trueResult_98] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %51 = trunci %50#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %52 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %53 = mux %56#0 [%44, %trueResult_100] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %54 = mux %56#3 [%45, %trueResult_102] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %56#4 [%46, %trueResult_104] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_106]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %56:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = andi %51, %52 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %60 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %61 = cmpi eq, %59, %60 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i1>
    %62:6 = fork [6] %61 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %62#0, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %62#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %62#2, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %62#3, %48 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %62#4, %50#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %62#5, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %63 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i2>
    %64 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %65 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %66 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i32>
    %68 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink5"} : <i1>
    %69 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %72 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 13 : i32} : <>, <i32>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = -306674912 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %77 = shrui %68, %76 {handshake.bb = 4 : ui32, handshake.name = "shrui1"} : <i32>
    %78 = xori %77, %74 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i32>
    %80 = shli %79#1, %70 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i32>
    %81 = addi %79#0, %80 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i32>
    %82 = addi %81, %67#1 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i32>
    %84 = shrui %83#1, %72 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %85 = xori %83#0, %84 {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i32>
    %86 = br %85 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %87 = br %63 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <i2>
    %88 = br %64 {handshake.bb = 4 : ui32, handshake.name = "br20"} : <i32>
    %89 = br %65 {handshake.bb = 4 : ui32, handshake.name = "br21"} : <i32>
    %90 = br %67#0 {handshake.bb = 4 : ui32, handshake.name = "br22"} : <i32>
    %91 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br23"} : <>
    %92 = merge %trueResult_18 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i2>
    %93 = merge %trueResult_20 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %94 = merge %trueResult_22 {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %95 = merge %trueResult_24 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i32>
    %97 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_28]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_33 {handshake.name = "sink6"} : <i1>
    %99 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %100 = constant %99 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 625341585 : i32} : <>, <i32>
    %101 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %102 = constant %101 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 5 : i32} : <>, <i32>
    %103 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %104 = constant %103 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 9 : i32} : <>, <i32>
    %105 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %106 = constant %105 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %107 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %108 = constant %107 {handshake.bb = 5 : ui32, handshake.name = "constant29", value = 2 : i32} : <>, <i32>
    %109 = shli %98#1, %104 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %110 = xori %98#0, %109 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %111 = shrui %110, %108 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %112 = shli %96#1, %106 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %113 = addi %111, %112 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i32>
    %115 = shli %114#1, %102 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %116 = xori %114#0, %115 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %117 = xori %116, %100 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %118 = br %117 {handshake.bb = 5 : ui32, handshake.name = "br24"} : <i32>
    %119 = br %92 {handshake.bb = 5 : ui32, handshake.name = "br25"} : <i2>
    %120 = br %93 {handshake.bb = 5 : ui32, handshake.name = "br26"} : <i32>
    %121 = br %94 {handshake.bb = 5 : ui32, handshake.name = "br27"} : <i32>
    %122 = br %96#0 {handshake.bb = 5 : ui32, handshake.name = "br28"} : <i32>
    %123 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br29"} : <>
    %124 = mux %133#1 [%86, %118] {handshake.bb = 6 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 6 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %127 = constant %135#0 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %128 = mux %133#0 [%87, %119] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %129 = mux %133#2 [%88, %120] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %133#3 [%89, %121] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %133#4 [%90, %122] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_34, %index_35 = control_merge [%91, %123]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %133:5 = fork [5] %index_35 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %134 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <>
    %136 = constant %135#1 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 1 : i32} : <>, <i32>
    %137 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %138 = addi %132#1, %136 {handshake.bb = 6 : ui32, handshake.name = "addi4"} : <i32>
    %139 = andi %126, %127 {handshake.bb = 6 : ui32, handshake.name = "andi2"} : <i1>
    %140 = constant %137 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %141 = cmpi eq, %139, %140 {handshake.bb = 6 : ui32, handshake.name = "cmpi3"} : <i1>
    %142:7 = fork [7] %141 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %142#0, %128 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %trueResult_38, %falseResult_39 = cond_br %142#1, %129 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %142#2, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %142#3, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %142#4, %125#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %142#5, %138 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %142#6, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %143 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i2>
    %144 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %145 = merge %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %146 = merge %falseResult_43 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %147 = merge %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %148 = merge %falseResult_47 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %result_50, %index_51 = control_merge [%falseResult_49]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink7"} : <i1>
    %149 = source {handshake.bb = 7 : ui32, handshake.name = "source18"} : <>
    %150 = constant %149 {handshake.bb = 7 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %151 = source {handshake.bb = 7 : ui32, handshake.name = "source19"} : <>
    %152 = constant %151 {handshake.bb = 7 : ui32, handshake.name = "constant33", value = 13 : i32} : <>, <i32>
    %153 = source {handshake.bb = 7 : ui32, handshake.name = "source20"} : <>
    %154 = constant %153 {handshake.bb = 7 : ui32, handshake.name = "constant34", value = -306674912 : i32} : <>, <i32>
    %155 = source {handshake.bb = 7 : ui32, handshake.name = "source21"} : <>
    %156 = constant %155 {handshake.bb = 7 : ui32, handshake.name = "constant35", value = 1 : i32} : <>, <i32>
    %157 = shrui %147, %156 {handshake.bb = 7 : ui32, handshake.name = "shrui4"} : <i32>
    %158 = xori %157, %154 {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 7 : ui32, handshake.name = "fork26"} : <i32>
    %160 = shli %159#1, %150 {handshake.bb = 7 : ui32, handshake.name = "shli17"} : <i32>
    %161 = addi %159#0, %160 {handshake.bb = 7 : ui32, handshake.name = "addi20"} : <i32>
    %162 = addi %161, %148 {handshake.bb = 7 : ui32, handshake.name = "addi5"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 7 : ui32, handshake.name = "fork27"} : <i32>
    %164 = shrui %163#1, %152 {handshake.bb = 7 : ui32, handshake.name = "shrui5"} : <i32>
    %165 = xori %163#0, %164 {handshake.bb = 7 : ui32, handshake.name = "xori6"} : <i32>
    %166 = br %165 {handshake.bb = 7 : ui32, handshake.name = "br30"} : <i32>
    %167 = br %143 {handshake.bb = 7 : ui32, handshake.name = "br31"} : <i2>
    %168 = br %144 {handshake.bb = 7 : ui32, handshake.name = "br32"} : <i32>
    %169 = br %145 {handshake.bb = 7 : ui32, handshake.name = "br33"} : <i32>
    %170 = br %146 {handshake.bb = 7 : ui32, handshake.name = "br34"} : <i32>
    %171 = br %result_50 {handshake.bb = 7 : ui32, handshake.name = "br35"} : <>
    %172 = merge %trueResult_36 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i2>
    %173 = merge %trueResult_38 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i32>
    %174 = merge %trueResult_40 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i32>
    %175 = merge %trueResult_42 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i32>
    %176 = merge %trueResult_44 {handshake.bb = 8 : ui32, handshake.name = "merge25"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 8 : ui32, handshake.name = "fork28"} : <i32>
    %178 = merge %trueResult_46 {handshake.bb = 8 : ui32, handshake.name = "merge26"} : <i32>
    %result_52, %index_53 = control_merge [%trueResult_48]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_53 {handshake.name = "sink8"} : <i1>
    %179 = source {handshake.bb = 8 : ui32, handshake.name = "source22"} : <>
    %180 = constant %179 {handshake.bb = 8 : ui32, handshake.name = "constant36", value = 625341585 : i32} : <>, <i32>
    %181 = source {handshake.bb = 8 : ui32, handshake.name = "source23"} : <>
    %182 = constant %181 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 5 : i32} : <>, <i32>
    %183 = source {handshake.bb = 8 : ui32, handshake.name = "source24"} : <>
    %184 = constant %183 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 9 : i32} : <>, <i32>
    %185 = source {handshake.bb = 8 : ui32, handshake.name = "source25"} : <>
    %186 = constant %185 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = 1 : i32} : <>, <i32>
    %187 = source {handshake.bb = 8 : ui32, handshake.name = "source26"} : <>
    %188 = constant %187 {handshake.bb = 8 : ui32, handshake.name = "constant40", value = 2 : i32} : <>, <i32>
    %189 = shli %177#1, %184 {handshake.bb = 8 : ui32, handshake.name = "shli4"} : <i32>
    %190 = xori %177#0, %189 {handshake.bb = 8 : ui32, handshake.name = "xori7"} : <i32>
    %191 = shrui %190, %188 {handshake.bb = 8 : ui32, handshake.name = "shrui6"} : <i32>
    %192 = shli %178, %186 {handshake.bb = 8 : ui32, handshake.name = "shli5"} : <i32>
    %193 = addi %191, %192 {handshake.bb = 8 : ui32, handshake.name = "addi6"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 8 : ui32, handshake.name = "fork29"} : <i32>
    %195 = shli %194#1, %182 {handshake.bb = 8 : ui32, handshake.name = "shli6"} : <i32>
    %196 = xori %194#0, %195 {handshake.bb = 8 : ui32, handshake.name = "xori8"} : <i32>
    %197 = xori %196, %180 {handshake.bb = 8 : ui32, handshake.name = "xori9"} : <i32>
    %198 = br %197 {handshake.bb = 8 : ui32, handshake.name = "br36"} : <i32>
    %199 = br %172 {handshake.bb = 8 : ui32, handshake.name = "br37"} : <i2>
    %200 = br %173 {handshake.bb = 8 : ui32, handshake.name = "br38"} : <i32>
    %201 = br %174 {handshake.bb = 8 : ui32, handshake.name = "br39"} : <i32>
    %202 = br %175 {handshake.bb = 8 : ui32, handshake.name = "br40"} : <i32>
    %203 = br %result_52 {handshake.bb = 8 : ui32, handshake.name = "br41"} : <>
    %204 = mux %213#1 [%166, %198] {handshake.bb = 9 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %205:2 = fork [2] %204 {handshake.bb = 9 : ui32, handshake.name = "fork30"} : <i32>
    %206 = trunci %205#0 {handshake.bb = 9 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %207 = constant %214 {handshake.bb = 9 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %208 = mux %213#0 [%167, %199] {handshake.bb = 9 : ui32, handshake.name = "mux11"} : <i1>, [<i2>, <i2>] to <i2>
    %209 = mux %213#2 [%168, %200] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %210 = mux %213#3 [%169, %201] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %211 = mux %213#4 [%170, %202] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %212:2 = fork [2] %211 {handshake.bb = 9 : ui32, handshake.name = "fork31"} : <i32>
    %result_54, %index_55 = control_merge [%171, %203]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %213:5 = fork [5] %index_55 {handshake.bb = 9 : ui32, handshake.name = "fork32"} : <i1>
    %214 = source {handshake.bb = 9 : ui32, handshake.name = "source27"} : <>
    %215 = source {handshake.bb = 9 : ui32, handshake.name = "source28"} : <>
    %216 = constant %215 {handshake.bb = 9 : ui32, handshake.name = "constant42", value = 2 : i32} : <>, <i32>
    %217 = source {handshake.bb = 9 : ui32, handshake.name = "source29"} : <>
    %218 = addi %212#1, %216 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %219 = andi %206, %207 {handshake.bb = 9 : ui32, handshake.name = "andi3"} : <i1>
    %220 = constant %217 {handshake.bb = 9 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %221 = cmpi eq, %219, %220 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i1>
    %222:7 = fork [7] %221 {handshake.bb = 9 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %222#0, %208 {handshake.bb = 9 : ui32, handshake.name = "cond_br31"} : <i1>, <i2>
    %trueResult_58, %falseResult_59 = cond_br %222#1, %209 {handshake.bb = 9 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %222#2, %210 {handshake.bb = 9 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %222#3, %212#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %222#4, %205#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %222#5, %218 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %222#6, %result_54 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %223 = merge %falseResult_57 {handshake.bb = 10 : ui32, handshake.name = "merge27"} : <i2>
    %224 = merge %falseResult_59 {handshake.bb = 10 : ui32, handshake.name = "merge28"} : <i32>
    %225 = merge %falseResult_61 {handshake.bb = 10 : ui32, handshake.name = "merge29"} : <i32>
    %226 = merge %falseResult_63 {handshake.bb = 10 : ui32, handshake.name = "merge30"} : <i32>
    %227 = merge %falseResult_65 {handshake.bb = 10 : ui32, handshake.name = "merge31"} : <i32>
    %228 = merge %falseResult_67 {handshake.bb = 10 : ui32, handshake.name = "merge32"} : <i32>
    %result_70, %index_71 = control_merge [%falseResult_69]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    sink %index_71 {handshake.name = "sink9"} : <i1>
    %229 = source {handshake.bb = 10 : ui32, handshake.name = "source30"} : <>
    %230 = constant %229 {handshake.bb = 10 : ui32, handshake.name = "constant44", value = 4 : i32} : <>, <i32>
    %231 = source {handshake.bb = 10 : ui32, handshake.name = "source31"} : <>
    %232 = constant %231 {handshake.bb = 10 : ui32, handshake.name = "constant45", value = 13 : i32} : <>, <i32>
    %233 = source {handshake.bb = 10 : ui32, handshake.name = "source32"} : <>
    %234 = constant %233 {handshake.bb = 10 : ui32, handshake.name = "constant46", value = -306674912 : i32} : <>, <i32>
    %235 = source {handshake.bb = 10 : ui32, handshake.name = "source33"} : <>
    %236 = constant %235 {handshake.bb = 10 : ui32, handshake.name = "constant47", value = 1 : i32} : <>, <i32>
    %237 = shrui %227, %236 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %238 = xori %237, %234 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %239:2 = fork [2] %238 {handshake.bb = 10 : ui32, handshake.name = "fork34"} : <i32>
    %240 = shli %239#1, %230 {handshake.bb = 10 : ui32, handshake.name = "shli18"} : <i32>
    %241 = addi %239#0, %240 {handshake.bb = 10 : ui32, handshake.name = "addi21"} : <i32>
    %242 = addi %241, %228 {handshake.bb = 10 : ui32, handshake.name = "addi8"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 10 : ui32, handshake.name = "fork35"} : <i32>
    %244 = shrui %243#1, %232 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %245 = xori %243#0, %244 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %246 = br %245 {handshake.bb = 10 : ui32, handshake.name = "br42"} : <i32>
    %247 = br %223 {handshake.bb = 10 : ui32, handshake.name = "br43"} : <i2>
    %248 = br %224 {handshake.bb = 10 : ui32, handshake.name = "br44"} : <i32>
    %249 = br %225 {handshake.bb = 10 : ui32, handshake.name = "br45"} : <i32>
    %250 = br %226 {handshake.bb = 10 : ui32, handshake.name = "br46"} : <i32>
    %251 = br %result_70 {handshake.bb = 10 : ui32, handshake.name = "br47"} : <>
    %252 = merge %trueResult_56 {handshake.bb = 11 : ui32, handshake.name = "merge33"} : <i2>
    %253 = merge %trueResult_58 {handshake.bb = 11 : ui32, handshake.name = "merge34"} : <i32>
    %254 = merge %trueResult_60 {handshake.bb = 11 : ui32, handshake.name = "merge35"} : <i32>
    %255 = merge %trueResult_62 {handshake.bb = 11 : ui32, handshake.name = "merge36"} : <i32>
    %256 = merge %trueResult_64 {handshake.bb = 11 : ui32, handshake.name = "merge37"} : <i32>
    %257:2 = fork [2] %256 {handshake.bb = 11 : ui32, handshake.name = "fork36"} : <i32>
    %258 = merge %trueResult_66 {handshake.bb = 11 : ui32, handshake.name = "merge38"} : <i32>
    %result_72, %index_73 = control_merge [%trueResult_68]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>] to <>, <i1>
    sink %index_73 {handshake.name = "sink10"} : <i1>
    %259 = source {handshake.bb = 11 : ui32, handshake.name = "source34"} : <>
    %260 = constant %259 {handshake.bb = 11 : ui32, handshake.name = "constant48", value = 625341585 : i32} : <>, <i32>
    %261 = source {handshake.bb = 11 : ui32, handshake.name = "source35"} : <>
    %262 = constant %261 {handshake.bb = 11 : ui32, handshake.name = "constant49", value = 5 : i32} : <>, <i32>
    %263 = source {handshake.bb = 11 : ui32, handshake.name = "source36"} : <>
    %264 = constant %263 {handshake.bb = 11 : ui32, handshake.name = "constant50", value = 9 : i32} : <>, <i32>
    %265 = source {handshake.bb = 11 : ui32, handshake.name = "source37"} : <>
    %266 = constant %265 {handshake.bb = 11 : ui32, handshake.name = "constant51", value = 1 : i32} : <>, <i32>
    %267 = source {handshake.bb = 11 : ui32, handshake.name = "source38"} : <>
    %268 = constant %267 {handshake.bb = 11 : ui32, handshake.name = "constant52", value = 2 : i32} : <>, <i32>
    %269 = shli %257#1, %264 {handshake.bb = 11 : ui32, handshake.name = "shli7"} : <i32>
    %270 = xori %257#0, %269 {handshake.bb = 11 : ui32, handshake.name = "xori12"} : <i32>
    %271 = shrui %270, %268 {handshake.bb = 11 : ui32, handshake.name = "shrui9"} : <i32>
    %272 = shli %258, %266 {handshake.bb = 11 : ui32, handshake.name = "shli8"} : <i32>
    %273 = addi %271, %272 {handshake.bb = 11 : ui32, handshake.name = "addi9"} : <i32>
    %274:2 = fork [2] %273 {handshake.bb = 11 : ui32, handshake.name = "fork37"} : <i32>
    %275 = shli %274#1, %262 {handshake.bb = 11 : ui32, handshake.name = "shli9"} : <i32>
    %276 = xori %274#0, %275 {handshake.bb = 11 : ui32, handshake.name = "xori13"} : <i32>
    %277 = xori %276, %260 {handshake.bb = 11 : ui32, handshake.name = "xori14"} : <i32>
    %278 = br %277 {handshake.bb = 11 : ui32, handshake.name = "br48"} : <i32>
    %279 = br %252 {handshake.bb = 11 : ui32, handshake.name = "br49"} : <i2>
    %280 = br %253 {handshake.bb = 11 : ui32, handshake.name = "br50"} : <i32>
    %281 = br %254 {handshake.bb = 11 : ui32, handshake.name = "br51"} : <i32>
    %282 = br %255 {handshake.bb = 11 : ui32, handshake.name = "br52"} : <i32>
    %283 = br %result_72 {handshake.bb = 11 : ui32, handshake.name = "br53"} : <>
    %284 = mux %293#1 [%246, %278] {handshake.bb = 12 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %285:2 = fork [2] %284 {handshake.bb = 12 : ui32, handshake.name = "fork38"} : <i32>
    %286 = trunci %285#0 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %287 = constant %294 {handshake.bb = 12 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %288 = mux %293#0 [%247, %279] {handshake.bb = 12 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %289 = mux %293#2 [%248, %280] {handshake.bb = 12 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %290 = mux %293#3 [%249, %281] {handshake.bb = 12 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %291 = mux %293#4 [%250, %282] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %292:2 = fork [2] %291 {handshake.bb = 12 : ui32, handshake.name = "fork39"} : <i32>
    %result_74, %index_75 = control_merge [%251, %283]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %293:5 = fork [5] %index_75 {handshake.bb = 12 : ui32, handshake.name = "fork40"} : <i1>
    %294 = source {handshake.bb = 12 : ui32, handshake.name = "source39"} : <>
    %295 = source {handshake.bb = 12 : ui32, handshake.name = "source40"} : <>
    %296 = constant %295 {handshake.bb = 12 : ui32, handshake.name = "constant54", value = 3 : i32} : <>, <i32>
    %297 = source {handshake.bb = 12 : ui32, handshake.name = "source41"} : <>
    %298 = addi %292#1, %296 {handshake.bb = 12 : ui32, handshake.name = "addi10"} : <i32>
    %299 = andi %286, %287 {handshake.bb = 12 : ui32, handshake.name = "andi4"} : <i1>
    %300 = constant %297 {handshake.bb = 12 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %301 = cmpi eq, %299, %300 {handshake.bb = 12 : ui32, handshake.name = "cmpi5"} : <i1>
    %302:7 = fork [7] %301 {handshake.bb = 12 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %302#0, %288 {handshake.bb = 12 : ui32, handshake.name = "cond_br38"} : <i1>, <i2>
    %trueResult_78, %falseResult_79 = cond_br %302#1, %289 {handshake.bb = 12 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %302#2, %290 {handshake.bb = 12 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %302#3, %292#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %302#4, %285#1 {handshake.bb = 12 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %302#5, %298 {handshake.bb = 12 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %302#6, %result_74 {handshake.bb = 12 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %303 = merge %falseResult_77 {handshake.bb = 13 : ui32, handshake.name = "merge39"} : <i2>
    %304 = merge %falseResult_79 {handshake.bb = 13 : ui32, handshake.name = "merge40"} : <i32>
    %305 = merge %falseResult_81 {handshake.bb = 13 : ui32, handshake.name = "merge41"} : <i32>
    %306 = merge %falseResult_83 {handshake.bb = 13 : ui32, handshake.name = "merge42"} : <i32>
    %307 = merge %falseResult_85 {handshake.bb = 13 : ui32, handshake.name = "merge43"} : <i32>
    %308 = merge %falseResult_87 {handshake.bb = 13 : ui32, handshake.name = "merge44"} : <i32>
    %result_90, %index_91 = control_merge [%falseResult_89]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>] to <>, <i1>
    sink %index_91 {handshake.name = "sink11"} : <i1>
    %309 = source {handshake.bb = 13 : ui32, handshake.name = "source42"} : <>
    %310 = constant %309 {handshake.bb = 13 : ui32, handshake.name = "constant56", value = 4 : i32} : <>, <i32>
    %311 = source {handshake.bb = 13 : ui32, handshake.name = "source43"} : <>
    %312 = constant %311 {handshake.bb = 13 : ui32, handshake.name = "constant57", value = 13 : i32} : <>, <i32>
    %313 = source {handshake.bb = 13 : ui32, handshake.name = "source44"} : <>
    %314 = constant %313 {handshake.bb = 13 : ui32, handshake.name = "constant58", value = -306674912 : i32} : <>, <i32>
    %315 = source {handshake.bb = 13 : ui32, handshake.name = "source45"} : <>
    %316 = constant %315 {handshake.bb = 13 : ui32, handshake.name = "constant59", value = 1 : i32} : <>, <i32>
    %317 = shrui %307, %316 {handshake.bb = 13 : ui32, handshake.name = "shrui10"} : <i32>
    %318 = xori %317, %314 {handshake.bb = 13 : ui32, handshake.name = "xori15"} : <i32>
    %319:2 = fork [2] %318 {handshake.bb = 13 : ui32, handshake.name = "fork42"} : <i32>
    %320 = shli %319#1, %310 {handshake.bb = 13 : ui32, handshake.name = "shli19"} : <i32>
    %321 = addi %319#0, %320 {handshake.bb = 13 : ui32, handshake.name = "addi22"} : <i32>
    %322 = addi %321, %308 {handshake.bb = 13 : ui32, handshake.name = "addi11"} : <i32>
    %323:2 = fork [2] %322 {handshake.bb = 13 : ui32, handshake.name = "fork43"} : <i32>
    %324 = shrui %323#1, %312 {handshake.bb = 13 : ui32, handshake.name = "shrui11"} : <i32>
    %325 = xori %323#0, %324 {handshake.bb = 13 : ui32, handshake.name = "xori16"} : <i32>
    %326 = br %325 {handshake.bb = 13 : ui32, handshake.name = "br54"} : <i32>
    %327 = br %303 {handshake.bb = 13 : ui32, handshake.name = "br55"} : <i2>
    %328 = br %304 {handshake.bb = 13 : ui32, handshake.name = "br56"} : <i32>
    %329 = br %305 {handshake.bb = 13 : ui32, handshake.name = "br57"} : <i32>
    %330 = br %306 {handshake.bb = 13 : ui32, handshake.name = "br58"} : <i32>
    %331 = br %result_90 {handshake.bb = 13 : ui32, handshake.name = "br59"} : <>
    %332 = merge %trueResult_76 {handshake.bb = 14 : ui32, handshake.name = "merge45"} : <i2>
    %333 = merge %trueResult_78 {handshake.bb = 14 : ui32, handshake.name = "merge46"} : <i32>
    %334 = merge %trueResult_80 {handshake.bb = 14 : ui32, handshake.name = "merge47"} : <i32>
    %335 = merge %trueResult_82 {handshake.bb = 14 : ui32, handshake.name = "merge48"} : <i32>
    %336 = merge %trueResult_84 {handshake.bb = 14 : ui32, handshake.name = "merge49"} : <i32>
    %337:2 = fork [2] %336 {handshake.bb = 14 : ui32, handshake.name = "fork44"} : <i32>
    %338 = merge %trueResult_86 {handshake.bb = 14 : ui32, handshake.name = "merge50"} : <i32>
    %result_92, %index_93 = control_merge [%trueResult_88]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>] to <>, <i1>
    sink %index_93 {handshake.name = "sink12"} : <i1>
    %339 = source {handshake.bb = 14 : ui32, handshake.name = "source46"} : <>
    %340 = constant %339 {handshake.bb = 14 : ui32, handshake.name = "constant60", value = 625341585 : i32} : <>, <i32>
    %341 = source {handshake.bb = 14 : ui32, handshake.name = "source47"} : <>
    %342 = constant %341 {handshake.bb = 14 : ui32, handshake.name = "constant61", value = 5 : i32} : <>, <i32>
    %343 = source {handshake.bb = 14 : ui32, handshake.name = "source48"} : <>
    %344 = constant %343 {handshake.bb = 14 : ui32, handshake.name = "constant62", value = 9 : i32} : <>, <i32>
    %345 = source {handshake.bb = 14 : ui32, handshake.name = "source49"} : <>
    %346 = constant %345 {handshake.bb = 14 : ui32, handshake.name = "constant63", value = 1 : i32} : <>, <i32>
    %347 = source {handshake.bb = 14 : ui32, handshake.name = "source50"} : <>
    %348 = constant %347 {handshake.bb = 14 : ui32, handshake.name = "constant64", value = 2 : i32} : <>, <i32>
    %349 = shli %337#1, %344 {handshake.bb = 14 : ui32, handshake.name = "shli10"} : <i32>
    %350 = xori %337#0, %349 {handshake.bb = 14 : ui32, handshake.name = "xori17"} : <i32>
    %351 = shrui %350, %348 {handshake.bb = 14 : ui32, handshake.name = "shrui12"} : <i32>
    %352 = shli %338, %346 {handshake.bb = 14 : ui32, handshake.name = "shli11"} : <i32>
    %353 = addi %351, %352 {handshake.bb = 14 : ui32, handshake.name = "addi12"} : <i32>
    %354:2 = fork [2] %353 {handshake.bb = 14 : ui32, handshake.name = "fork45"} : <i32>
    %355 = shli %354#1, %342 {handshake.bb = 14 : ui32, handshake.name = "shli12"} : <i32>
    %356 = xori %354#0, %355 {handshake.bb = 14 : ui32, handshake.name = "xori18"} : <i32>
    %357 = xori %356, %340 {handshake.bb = 14 : ui32, handshake.name = "xori19"} : <i32>
    %358 = br %357 {handshake.bb = 14 : ui32, handshake.name = "br60"} : <i32>
    %359 = br %332 {handshake.bb = 14 : ui32, handshake.name = "br61"} : <i2>
    %360 = br %333 {handshake.bb = 14 : ui32, handshake.name = "br62"} : <i32>
    %361 = br %334 {handshake.bb = 14 : ui32, handshake.name = "br63"} : <i32>
    %362 = br %335 {handshake.bb = 14 : ui32, handshake.name = "br64"} : <i32>
    %363 = br %result_92 {handshake.bb = 14 : ui32, handshake.name = "br65"} : <>
    %364 = mux %370#1 [%326, %358] {handshake.bb = 15 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %365 = mux %370#0 [%327, %359] {handshake.bb = 15 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %366 = mux %370#2 [%328, %360] {handshake.bb = 15 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %367:2 = fork [2] %366 {handshake.bb = 15 : ui32, handshake.name = "fork46"} : <i32>
    %368 = mux %370#3 [%329, %361] {handshake.bb = 15 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %369 = mux %370#4 [%330, %362] {handshake.bb = 15 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%331, %363]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>, <>] to <>, <i1>
    %370:5 = fork [5] %index_95 {handshake.bb = 15 : ui32, handshake.name = "fork47"} : <i1>
    %371 = source {handshake.bb = 15 : ui32, handshake.name = "source51"} : <>
    %372 = constant %371 {handshake.bb = 15 : ui32, handshake.name = "constant65", value = 4 : i32} : <>, <i32>
    %373 = addi %369, %372 {handshake.bb = 15 : ui32, handshake.name = "addi13"} : <i32>
    %374:2 = fork [2] %373 {handshake.bb = 15 : ui32, handshake.name = "fork48"} : <i32>
    %375 = cmpi ne, %374#1, %367#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi6"} : <i32>
    %376:6 = fork [6] %375 {handshake.bb = 15 : ui32, handshake.name = "fork49"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %376#5, %374#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %falseResult_97 {handshake.name = "sink13"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %376#4, %364 {handshake.bb = 15 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %376#0, %365 {handshake.bb = 15 : ui32, handshake.name = "cond_br47"} : <i1>, <i2>
    %trueResult_102, %falseResult_103 = cond_br %376#3, %367#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_103 {handshake.name = "sink14"} : <i32>
    %trueResult_104, %falseResult_105 = cond_br %376#2, %368 {handshake.bb = 15 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %376#1, %result_94 {handshake.bb = 15 : ui32, handshake.name = "cond_br50"} : <i1>, <>
    %377 = merge %falseResult_99 {handshake.bb = 16 : ui32, handshake.name = "merge51"} : <i32>
    %378 = merge %falseResult_101 {handshake.bb = 16 : ui32, handshake.name = "merge52"} : <i2>
    %379 = merge %falseResult_105 {handshake.bb = 16 : ui32, handshake.name = "merge53"} : <i32>
    %result_108, %index_109 = control_merge [%falseResult_107]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>] to <>, <i1>
    sink %index_109 {handshake.name = "sink15"} : <i1>
    %380 = source {handshake.bb = 16 : ui32, handshake.name = "source52"} : <>
    %381 = constant %380 {handshake.bb = 16 : ui32, handshake.name = "constant66", value = 4 : i32} : <>, <i32>
    %382 = addi %379, %381 {handshake.bb = 16 : ui32, handshake.name = "addi14"} : <i32>
    %383 = br %377 {handshake.bb = 16 : ui32, handshake.name = "br66"} : <i32>
    %384:2 = fork [2] %383 {handshake.bb = 16 : ui32, handshake.name = "fork50"} : <i32>
    %385 = br %382 {handshake.bb = 16 : ui32, handshake.name = "br67"} : <i32>
    %386 = br %378 {handshake.bb = 16 : ui32, handshake.name = "br68"} : <i2>
    %387 = br %result_108 {handshake.bb = 16 : ui32, handshake.name = "br69"} : <>
    %388 = mux %393#1 [%23#0, %384#1] {handshake.bb = 17 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %389 = mux %393#2 [%23#1, %385] {handshake.bb = 17 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %390 = mux %393#3 [%trueResult_6, %384#0] {handshake.bb = 17 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %391 = mux %393#0 [%trueResult_8, %386] {handshake.bb = 17 : ui32, handshake.name = "mux28"} : <i1>, [<i2>, <i2>] to <i2>
    %392:2 = fork [2] %391 {handshake.bb = 17 : ui32, handshake.name = "fork51"} : <i2>
    %result_110, %index_111 = control_merge [%trueResult_10, %387]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>] to <>, <i1>
    %393:4 = fork [4] %index_111 {handshake.bb = 17 : ui32, handshake.name = "fork52"} : <i1>
    %394:3 = fork [3] %result_110 {handshake.bb = 17 : ui32, handshake.name = "fork53"} : <>
    %395 = constant %394#0 {handshake.bb = 17 : ui32, handshake.name = "constant12", value = 0 : i2} : <>, <i2>
    %396 = cmpi ne, %392#1, %395 {handshake.bb = 17 : ui32, handshake.name = "cmpi7"} : <i2>
    %397:6 = fork [6] %396 {handshake.bb = 17 : ui32, handshake.name = "fork54"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %397#1, %389 {handshake.bb = 17 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %falseResult_113 {handshake.name = "sink16"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %397#2, %390 {handshake.bb = 17 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink17"} : <i32>
    %398 = constant %394#1 {handshake.bb = 17 : ui32, handshake.name = "constant80", value = false} : <>, <i1>
    %trueResult_116, %falseResult_117 = cond_br %397#5, %398 {handshake.bb = 17 : ui32, handshake.name = "cond_br53"} : <i1>, <i1>
    sink %falseResult_117 {handshake.name = "sink18"} : <i1>
    %399 = extui %trueResult_116 {handshake.bb = 17 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_118, %falseResult_119 = cond_br %397#0, %392#0 {handshake.bb = 17 : ui32, handshake.name = "cond_br54"} : <i1>, <i2>
    sink %falseResult_119 {handshake.name = "sink19"} : <i2>
    %trueResult_120, %falseResult_121 = cond_br %397#3, %394#2 {handshake.bb = 17 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %trueResult_122, %falseResult_123 = cond_br %397#4, %388 {handshake.bb = 17 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    sink %trueResult_122 {handshake.name = "sink20"} : <i32>
    %400 = mux %407#1 [%trueResult_112, %trueResult_142] {handshake.bb = 18 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %401 = mux %407#2 [%trueResult_114, %trueResult_144] {handshake.bb = 18 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %402:2 = fork [2] %401 {handshake.bb = 18 : ui32, handshake.name = "fork55"} : <i32>
    %403 = trunci %402#0 {handshake.bb = 18 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %404 = constant %408 {handshake.bb = 18 : ui32, handshake.name = "constant81", value = true} : <>, <i1>
    %405 = mux %407#3 [%399, %trueResult_146] {handshake.bb = 18 : ui32, handshake.name = "mux31"} : <i1>, [<i32>, <i32>] to <i32>
    %406 = mux %407#0 [%trueResult_118, %trueResult_148] {handshake.bb = 18 : ui32, handshake.name = "mux32"} : <i1>, [<i2>, <i2>] to <i2>
    %result_124, %index_125 = control_merge [%trueResult_120, %trueResult_150]  {handshake.bb = 18 : ui32, handshake.name = "control_merge17"} : [<>, <>] to <>, <i1>
    %407:4 = fork [4] %index_125 {handshake.bb = 18 : ui32, handshake.name = "fork56"} : <i1>
    %408 = source {handshake.bb = 18 : ui32, handshake.name = "source53"} : <>
    %409 = source {handshake.bb = 18 : ui32, handshake.name = "source54"} : <>
    %410 = andi %403, %404 {handshake.bb = 18 : ui32, handshake.name = "andi5"} : <i1>
    %411 = constant %409 {handshake.bb = 18 : ui32, handshake.name = "constant82", value = false} : <>, <i1>
    %412 = cmpi eq, %410, %411 {handshake.bb = 18 : ui32, handshake.name = "cmpi8"} : <i1>
    %413:5 = fork [5] %412 {handshake.bb = 18 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_126, %falseResult_127 = cond_br %413#0, %406 {handshake.bb = 18 : ui32, handshake.name = "cond_br57"} : <i1>, <i2>
    %trueResult_128, %falseResult_129 = cond_br %413#1, %400 {handshake.bb = 18 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_130, %falseResult_131 = cond_br %413#2, %402#1 {handshake.bb = 18 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %413#3, %405 {handshake.bb = 18 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_134, %falseResult_135 = cond_br %413#4, %result_124 {handshake.bb = 18 : ui32, handshake.name = "cond_br61"} : <i1>, <>
    %414 = merge %falseResult_127 {handshake.bb = 19 : ui32, handshake.name = "merge54"} : <i2>
    %415 = merge %falseResult_129 {handshake.bb = 19 : ui32, handshake.name = "merge55"} : <i32>
    %416:2 = fork [2] %415 {handshake.bb = 19 : ui32, handshake.name = "fork58"} : <i32>
    %417 = merge %falseResult_131 {handshake.bb = 19 : ui32, handshake.name = "merge56"} : <i32>
    %418 = merge %falseResult_133 {handshake.bb = 19 : ui32, handshake.name = "merge57"} : <i32>
    %result_136, %index_137 = control_merge [%falseResult_135]  {handshake.bb = 19 : ui32, handshake.name = "control_merge18"} : [<>] to <>, <i1>
    sink %index_137 {handshake.name = "sink21"} : <i1>
    %419 = source {handshake.bb = 19 : ui32, handshake.name = "source55"} : <>
    %420 = constant %419 {handshake.bb = 19 : ui32, handshake.name = "constant70", value = 4 : i32} : <>, <i32>
    %421 = source {handshake.bb = 19 : ui32, handshake.name = "source56"} : <>
    %422 = constant %421 {handshake.bb = 19 : ui32, handshake.name = "constant71", value = 13 : i32} : <>, <i32>
    %423 = source {handshake.bb = 19 : ui32, handshake.name = "source57"} : <>
    %424 = constant %423 {handshake.bb = 19 : ui32, handshake.name = "constant72", value = -306674912 : i32} : <>, <i32>
    %425 = source {handshake.bb = 19 : ui32, handshake.name = "source58"} : <>
    %426 = constant %425 {handshake.bb = 19 : ui32, handshake.name = "constant73", value = 1 : i32} : <>, <i32>
    %427 = shrui %417, %426 {handshake.bb = 19 : ui32, handshake.name = "shrui13"} : <i32>
    %428 = xori %427, %424 {handshake.bb = 19 : ui32, handshake.name = "xori20"} : <i32>
    %429:2 = fork [2] %428 {handshake.bb = 19 : ui32, handshake.name = "fork59"} : <i32>
    %430 = shli %429#1, %420 {handshake.bb = 19 : ui32, handshake.name = "shli20"} : <i32>
    %431 = addi %429#0, %430 {handshake.bb = 19 : ui32, handshake.name = "addi23"} : <i32>
    %432 = addi %431, %416#1 {handshake.bb = 19 : ui32, handshake.name = "addi15"} : <i32>
    %433:2 = fork [2] %432 {handshake.bb = 19 : ui32, handshake.name = "fork60"} : <i32>
    %434 = shrui %433#1, %422 {handshake.bb = 19 : ui32, handshake.name = "shrui14"} : <i32>
    %435 = xori %433#0, %434 {handshake.bb = 19 : ui32, handshake.name = "xori21"} : <i32>
    %436 = br %435 {handshake.bb = 19 : ui32, handshake.name = "br70"} : <i32>
    %437 = br %414 {handshake.bb = 19 : ui32, handshake.name = "br71"} : <i2>
    %438 = br %416#0 {handshake.bb = 19 : ui32, handshake.name = "br72"} : <i32>
    %439 = br %418 {handshake.bb = 19 : ui32, handshake.name = "br73"} : <i32>
    %440 = br %result_136 {handshake.bb = 19 : ui32, handshake.name = "br74"} : <>
    %441 = merge %trueResult_126 {handshake.bb = 20 : ui32, handshake.name = "merge58"} : <i2>
    %442 = merge %trueResult_128 {handshake.bb = 20 : ui32, handshake.name = "merge59"} : <i32>
    %443:2 = fork [2] %442 {handshake.bb = 20 : ui32, handshake.name = "fork61"} : <i32>
    %444 = merge %trueResult_130 {handshake.bb = 20 : ui32, handshake.name = "merge60"} : <i32>
    %445:2 = fork [2] %444 {handshake.bb = 20 : ui32, handshake.name = "fork62"} : <i32>
    %446 = merge %trueResult_132 {handshake.bb = 20 : ui32, handshake.name = "merge61"} : <i32>
    %result_138, %index_139 = control_merge [%trueResult_134]  {handshake.bb = 20 : ui32, handshake.name = "control_merge19"} : [<>] to <>, <i1>
    sink %index_139 {handshake.name = "sink22"} : <i1>
    %447 = source {handshake.bb = 20 : ui32, handshake.name = "source59"} : <>
    %448 = constant %447 {handshake.bb = 20 : ui32, handshake.name = "constant74", value = 625341585 : i32} : <>, <i32>
    %449 = source {handshake.bb = 20 : ui32, handshake.name = "source60"} : <>
    %450 = constant %449 {handshake.bb = 20 : ui32, handshake.name = "constant75", value = 5 : i32} : <>, <i32>
    %451 = source {handshake.bb = 20 : ui32, handshake.name = "source61"} : <>
    %452 = constant %451 {handshake.bb = 20 : ui32, handshake.name = "constant76", value = 9 : i32} : <>, <i32>
    %453 = source {handshake.bb = 20 : ui32, handshake.name = "source62"} : <>
    %454 = constant %453 {handshake.bb = 20 : ui32, handshake.name = "constant77", value = 1 : i32} : <>, <i32>
    %455 = source {handshake.bb = 20 : ui32, handshake.name = "source63"} : <>
    %456 = constant %455 {handshake.bb = 20 : ui32, handshake.name = "constant78", value = 2 : i32} : <>, <i32>
    %457 = shli %445#1, %452 {handshake.bb = 20 : ui32, handshake.name = "shli13"} : <i32>
    %458 = xori %445#0, %457 {handshake.bb = 20 : ui32, handshake.name = "xori22"} : <i32>
    %459 = shrui %458, %456 {handshake.bb = 20 : ui32, handshake.name = "shrui15"} : <i32>
    %460 = shli %443#1, %454 {handshake.bb = 20 : ui32, handshake.name = "shli14"} : <i32>
    %461 = addi %459, %460 {handshake.bb = 20 : ui32, handshake.name = "addi16"} : <i32>
    %462:2 = fork [2] %461 {handshake.bb = 20 : ui32, handshake.name = "fork63"} : <i32>
    %463 = shli %462#1, %450 {handshake.bb = 20 : ui32, handshake.name = "shli15"} : <i32>
    %464 = xori %462#0, %463 {handshake.bb = 20 : ui32, handshake.name = "xori23"} : <i32>
    %465 = xori %464, %448 {handshake.bb = 20 : ui32, handshake.name = "xori24"} : <i32>
    %466 = br %465 {handshake.bb = 20 : ui32, handshake.name = "br75"} : <i32>
    %467 = br %441 {handshake.bb = 20 : ui32, handshake.name = "br76"} : <i2>
    %468 = br %443#0 {handshake.bb = 20 : ui32, handshake.name = "br77"} : <i32>
    %469 = br %446 {handshake.bb = 20 : ui32, handshake.name = "br78"} : <i32>
    %470 = br %result_138 {handshake.bb = 20 : ui32, handshake.name = "br79"} : <>
    %471 = mux %477#1 [%436, %466] {handshake.bb = 21 : ui32, handshake.name = "mux33"} : <i1>, [<i32>, <i32>] to <i32>
    %472 = mux %477#0 [%437, %467] {handshake.bb = 21 : ui32, handshake.name = "mux34"} : <i1>, [<i2>, <i2>] to <i2>
    %473:2 = fork [2] %472 {handshake.bb = 21 : ui32, handshake.name = "fork64"} : <i2>
    %474 = extui %473#1 {handshake.bb = 21 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %475 = mux %477#2 [%438, %468] {handshake.bb = 21 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %476 = mux %477#3 [%439, %469] {handshake.bb = 21 : ui32, handshake.name = "mux36"} : <i1>, [<i32>, <i32>] to <i32>
    %result_140, %index_141 = control_merge [%440, %470]  {handshake.bb = 21 : ui32, handshake.name = "control_merge20"} : [<>, <>] to <>, <i1>
    %477:4 = fork [4] %index_141 {handshake.bb = 21 : ui32, handshake.name = "fork65"} : <i1>
    %478 = source {handshake.bb = 21 : ui32, handshake.name = "source64"} : <>
    %479 = constant %478 {handshake.bb = 21 : ui32, handshake.name = "constant79", value = 1 : i32} : <>, <i32>
    %480:2 = fork [2] %479 {handshake.bb = 21 : ui32, handshake.name = "fork66"} : <i32>
    %481 = addi %475, %480#1 {handshake.bb = 21 : ui32, handshake.name = "addi17"} : <i32>
    %482 = addi %476, %480#0 {handshake.bb = 21 : ui32, handshake.name = "addi18"} : <i32>
    %483:2 = fork [2] %482 {handshake.bb = 21 : ui32, handshake.name = "fork67"} : <i32>
    %484 = cmpi ne, %483#1, %474 {handshake.bb = 21 : ui32, handshake.name = "cmpi9"} : <i32>
    %485:5 = fork [5] %484 {handshake.bb = 21 : ui32, handshake.name = "fork68"} : <i1>
    %trueResult_142, %falseResult_143 = cond_br %485#4, %481 {handshake.bb = 21 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_143 {handshake.name = "sink23"} : <i32>
    %trueResult_144, %falseResult_145 = cond_br %485#3, %471 {handshake.bb = 21 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    %trueResult_146, %falseResult_147 = cond_br %485#2, %483#0 {handshake.bb = 21 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %falseResult_147 {handshake.name = "sink24"} : <i32>
    %trueResult_148, %falseResult_149 = cond_br %485#0, %473#0 {handshake.bb = 21 : ui32, handshake.name = "cond_br65"} : <i1>, <i2>
    sink %falseResult_149 {handshake.name = "sink25"} : <i2>
    %trueResult_150, %falseResult_151 = cond_br %485#1, %result_140 {handshake.bb = 21 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %486 = mux %index_153 [%falseResult, %falseResult_123, %falseResult_145] {handshake.bb = 22 : ui32, handshake.name = "mux37"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_152, %index_153 = control_merge [%falseResult_3, %falseResult_121, %falseResult_151]  {handshake.bb = 22 : ui32, handshake.name = "control_merge21"} : [<>, <>, <>] to <>, <i2>
    sink %result_152 {handshake.name = "sink26"} : <>
    end {handshake.bb = 22 : ui32, handshake.name = "end0"} %486, %0#0 : <i32>, <>
  }
}

