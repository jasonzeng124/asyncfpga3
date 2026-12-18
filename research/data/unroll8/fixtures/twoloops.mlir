module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], resNames = ["out0", "end"]} {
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
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %25 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %26 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i3>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %29:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %35 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = addi %36#1, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %38 = shrui %37, %32#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = shli %38, %32#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %40 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %41 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i3>
    %45 = br %36#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %48 = mux %56#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %56#2 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:9 = fork [9] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = mux %56#0 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %53 = mux %56#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = mux %56#4 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %56:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %73:9 = fork [9] %72 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %74 = shli %49#1, %73#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %75 = xori %49#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %76 = addi %75, %51#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = addi %51#7, %68 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %79 = shli %77#1, %73#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %80 = xori %77#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %81 = addi %80, %78 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %83 = addi %51#6, %66 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %84 = shli %82#1, %73#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %85 = xori %82#0, %84 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %86 = addi %85, %83 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %88 = addi %51#5, %70 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %89 = shli %87#1, %73#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %90 = xori %87#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %91 = addi %90, %88 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %93 = addi %51#4, %64 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %94 = shli %92#1, %73#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %95 = xori %92#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %96 = addi %95, %93 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %98 = addi %51#3, %62 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %99 = shli %97#1, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %100 = xori %97#0, %99 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %101 = addi %100, %98 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %103 = addi %51#2, %60 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %104 = shli %102#1, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %105 = xori %102#0, %104 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %106 = addi %105, %103 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %108 = addi %51#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %109 = shli %107#1, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %110 = xori %107#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %111 = addi %110, %108 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %112 = addi %51#0, %58 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %114 = cmpi ne, %113#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %115:6 = fork [6] %114 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %115#5, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %115#4, %113#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %115#0, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %115#3, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %115#2, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %115#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %116 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %117 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i3>
    %118 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %119 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %120 = constant %119 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %121 = addi %118, %120 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %122 = br %116 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %124 = br %121 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %125 = br %117 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i3>
    %126 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <>
    %127 = mux %132#1 [%23#0, %123#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %132#2 [%trueResult_6, %123#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %132#3 [%23#1, %124] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %132#0 [%trueResult_8, %125] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %131:2 = fork [2] %130 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_10, %126]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %132:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %133:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %134 = constant %133#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %135 = cmpi ne, %131#1, %134 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %136:6 = fork [6] %135 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %136#1, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink8"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %136#2, %129 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink9"} : <i32>
    %137 = constant %133#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %136#5, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink10"} : <i1>
    %138 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %136#0, %131#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink11"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %136#3, %133#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %136#4, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink12"} : <i32>
    %139 = mux %147#1 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %140:2 = fork [2] %139 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %141 = mux %147#2 [%trueResult_36, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %143 = mux %147#3 [%138, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %147#0 [%trueResult_40, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %146 = extui %145#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_56]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %147:4 = fork [4] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %148 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %149 = constant %148 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %150:2 = fork [2] %149 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %151 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %152 = constant %151 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %153 = shli %140#1, %152 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %154 = xori %140#0, %153 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %155 = addi %154, %142#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %156 = addi %142#0, %150#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %157 = addi %143, %150#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %159 = cmpi ne, %158#1, %146 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %160:5 = fork [5] %159 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %160#4, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %160#3, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink13"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %160#2, %158#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink14"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %160#0, %145#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink15"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %160#1, %result_46 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %161 = mux %index_59 [%falseResult, %falseResult_45, %falseResult_49] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %162:2 = fork [2] %161 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %164 = constant %165 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_58, %index_59 = control_merge [%falseResult_3, %falseResult_43, %falseResult_57]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %165 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %166 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %167 = andi %163, %164 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %168:2 = fork [2] %167 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %169 = constant %166 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %170 = cmpi ugt, %168#1, %169 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %171:3 = fork [3] %170 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %171#1, %162#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %171#0, %168#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_63 {handshake.name = "sink16"} : <i8>
    %trueResult_64, %falseResult_65 = cond_br %171#2, %result_58 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %172 = merge %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %173 = merge %trueResult_62 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i8>
    %174:3 = fork [3] %173 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %175 = extui %174#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %176 = constant %182 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %177 = trunci %174#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %178 = constant %181#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %result_66, %index_67 = control_merge [%trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_67 {handshake.name = "sink17"} : <i1>
    %179:2 = fork [2] %result_66 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %180 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %181:2 = fork [2] %180 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %182 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %183 = addi %175, %176 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %184 = andi %177, %178 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %185 = constant %181#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %186 = cmpi ult, %183, %185 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %187:5 = fork [5] %186 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %188 = constant %179#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_68, %falseResult_69 = cond_br %187#3, %188 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_69 {handshake.name = "sink18"} : <i1>
    %189 = extui %trueResult_68 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_70, %falseResult_71 = cond_br %187#1, %172 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %187#4, %184 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_74, %falseResult_75 = cond_br %187#2, %179#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_76, %falseResult_77 = cond_br %187#0, %174#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_76 {handshake.name = "sink19"} : <i8>
    %190 = merge %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %191 = merge %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i8>
    %192 = extui %191 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %193 = merge %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i3>
    %194:2 = fork [2] %193 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %195 = extui %194#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %result_78, %index_79 = control_merge [%falseResult_75]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_79 {handshake.name = "sink20"} : <i1>
    %196:2 = fork [2] %result_78 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %197 = subi %192, %195 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %198 = constant %196#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %199 = br %198 {handshake.bb = 9 : ui32, handshake.name = "br13"} : <i1>
    %200 = extui %199 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %201 = br %190 {handshake.bb = 9 : ui32, handshake.name = "br14"} : <i32>
    %202 = br %194#1 {handshake.bb = 9 : ui32, handshake.name = "br15"} : <i3>
    %203 = br %197 {handshake.bb = 9 : ui32, handshake.name = "br16"} : <i9>
    %204 = br %196#1 {handshake.bb = 9 : ui32, handshake.name = "br17"} : <>
    %205 = mux %212#2 [%200, %trueResult_82] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %206 = mux %212#3 [%201, %trueResult_84] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %207:2 = fork [2] %206 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %208 = mux %212#1 [%202, %trueResult_86] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %209 = mux %212#0 [%203, %trueResult_88] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %210:2 = fork [2] %209 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %211 = extsi %210#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_80, %index_81 = control_merge [%204, %trueResult_90]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %212:4 = fork [4] %index_81 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %213 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %214 = constant %213 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %215:8 = fork [8] %214 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %216 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %217 = constant %216 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %218 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %219 = constant %218 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %220:8 = fork [8] %219 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %221 = shrui %207#1, %220#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %222 = xori %207#0, %221 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %223 = addi %222, %215#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %225 = shrui %224#1, %220#6 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %226 = xori %224#0, %225 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %227 = addi %226, %215#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %229 = shrui %228#1, %220#5 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %230 = xori %228#0, %229 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %231 = addi %230, %215#5 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %232:2 = fork [2] %231 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %233 = shrui %232#1, %220#4 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %234 = xori %232#0, %233 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %235 = addi %234, %215#4 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %237 = shrui %236#1, %220#3 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %238 = xori %236#0, %237 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %239 = addi %238, %215#3 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %240:2 = fork [2] %239 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %241 = shrui %240#1, %220#2 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %242 = xori %240#0, %241 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %243 = addi %242, %215#2 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %245 = shrui %244#1, %220#1 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %246 = xori %244#0, %245 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %247 = addi %246, %215#1 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %248:2 = fork [2] %247 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %249 = shrui %248#1, %220#0 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %250 = xori %248#0, %249 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %251 = addi %250, %215#0 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %252 = addi %205, %217 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %253:2 = fork [2] %252 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %254 = cmpi ne, %253#1, %211 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %255:5 = fork [5] %254 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %255#4, %253#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink21"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %255#3, %251 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %256:2 = fork [2] %falseResult_85 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %trueResult_86, %falseResult_87 = cond_br %255#1, %208 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_88, %falseResult_89 = cond_br %255#0, %210#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_89 {handshake.name = "sink22"} : <i9>
    %trueResult_90, %falseResult_91 = cond_br %255#2, %result_80 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %257 = mux %261#1 [%189, %256#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %258 = mux %261#2 [%trueResult_70, %256#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %259 = mux %261#0 [%trueResult_72, %falseResult_87] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %260:2 = fork [2] %259 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_92, %index_93 = control_merge [%trueResult_74, %falseResult_91]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %261:3 = fork [3] %index_93 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %262:3 = fork [3] %result_92 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %263 = constant %262#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %264 = cmpi ne, %260#1, %263 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %265:5 = fork [5] %264 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %265#1, %258 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_95 {handshake.name = "sink23"} : <i32>
    %266 = constant %262#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_96, %falseResult_97 = cond_br %265#4, %266 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_97 {handshake.name = "sink24"} : <i1>
    %267 = extui %trueResult_96 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_98, %falseResult_99 = cond_br %265#0, %260#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_99 {handshake.name = "sink25"} : <i3>
    %trueResult_100, %falseResult_101 = cond_br %265#2, %262#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_102, %falseResult_103 = cond_br %265#3, %257 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink26"} : <i32>
    %268 = mux %274#1 [%trueResult_94, %trueResult_106] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %269:2 = fork [2] %268 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %270 = mux %274#2 [%267, %trueResult_108] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %271 = mux %274#0 [%trueResult_98, %trueResult_110] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %272:2 = fork [2] %271 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %273 = extui %272#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_104, %index_105 = control_merge [%trueResult_100, %trueResult_112]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %274:3 = fork [3] %index_105 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %275 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %276 = constant %275 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %277 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %278 = constant %277 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %279 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %280 = constant %279 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %281 = shrui %269#1, %280 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %282 = xori %269#0, %281 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %283 = addi %282, %276 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %284 = addi %270, %278 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %285:2 = fork [2] %284 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %286 = cmpi ne, %285#1, %273 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %287:4 = fork [4] %286 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_106, %falseResult_107 = cond_br %287#3, %283 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %287#2, %285#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_109 {handshake.name = "sink27"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %287#0, %272#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_111 {handshake.name = "sink28"} : <i3>
    %trueResult_112, %falseResult_113 = cond_br %287#1, %result_104 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %288 = mux %index_115 [%falseResult_61, %falseResult_103, %falseResult_107] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_114, %index_115 = control_merge [%falseResult_65, %falseResult_101, %falseResult_113]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_114 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %288, %0#0 : <i32>, <>
  }
}

