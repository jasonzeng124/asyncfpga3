module {
  handshake.func @brhash(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <>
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
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %25 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %26 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i1>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %29:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -2 : i32} : <>, <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %38 = addi %37#1, %32#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = shrui %38, %35#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = shli %39, %35#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %41 = addi %37#0, %32#0 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %42 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %43 = br %42 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %45 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %46 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i1>
    %47 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %48 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i32>
    %49 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <>
    %50 = mux %58#1 [%44, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = mux %58#2 [%45, %trueResult_58] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %53 = trunci %52#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %54 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %55 = mux %58#0 [%46, %trueResult_60] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %56 = mux %58#3 [%47, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = mux %58#4 [%48, %trueResult_64] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%49, %trueResult_66]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %61 = andi %53, %54 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %62 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %63 = cmpi eq, %61, %62 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i1>
    %64:6 = fork [6] %63 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %64#0, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    %trueResult_20, %falseResult_21 = cond_br %64#1, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %64#2, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %64#3, %50 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %64#4, %52#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %64#5, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %65 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i1>
    %66 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %67 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %68 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i32>
    %70 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink5"} : <i1>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %72 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = -306674912 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %79 = shrui %70, %76 {handshake.bb = 4 : ui32, handshake.name = "shrui1"} : <i32>
    %80 = xori %79, %74 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i32>
    %82 = shli %81#1, %78 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i32>
    %83 = addi %81#0, %82 {handshake.bb = 4 : ui32, handshake.name = "addi12"} : <i32>
    %84 = addi %83, %69#1 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i32>
    %86 = shrui %85#1, %72 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %87 = xori %85#0, %86 {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i32>
    %88 = br %87 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %89 = br %65 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i1>
    %90 = br %66 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %91 = br %67 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %92 = br %69#0 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %93 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <>
    %94 = merge %trueResult_18 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i1>
    %95 = merge %trueResult_20 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %96 = merge %trueResult_22 {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %97 = merge %trueResult_24 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i32>
    %99 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_28]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_33 {handshake.name = "sink6"} : <i1>
    %101 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %102 = constant %101 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 625341585 : i32} : <>, <i32>
    %103 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %104 = constant %103 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 5 : i32} : <>, <i32>
    %105 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %106 = constant %105 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %107 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %108 = constant %107 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 9 : i32} : <>, <i32>
    %109 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %110 = constant %109 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %111 = shli %100#1, %108 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %112 = xori %100#0, %111 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %113 = shrui %112, %106 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %114 = shli %98#1, %110 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %115 = addi %113, %114 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %117 = shli %116#1, %104 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %118 = xori %116#0, %117 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %119 = xori %118, %102 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %120 = br %119 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %121 = br %94 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i1>
    %122 = br %95 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <i32>
    %123 = br %96 {handshake.bb = 5 : ui32, handshake.name = "br23"} : <i32>
    %124 = br %98#0 {handshake.bb = 5 : ui32, handshake.name = "br24"} : <i32>
    %125 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br25"} : <>
    %126 = mux %135#1 [%88, %120] {handshake.bb = 6 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %128 = trunci %127#0 {handshake.bb = 6 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %129 = constant %137#0 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %130 = mux %135#0 [%89, %121] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i1>, <i1>] to <i1>
    %131 = mux %135#2 [%90, %122] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %135#3 [%91, %123] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %135#4 [%92, %124] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i32>
    %result_34, %index_35 = control_merge [%93, %125]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %135:5 = fork [5] %index_35 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i1>
    %136 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %137:2 = fork [2] %136 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <>
    %138 = constant %137#1 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %140 = addi %134#1, %138 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %141 = andi %128, %129 {handshake.bb = 6 : ui32, handshake.name = "andi2"} : <i1>
    %142 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %143 = cmpi eq, %141, %142 {handshake.bb = 6 : ui32, handshake.name = "cmpi3"} : <i1>
    %144:7 = fork [7] %143 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %144#0, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %144#1, %131 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %144#2, %132 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %144#3, %134#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %144#4, %127#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %144#5, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %144#6, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %145 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i1>
    %146 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %147 = merge %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %148 = merge %falseResult_43 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %149 = merge %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %150 = merge %falseResult_47 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %result_50, %index_51 = control_merge [%falseResult_49]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink7"} : <i1>
    %151 = source {handshake.bb = 7 : ui32, handshake.name = "source18"} : <>
    %152 = constant %151 {handshake.bb = 7 : ui32, handshake.name = "constant31", value = 13 : i32} : <>, <i32>
    %153 = source {handshake.bb = 7 : ui32, handshake.name = "source19"} : <>
    %154 = constant %153 {handshake.bb = 7 : ui32, handshake.name = "constant32", value = -306674912 : i32} : <>, <i32>
    %155 = source {handshake.bb = 7 : ui32, handshake.name = "source20"} : <>
    %156 = constant %155 {handshake.bb = 7 : ui32, handshake.name = "constant33", value = 1 : i32} : <>, <i32>
    %157 = source {handshake.bb = 7 : ui32, handshake.name = "source21"} : <>
    %158 = constant %157 {handshake.bb = 7 : ui32, handshake.name = "constant34", value = 4 : i32} : <>, <i32>
    %159 = shrui %149, %156 {handshake.bb = 7 : ui32, handshake.name = "shrui4"} : <i32>
    %160 = xori %159, %154 {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 7 : ui32, handshake.name = "fork27"} : <i32>
    %162 = shli %161#1, %158 {handshake.bb = 7 : ui32, handshake.name = "shli11"} : <i32>
    %163 = addi %161#0, %162 {handshake.bb = 7 : ui32, handshake.name = "addi13"} : <i32>
    %164 = addi %163, %150 {handshake.bb = 7 : ui32, handshake.name = "addi6"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 7 : ui32, handshake.name = "fork28"} : <i32>
    %166 = shrui %165#1, %152 {handshake.bb = 7 : ui32, handshake.name = "shrui5"} : <i32>
    %167 = xori %165#0, %166 {handshake.bb = 7 : ui32, handshake.name = "xori6"} : <i32>
    %168 = br %167 {handshake.bb = 7 : ui32, handshake.name = "br26"} : <i32>
    %169 = br %145 {handshake.bb = 7 : ui32, handshake.name = "br27"} : <i1>
    %170 = br %146 {handshake.bb = 7 : ui32, handshake.name = "br28"} : <i32>
    %171 = br %147 {handshake.bb = 7 : ui32, handshake.name = "br29"} : <i32>
    %172 = br %148 {handshake.bb = 7 : ui32, handshake.name = "br30"} : <i32>
    %173 = br %result_50 {handshake.bb = 7 : ui32, handshake.name = "br31"} : <>
    %174 = merge %trueResult_36 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i1>
    %175 = merge %trueResult_38 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i32>
    %176 = merge %trueResult_40 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i32>
    %177 = merge %trueResult_42 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i32>
    %178 = merge %trueResult_44 {handshake.bb = 8 : ui32, handshake.name = "merge25"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 8 : ui32, handshake.name = "fork29"} : <i32>
    %180 = merge %trueResult_46 {handshake.bb = 8 : ui32, handshake.name = "merge26"} : <i32>
    %result_52, %index_53 = control_merge [%trueResult_48]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_53 {handshake.name = "sink8"} : <i1>
    %181 = source {handshake.bb = 8 : ui32, handshake.name = "source22"} : <>
    %182 = constant %181 {handshake.bb = 8 : ui32, handshake.name = "constant35", value = 625341585 : i32} : <>, <i32>
    %183 = source {handshake.bb = 8 : ui32, handshake.name = "source23"} : <>
    %184 = constant %183 {handshake.bb = 8 : ui32, handshake.name = "constant36", value = 5 : i32} : <>, <i32>
    %185 = source {handshake.bb = 8 : ui32, handshake.name = "source24"} : <>
    %186 = constant %185 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 2 : i32} : <>, <i32>
    %187 = source {handshake.bb = 8 : ui32, handshake.name = "source25"} : <>
    %188 = constant %187 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 9 : i32} : <>, <i32>
    %189 = source {handshake.bb = 8 : ui32, handshake.name = "source26"} : <>
    %190 = constant %189 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = 1 : i32} : <>, <i32>
    %191 = shli %179#1, %188 {handshake.bb = 8 : ui32, handshake.name = "shli4"} : <i32>
    %192 = xori %179#0, %191 {handshake.bb = 8 : ui32, handshake.name = "xori7"} : <i32>
    %193 = shrui %192, %186 {handshake.bb = 8 : ui32, handshake.name = "shrui6"} : <i32>
    %194 = shli %180, %190 {handshake.bb = 8 : ui32, handshake.name = "shli5"} : <i32>
    %195 = addi %193, %194 {handshake.bb = 8 : ui32, handshake.name = "addi7"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 8 : ui32, handshake.name = "fork30"} : <i32>
    %197 = shli %196#1, %184 {handshake.bb = 8 : ui32, handshake.name = "shli6"} : <i32>
    %198 = xori %196#0, %197 {handshake.bb = 8 : ui32, handshake.name = "xori8"} : <i32>
    %199 = xori %198, %182 {handshake.bb = 8 : ui32, handshake.name = "xori9"} : <i32>
    %200 = br %199 {handshake.bb = 8 : ui32, handshake.name = "br32"} : <i32>
    %201 = br %174 {handshake.bb = 8 : ui32, handshake.name = "br33"} : <i1>
    %202 = br %175 {handshake.bb = 8 : ui32, handshake.name = "br34"} : <i32>
    %203 = br %176 {handshake.bb = 8 : ui32, handshake.name = "br35"} : <i32>
    %204 = br %177 {handshake.bb = 8 : ui32, handshake.name = "br36"} : <i32>
    %205 = br %result_52 {handshake.bb = 8 : ui32, handshake.name = "br37"} : <>
    %206 = mux %213#1 [%168, %200] {handshake.bb = 9 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %207 = mux %213#0 [%169, %201] {handshake.bb = 9 : ui32, handshake.name = "mux11"} : <i1>, [<i1>, <i1>] to <i1>
    %208 = mux %213#2 [%170, %202] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %209 = mux %213#3 [%171, %203] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %210:2 = fork [2] %209 {handshake.bb = 9 : ui32, handshake.name = "fork31"} : <i32>
    %211 = mux %213#4 [%172, %204] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %212:2 = fork [2] %211 {handshake.bb = 9 : ui32, handshake.name = "fork32"} : <i32>
    %result_54, %index_55 = control_merge [%173, %205]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %213:5 = fork [5] %index_55 {handshake.bb = 9 : ui32, handshake.name = "fork33"} : <i1>
    %214 = source {handshake.bb = 9 : ui32, handshake.name = "source27"} : <>
    %215 = constant %214 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = 2 : i32} : <>, <i32>
    %216 = addi %212#1, %215 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i32>
    %217 = cmpi ne, %212#0, %210#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i32>
    %218:6 = fork [6] %217 {handshake.bb = 9 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %218#5, %216 {handshake.bb = 9 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink9"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %218#4, %206 {handshake.bb = 9 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %218#0, %207 {handshake.bb = 9 : ui32, handshake.name = "cond_br30"} : <i1>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %218#3, %208 {handshake.bb = 9 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %218#2, %210#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_65 {handshake.name = "sink10"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %218#1, %result_54 {handshake.bb = 9 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %219 = merge %falseResult_59 {handshake.bb = 10 : ui32, handshake.name = "merge27"} : <i32>
    %220 = merge %falseResult_61 {handshake.bb = 10 : ui32, handshake.name = "merge28"} : <i1>
    %221 = merge %falseResult_63 {handshake.bb = 10 : ui32, handshake.name = "merge29"} : <i32>
    %result_68, %index_69 = control_merge [%falseResult_67]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    sink %index_69 {handshake.name = "sink11"} : <i1>
    %222 = source {handshake.bb = 10 : ui32, handshake.name = "source28"} : <>
    %223 = constant %222 {handshake.bb = 10 : ui32, handshake.name = "constant41", value = 2 : i32} : <>, <i32>
    %224 = addi %221, %223 {handshake.bb = 10 : ui32, handshake.name = "addi9"} : <i32>
    %225 = br %219 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i32>
    %226:2 = fork [2] %225 {handshake.bb = 10 : ui32, handshake.name = "fork35"} : <i32>
    %227 = br %224 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i32>
    %228 = br %220 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <i1>
    %229 = br %result_68 {handshake.bb = 10 : ui32, handshake.name = "br41"} : <>
    %230 = mux %234#1 [%23#0, %226#1] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %231 = mux %234#2 [%23#1, %227] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %232 = mux %234#3 [%trueResult_6, %226#0] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = mux %234#0 [%trueResult_8, %228] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i1>, <i1>] to <i1>
    %result_70, %index_71 = control_merge [%trueResult_10, %229]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %234:4 = fork [4] %index_71 {handshake.bb = 11 : ui32, handshake.name = "fork36"} : <i1>
    %235 = source {handshake.bb = 11 : ui32, handshake.name = "source29"} : <>
    %236 = constant %235 {handshake.bb = 11 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %237 = cmpi ne, %233, %236 {handshake.bb = 11 : ui32, handshake.name = "cmpi5"} : <i1>
    %238:4 = fork [4] %237 {handshake.bb = 11 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %238#0, %231 {handshake.bb = 11 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink12"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %238#1, %232 {handshake.bb = 11 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %falseResult_75 {handshake.name = "sink13"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %238#2, %result_70 {handshake.bb = 11 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %trueResult_78, %falseResult_79 = cond_br %238#3, %230 {handshake.bb = 11 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_78 {handshake.name = "sink14"} : <i32>
    %239 = merge %trueResult_72 {handshake.bb = 12 : ui32, handshake.name = "merge30"} : <i32>
    %240 = merge %trueResult_74 {handshake.bb = 12 : ui32, handshake.name = "merge31"} : <i32>
    %241:2 = fork [2] %240 {handshake.bb = 12 : ui32, handshake.name = "fork38"} : <i32>
    %242 = trunci %241#0 {handshake.bb = 12 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %243 = constant %244 {handshake.bb = 12 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %result_80, %index_81 = control_merge [%trueResult_76]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>] to <>, <i1>
    sink %index_81 {handshake.name = "sink15"} : <i1>
    %244 = source {handshake.bb = 12 : ui32, handshake.name = "source30"} : <>
    %245 = source {handshake.bb = 12 : ui32, handshake.name = "source31"} : <>
    %246 = andi %242, %243 {handshake.bb = 12 : ui32, handshake.name = "andi3"} : <i1>
    %247 = constant %245 {handshake.bb = 12 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %248 = cmpi eq, %246, %247 {handshake.bb = 12 : ui32, handshake.name = "cmpi6"} : <i1>
    %249:3 = fork [3] %248 {handshake.bb = 12 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %249#0, %239 {handshake.bb = 12 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %249#1, %241#1 {handshake.bb = 12 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %249#2, %result_80 {handshake.bb = 12 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %250 = merge %falseResult_83 {handshake.bb = 13 : ui32, handshake.name = "merge32"} : <i32>
    %251 = merge %falseResult_85 {handshake.bb = 13 : ui32, handshake.name = "merge33"} : <i32>
    %result_88, %index_89 = control_merge [%falseResult_87]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>] to <>, <i1>
    sink %index_89 {handshake.name = "sink16"} : <i1>
    %252 = source {handshake.bb = 13 : ui32, handshake.name = "source32"} : <>
    %253 = constant %252 {handshake.bb = 13 : ui32, handshake.name = "constant45", value = 13 : i32} : <>, <i32>
    %254 = source {handshake.bb = 13 : ui32, handshake.name = "source33"} : <>
    %255 = constant %254 {handshake.bb = 13 : ui32, handshake.name = "constant46", value = -306674912 : i32} : <>, <i32>
    %256 = source {handshake.bb = 13 : ui32, handshake.name = "source34"} : <>
    %257 = constant %256 {handshake.bb = 13 : ui32, handshake.name = "constant47", value = 1 : i32} : <>, <i32>
    %258 = source {handshake.bb = 13 : ui32, handshake.name = "source35"} : <>
    %259 = constant %258 {handshake.bb = 13 : ui32, handshake.name = "constant48", value = 4 : i32} : <>, <i32>
    %260 = shrui %251, %257 {handshake.bb = 13 : ui32, handshake.name = "shrui7"} : <i32>
    %261 = xori %260, %255 {handshake.bb = 13 : ui32, handshake.name = "xori10"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 13 : ui32, handshake.name = "fork40"} : <i32>
    %263 = shli %262#1, %259 {handshake.bb = 13 : ui32, handshake.name = "shli12"} : <i32>
    %264 = addi %262#0, %263 {handshake.bb = 13 : ui32, handshake.name = "addi14"} : <i32>
    %265 = addi %264, %250 {handshake.bb = 13 : ui32, handshake.name = "addi10"} : <i32>
    %266:2 = fork [2] %265 {handshake.bb = 13 : ui32, handshake.name = "fork41"} : <i32>
    %267 = shrui %266#1, %253 {handshake.bb = 13 : ui32, handshake.name = "shrui8"} : <i32>
    %268 = xori %266#0, %267 {handshake.bb = 13 : ui32, handshake.name = "xori11"} : <i32>
    %269 = br %268 {handshake.bb = 13 : ui32, handshake.name = "br42"} : <i32>
    %270 = br %result_88 {handshake.bb = 13 : ui32, handshake.name = "br43"} : <>
    %271 = merge %trueResult_82 {handshake.bb = 14 : ui32, handshake.name = "merge34"} : <i32>
    %272 = merge %trueResult_84 {handshake.bb = 14 : ui32, handshake.name = "merge35"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 14 : ui32, handshake.name = "fork42"} : <i32>
    %result_90, %index_91 = control_merge [%trueResult_86]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>] to <>, <i1>
    sink %index_91 {handshake.name = "sink17"} : <i1>
    %274 = source {handshake.bb = 14 : ui32, handshake.name = "source36"} : <>
    %275 = constant %274 {handshake.bb = 14 : ui32, handshake.name = "constant49", value = 625341585 : i32} : <>, <i32>
    %276 = source {handshake.bb = 14 : ui32, handshake.name = "source37"} : <>
    %277 = constant %276 {handshake.bb = 14 : ui32, handshake.name = "constant50", value = 5 : i32} : <>, <i32>
    %278 = source {handshake.bb = 14 : ui32, handshake.name = "source38"} : <>
    %279 = constant %278 {handshake.bb = 14 : ui32, handshake.name = "constant51", value = 2 : i32} : <>, <i32>
    %280 = source {handshake.bb = 14 : ui32, handshake.name = "source39"} : <>
    %281 = constant %280 {handshake.bb = 14 : ui32, handshake.name = "constant52", value = 9 : i32} : <>, <i32>
    %282 = source {handshake.bb = 14 : ui32, handshake.name = "source40"} : <>
    %283 = constant %282 {handshake.bb = 14 : ui32, handshake.name = "constant53", value = 1 : i32} : <>, <i32>
    %284 = shli %273#1, %281 {handshake.bb = 14 : ui32, handshake.name = "shli7"} : <i32>
    %285 = xori %273#0, %284 {handshake.bb = 14 : ui32, handshake.name = "xori12"} : <i32>
    %286 = shrui %285, %279 {handshake.bb = 14 : ui32, handshake.name = "shrui9"} : <i32>
    %287 = shli %271, %283 {handshake.bb = 14 : ui32, handshake.name = "shli8"} : <i32>
    %288 = addi %286, %287 {handshake.bb = 14 : ui32, handshake.name = "addi11"} : <i32>
    %289:2 = fork [2] %288 {handshake.bb = 14 : ui32, handshake.name = "fork43"} : <i32>
    %290 = shli %289#1, %277 {handshake.bb = 14 : ui32, handshake.name = "shli9"} : <i32>
    %291 = xori %289#0, %290 {handshake.bb = 14 : ui32, handshake.name = "xori13"} : <i32>
    %292 = xori %291, %275 {handshake.bb = 14 : ui32, handshake.name = "xori14"} : <i32>
    %293 = br %292 {handshake.bb = 14 : ui32, handshake.name = "br44"} : <i32>
    %294 = br %result_90 {handshake.bb = 14 : ui32, handshake.name = "br45"} : <>
    %295 = mux %index_93 [%falseResult, %falseResult_79, %269, %293] {handshake.bb = 15 : ui32, handshake.name = "mux19"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %result_92, %index_93 = control_merge [%falseResult_3, %falseResult_77, %270, %294]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>, <>, <>, <>] to <>, <i2>
    sink %result_92 {handshake.name = "sink18"} : <>
    end {handshake.bb = 15 : ui32, handshake.name = "end0"} %295, %0#0 : <i32>, <>
  }
}

