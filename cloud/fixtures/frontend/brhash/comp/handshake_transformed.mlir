module {
  handshake.func @brhash(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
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
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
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
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = addi %36#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %38 = shrui %37, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = shli %38, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %40 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %41 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %43 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i1>
    %45 = br %36#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %48 = mux %58#1 [%42, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:4 = fork [4] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %58#2 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %53 = constant %78#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %54 = mux %58#0 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %55 = mux %58#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = mux %58#4 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 13 : i32} : <>, <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = -306674912 : i32} : <>, <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 625341585 : i32} : <>, <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %73:3 = fork [3] %72 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 9 : i32} : <>, <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <>
    %79 = constant %78#2 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %80:5 = fork [5] %79 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %86 = andi %52, %53 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %87 = constant %82#0 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %88 = cmpi eq, %86, %87 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i1>
    %89 = shli %51#3, %76#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %90 = xori %51#2, %89 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %91 = shrui %90, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %92 = shli %49#3, %80#4 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %93 = addi %91, %92 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %95 = shli %94#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %96 = xori %94#0, %95 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %97 = xori %96, %67#1 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %98 = shrui %51#1, %80#3 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %99 = xori %98, %64#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %101 = shli %100#1, %85#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %102 = addi %100#0, %101 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %103 = addi %102, %49#2 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %105 = shrui %104#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %106 = xori %104#0, %105 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %107 = select %88[%97, %106] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %108:4 = fork [4] %107 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %109 = trunci %108#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %110 = constant %78#1 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %111 = addi %49#1, %80#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %113 = andi %109, %110 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %114 = constant %82#1 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %115 = cmpi eq, %113, %114 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %116 = shli %108#3, %76#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %117 = xori %108#2, %116 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %118 = shrui %117, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %119 = shli %112#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %120 = addi %118, %119 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %122 = shli %121#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %123 = xori %121#0, %122 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %124 = xori %123, %67#0 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %125 = shrui %108#1, %80#0 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %126 = xori %125, %64#0 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %128 = shli %127#1, %85#0 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %129 = addi %127#0, %128 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %130 = addi %129, %112#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %132 = shrui %131#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %133 = xori %131#0, %132 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %134 = select %115[%124, %133] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %135 = addi %49#0, %73#0 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %137 = cmpi ne, %136#1, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %138:6 = fork [6] %137 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %138#5, %136#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %138#4, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %138#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %138#3, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %138#2, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %138#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %139 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %140 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i1>
    %141 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %142 = source {handshake.bb = 4 : ui32, handshake.name = "source14"} : <>
    %143 = constant %142 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 2 : i32} : <>, <i32>
    %144 = addi %141, %143 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %145 = br %139 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 4 : ui32, handshake.name = "fork36"} : <i32>
    %147 = br %144 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %148 = br %140 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i1>
    %149 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <>
    %150 = mux %154#1 [%23#0, %146#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %154#2 [%23#1, %147] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = mux %154#3 [%trueResult_6, %146#0] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %154#0 [%trueResult_8, %148] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_10, %149]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %154:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %155 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %156 = constant %155 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %157 = cmpi ne, %153, %156 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i1>
    %158:4 = fork [4] %157 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %158#0, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink8"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %158#1, %152 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink9"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %158#2, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_40, %falseResult_41 = cond_br %158#3, %150 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %trueResult_40 {handshake.name = "sink10"} : <i32>
    %159 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge8"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %161 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %162:4 = fork [4] %161 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %164 = constant %178#0 {handshake.bb = 6 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %result_42, %index_43 = control_merge [%trueResult_38]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink11"} : <i1>
    %165 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %166 = constant %165 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 13 : i32} : <>, <i32>
    %167 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %168 = constant %167 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = -306674912 : i32} : <>, <i32>
    %169 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %170 = constant %169 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 625341585 : i32} : <>, <i32>
    %171 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %172 = constant %171 {handshake.bb = 6 : ui32, handshake.name = "constant32", value = 5 : i32} : <>, <i32>
    %173 = source {handshake.bb = 6 : ui32, handshake.name = "source20"} : <>
    %174 = constant %173 {handshake.bb = 6 : ui32, handshake.name = "constant33", value = 2 : i32} : <>, <i32>
    %175 = source {handshake.bb = 6 : ui32, handshake.name = "source21"} : <>
    %176 = constant %175 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 9 : i32} : <>, <i32>
    %177 = source {handshake.bb = 6 : ui32, handshake.name = "source22"} : <>
    %178:2 = fork [2] %177 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <>
    %179 = constant %178#1 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 1 : i32} : <>, <i32>
    %180:2 = fork [2] %179 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %181 = source {handshake.bb = 6 : ui32, handshake.name = "source23"} : <>
    %182 = source {handshake.bb = 6 : ui32, handshake.name = "source24"} : <>
    %183 = constant %182 {handshake.bb = 6 : ui32, handshake.name = "constant37", value = 4 : i32} : <>, <i32>
    %184 = andi %163, %164 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i1>
    %185 = constant %181 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %186 = cmpi eq, %184, %185 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i1>
    %187 = shli %162#3, %176 {handshake.bb = 6 : ui32, handshake.name = "shli7"} : <i32>
    %188 = xori %162#2, %187 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %189 = shrui %188, %174 {handshake.bb = 6 : ui32, handshake.name = "shrui7"} : <i32>
    %190 = shli %160#1, %180#1 {handshake.bb = 6 : ui32, handshake.name = "shli8"} : <i32>
    %191 = addi %189, %190 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %193 = shli %192#1, %172 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %194 = xori %192#0, %193 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %195 = xori %194, %170 {handshake.bb = 6 : ui32, handshake.name = "xori12"} : <i32>
    %196 = shrui %162#1, %180#0 {handshake.bb = 6 : ui32, handshake.name = "shrui8"} : <i32>
    %197 = xori %196, %168 {handshake.bb = 6 : ui32, handshake.name = "xori13"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %199 = shli %198#1, %183 {handshake.bb = 6 : ui32, handshake.name = "shli12"} : <i32>
    %200 = addi %198#0, %199 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %201 = addi %200, %160#0 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i32>
    %203 = shrui %202#1, %166 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %204 = xori %202#0, %203 {handshake.bb = 6 : ui32, handshake.name = "xori14"} : <i32>
    %205 = select %186[%195, %204] {handshake.bb = 6 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %206 = br %205 {handshake.bb = 6 : ui32, handshake.name = "br13"} : <i32>
    %207 = br %result_42 {handshake.bb = 6 : ui32, handshake.name = "br14"} : <>
    %208 = mux %index_45 [%falseResult, %falseResult_41, %206] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%falseResult_3, %falseResult_39, %207]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_44 {handshake.name = "sink12"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %208, %0#0 : <i32>, <>
  }
}

