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
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %13:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %19 = addi %10#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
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
    %trueResult_12, %falseResult_13 = cond_br %22#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %22#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %22#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %28 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %29 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %30 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i3>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %33:3 = fork [3] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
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
    %51 = br %31#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i3>
    %52 = br %40#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %53 = br %43 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %54 = br %33#2 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %55 = mux %65#1 [%46, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %56:9 = fork [9] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %57 = mux %65#2 [%49, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %58:3 = fork [3] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %65#3 [%50, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %60:9 = fork [9] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %65#0 [%51, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = mux %65#4 [%52, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = mux %65#5 [%53, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%54, %trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:6 = fork [6] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %80:8 = fork [8] %79 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %83:8 = fork [8] %82 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %87:9 = fork [9] %86 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %88 = constant %87#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %89 = shrui %58#2, %83#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %90:3 = fork [3] %89 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %91 = trunci %90#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %92 = constant %87#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %93 = andi %91, %92 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %94 = extui %93 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %95 = shli %58#1, %94 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %96 = shrui %60#8, %90#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %97 = xori %95, %96 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %98 = xori %90#1, %80#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %99 = shrsi %58#0, %98 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %100 = xori %97, %99 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %101 = xori %100, %56#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %103 = addi %56#7, %77 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = shrui %102#2, %83#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %106 = trunci %105#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %107 = constant %87#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %108 = andi %106, %107 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %109 = extui %108 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %110 = shli %102#1, %109 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %111 = shrui %60#7, %105#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %112 = xori %110, %111 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %113 = xori %105#1, %80#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %114 = shrsi %102#0, %113 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %115 = xori %112, %114 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %116 = xori %115, %103 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %118 = addi %56#6, %75 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %119 = shrui %117#2, %83#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %121 = trunci %120#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %122 = constant %87#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %123 = andi %121, %122 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %124 = extui %123 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %125 = shli %117#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %126 = shrui %60#6, %120#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %127 = xori %125, %126 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %128 = xori %120#1, %80#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %129 = shrsi %117#0, %128 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %130 = xori %127, %129 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %131 = xori %130, %118 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %133 = addi %56#5, %85 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %134 = shrui %132#2, %83#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %136 = trunci %135#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %137 = constant %87#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %138 = andi %136, %137 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %139 = extui %138 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %140 = shli %132#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %141 = shrui %60#5, %135#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %142 = xori %140, %141 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %143 = xori %135#1, %80#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %144 = shrsi %132#0, %143 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %145 = xori %142, %144 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %146 = xori %145, %133 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %148 = addi %56#4, %73 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %149 = shrui %147#2, %83#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %150:3 = fork [3] %149 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %151 = trunci %150#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %152 = constant %87#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %153 = andi %151, %152 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %154 = extui %153 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %155 = shli %147#1, %154 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %156 = shrui %60#4, %150#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %157 = xori %155, %156 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %158 = xori %150#1, %80#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %159 = shrsi %147#0, %158 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %160 = xori %157, %159 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %161 = xori %160, %148 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %162:3 = fork [3] %161 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %163 = addi %56#3, %71 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %164 = shrui %162#2, %83#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %165:3 = fork [3] %164 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %166 = trunci %165#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %167 = constant %87#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %168 = andi %166, %167 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %169 = extui %168 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %170 = shli %162#1, %169 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %171 = shrui %60#3, %165#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %172 = xori %170, %171 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %173 = xori %165#1, %80#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %174 = shrsi %162#0, %173 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %175 = xori %172, %174 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %176 = xori %175, %163 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %177:3 = fork [3] %176 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %178 = addi %56#2, %69 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %179 = shrui %177#2, %83#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %180:3 = fork [3] %179 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %181 = trunci %180#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %182 = constant %87#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %183 = andi %181, %182 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %184 = extui %183 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %185 = shli %177#1, %184 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %186 = shrui %60#2, %180#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %187 = xori %185, %186 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %188 = xori %180#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %189 = shrsi %177#0, %188 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %190 = xori %187, %189 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %191 = xori %190, %178 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %192:3 = fork [3] %191 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %193 = addi %56#1, %88 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %194 = shrui %192#2, %83#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %195:3 = fork [3] %194 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %196 = trunci %195#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %197 = constant %87#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %198 = andi %196, %197 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %199 = extui %198 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %200 = shli %192#1, %199 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %201 = shrui %60#1, %195#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %202 = xori %200, %201 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %203 = xori %195#1, %80#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %204 = shrsi %192#0, %203 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %205 = xori %202, %204 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %206 = xori %205, %193 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %207 = addi %56#0, %67 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %208:2 = fork [2] %207 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %209 = cmpi ne, %208#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %210:7 = fork [7] %209 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %210#6, %208#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %210#5, %206 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %210#4, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %210#0, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_30, %falseResult_31 = cond_br %210#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %210#2, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %210#1, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %211 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %212 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %213 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i3>
    %214 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_35]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink10"} : <i1>
    %215 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %216 = constant %215 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %217 = addi %214, %216 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %218 = br %211 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %219:2 = fork [2] %218 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %220 = br %217 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %221 = br %212 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %222 = br %213 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i3>
    %223 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <>
    %224 = mux %230#1 [%25#0, %219#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %225 = mux %230#2 [%25#1, %220] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %226 = mux %230#3 [%27, %219#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %227 = mux %230#4 [%trueResult_10, %221] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %228 = mux %230#0 [%trueResult_12, %222] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %229:2 = fork [2] %228 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_38, %index_39 = control_merge [%trueResult_14, %223]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %230:5 = fork [5] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %231:3 = fork [3] %result_38 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %232 = constant %231#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %233 = cmpi ne, %229#1, %232 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %234:7 = fork [7] %233 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %234#1, %225 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %234#2, %226 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink12"} : <i32>
    %235 = constant %231#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_44, %falseResult_45 = cond_br %234#6, %235 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_45 {handshake.name = "sink13"} : <i1>
    %236 = extui %trueResult_44 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_46, %falseResult_47 = cond_br %234#3, %227 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %234#0, %229#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %234#4, %231#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_52, %falseResult_53 = cond_br %234#5, %224 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_52 {handshake.name = "sink16"} : <i32>
    %237 = mux %247#1 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %238:2 = fork [2] %237 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %239 = mux %247#2 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %240:3 = fork [3] %239 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %241 = mux %247#3 [%236, %trueResult_60] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = mux %247#4 [%trueResult_46, %trueResult_62] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %243:2 = fork [2] %242 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %244 = mux %247#0 [%trueResult_48, %trueResult_64] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %245:2 = fork [2] %244 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %246 = extui %245#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_54, %index_55 = control_merge [%trueResult_50, %trueResult_66]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %247:5 = fork [5] %index_55 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %248 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %249 = constant %248 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %250:2 = fork [2] %249 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %251 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %252 = constant %251 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %253 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %254 = constant %253 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %255 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %256 = shrui %240#2, %254 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %257:3 = fork [3] %256 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %258 = trunci %257#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %259 = constant %255 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %260 = andi %258, %259 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %261 = extui %260 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %262 = shli %240#1, %261 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %263 = shrui %243#1, %257#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %264 = xori %262, %263 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %265 = xori %257#1, %252 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %266 = shrsi %240#0, %265 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %267 = xori %264, %266 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %268 = xori %267, %238#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %269 = addi %238#0, %250#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %270 = addi %241, %250#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %271:2 = fork [2] %270 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %272 = cmpi ne, %271#1, %246 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %273:6 = fork [6] %272 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %273#5, %269 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink17"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %273#4, %268 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %273#3, %271#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_61 {handshake.name = "sink18"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %273#2, %243#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_63 {handshake.name = "sink19"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %273#0, %245#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_65 {handshake.name = "sink20"} : <i3>
    %trueResult_66, %falseResult_67 = cond_br %273#1, %result_54 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %274 = mux %index_69 [%7, %falseResult_53, %falseResult_59] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%falseResult_3, %falseResult_51, %falseResult_67]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_68 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %274, %0#1 : <i32>, <>
  }
}

