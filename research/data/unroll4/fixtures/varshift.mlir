module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %13:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %19 = addi %10#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22:6 = fork [6] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %24 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %27 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %22#5, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %22#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %22#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %22#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %28 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %29 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %30 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i2>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %33:3 = fork [3] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %39 = subi %29, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = addi %40#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %42 = shrui %41, %36#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %43 = shli %42, %36#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %44 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %45 = br %44 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %47 = constant %33#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %48 = br %47 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i31>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %50 = br %28 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %51 = br %31#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i2>
    %52 = br %40#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %53 = br %43 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %54 = br %33#2 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %55 = mux %65#1 [%46, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %56:5 = fork [5] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %57 = mux %65#2 [%49, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %58:3 = fork [3] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %65#3 [%50, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %60:5 = fork [5] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %65#0 [%51, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %62 = mux %65#4 [%52, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = mux %65#5 [%53, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%54, %trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:6 = fork [6] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %82 = shrui %58#2, %77#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %84 = trunci %83#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %85 = constant %74#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %86 = andi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %87 = extui %86 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %88 = shli %58#1, %87 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %89 = shrui %60#4, %83#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %90 = xori %88, %89 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %91 = xori %83#1, %72#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %92 = shrsi %58#0, %91 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %93 = xori %90, %92 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %94 = xori %93, %56#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %96 = addi %56#3, %69 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %97 = shrui %95#2, %77#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %99 = trunci %98#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %100 = constant %74#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %101 = andi %99, %100 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %102 = extui %101 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %103 = shli %95#1, %102 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %104 = shrui %60#3, %98#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %105 = xori %103, %104 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %106 = xori %98#1, %72#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %107 = shrsi %95#0, %106 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %108 = xori %105, %107 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %109 = xori %108, %96 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %111 = addi %56#2, %79 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %112 = shrui %110#2, %77#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %113:3 = fork [3] %112 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %114 = trunci %113#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %115 = constant %74#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %116 = andi %114, %115 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %117 = extui %116 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %118 = shli %110#1, %117 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %119 = shrui %60#2, %113#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %120 = xori %118, %119 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %121 = xori %113#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %122 = shrsi %110#0, %121 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %123 = xori %120, %122 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %124 = xori %123, %111 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %126 = addi %56#1, %81 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %127 = shrui %125#2, %77#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %129 = trunci %128#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %130 = constant %74#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %131 = andi %129, %130 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %132 = extui %131 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %133 = shli %125#1, %132 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %134 = shrui %60#1, %128#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %135 = xori %133, %134 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %136 = xori %128#1, %72#0 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %137 = shrsi %125#0, %136 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %138 = xori %135, %137 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %139 = xori %138, %126 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %140 = addi %56#0, %67 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %142 = cmpi ne, %141#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %143:7 = fork [7] %142 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %143#6, %141#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %143#5, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %143#4, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %143#0, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_30, %falseResult_31 = cond_br %143#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %143#2, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %143#1, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %144 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %145 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %146 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i2>
    %147 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_35]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink10"} : <i1>
    %148 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %149 = constant %148 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %150 = addi %147, %149 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %151 = br %144 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %153 = br %150 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %154 = br %145 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %155 = br %146 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i2>
    %156 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <>
    %157 = mux %163#1 [%25#0, %152#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %163#2 [%25#1, %153] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %163#3 [%27, %152#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = mux %163#4 [%trueResult_10, %154] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = mux %163#0 [%trueResult_12, %155] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_38, %index_39 = control_merge [%trueResult_14, %156]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %163:5 = fork [5] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %164:3 = fork [3] %result_38 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %165 = constant %164#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %166 = cmpi ne, %162#1, %165 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %167:7 = fork [7] %166 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %167#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %167#2, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink12"} : <i32>
    %168 = constant %164#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_44, %falseResult_45 = cond_br %167#6, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_45 {handshake.name = "sink13"} : <i1>
    %169 = extui %trueResult_44 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_46, %falseResult_47 = cond_br %167#3, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %167#0, %162#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %trueResult_50, %falseResult_51 = cond_br %167#4, %164#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_52, %falseResult_53 = cond_br %167#5, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_52 {handshake.name = "sink16"} : <i32>
    %170 = mux %180#1 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %171:2 = fork [2] %170 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %172 = mux %180#2 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %173:3 = fork [3] %172 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %174 = mux %180#3 [%169, %trueResult_60] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = mux %180#4 [%trueResult_46, %trueResult_62] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %177 = mux %180#0 [%trueResult_48, %trueResult_64] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %178:2 = fork [2] %177 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %179 = extui %178#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_54, %index_55 = control_merge [%trueResult_50, %trueResult_66]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %180:5 = fork [5] %index_55 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %181 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %182 = constant %181 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %183:2 = fork [2] %182 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %184 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %185 = constant %184 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %186 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %187 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %188 = constant %187 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %189 = shrui %173#2, %188 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %190:3 = fork [3] %189 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %191 = trunci %190#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %192 = constant %186 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %193 = andi %191, %192 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %194 = extui %193 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %195 = shli %173#1, %194 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %196 = shrui %176#1, %190#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %197 = xori %195, %196 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %198 = xori %190#1, %185 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %199 = shrsi %173#0, %198 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %200 = xori %197, %199 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %201 = xori %200, %171#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %202 = addi %171#0, %183#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %203 = addi %174, %183#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %205 = cmpi ne, %204#1, %179 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %206:6 = fork [6] %205 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %206#5, %202 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink17"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %206#4, %201 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %206#3, %204#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_61 {handshake.name = "sink18"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %206#2, %176#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_63 {handshake.name = "sink19"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %206#0, %178#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_65 {handshake.name = "sink20"} : <i2>
    %trueResult_66, %falseResult_67 = cond_br %206#1, %result_54 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %207 = mux %index_69 [%7, %falseResult_53, %falseResult_59] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%falseResult_3, %falseResult_51, %falseResult_67]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_68 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %207, %0#1 : <i32>, <>
  }
}

