module {
  handshake.func @brhash(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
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
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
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
    %41 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %43 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i2>
    %45 = br %36#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %48 = mux %58#1 [%42, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:6 = fork [6] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %58#2 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %53 = constant %78#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %54 = mux %58#0 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %55 = mux %58#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = mux %58#4 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %61:5 = fork [5] %60 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = -306674912 : i32} : <>, <i32>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 625341585 : i32} : <>, <i32>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 5 : i32} : <>, <i32>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 9 : i32} : <>, <i32>
    %76:4 = fork [4] %75 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %78:5 = fork [5] %77 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <>
    %79 = constant %78#4 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %80:9 = fork [9] %79 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %83:5 = fork [5] %82 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %87:4 = fork [4] %86 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <>
    %88 = andi %52, %53 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %89 = constant %87#0 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %90 = cmpi eq, %88, %89 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i1>
    %91 = shli %51#3, %76#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %92 = xori %51#2, %91 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %93 = shrui %92, %83#4 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %94 = shli %49#5, %80#8 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %95 = addi %93, %94 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %97 = shli %96#1, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %98 = xori %96#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %99 = xori %98, %70#3 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %100 = shrui %51#1, %80#7 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %101 = xori %100, %67#3 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %103 = shli %102#1, %61#4 {handshake.bb = 3 : ui32, handshake.name = "shli16"} : <i32>
    %104 = addi %102#0, %103 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i32>
    %105 = addi %104, %49#4 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %107 = shrui %106#1, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %108 = xori %106#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %109 = select %90[%99, %108] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %110:4 = fork [4] %109 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %111 = trunci %110#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %112 = constant %78#1 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %113 = addi %49#3, %80#6 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %115 = andi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %116 = constant %87#1 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %117 = cmpi eq, %115, %116 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %118 = shli %110#3, %76#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %119 = xori %110#2, %118 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %120 = shrui %119, %83#3 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %121 = shli %114#1, %80#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %122 = addi %120, %121 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %124 = shli %123#1, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %125 = xori %123#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %126 = xori %125, %70#2 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %127 = shrui %110#1, %80#4 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %128 = xori %127, %67#2 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %130 = shli %129#1, %61#3 {handshake.bb = 3 : ui32, handshake.name = "shli17"} : <i32>
    %131 = addi %129#0, %130 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i32>
    %132 = addi %131, %114#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %134 = shrui %133#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %135 = xori %133#0, %134 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %136 = select %117[%126, %135] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %137:4 = fork [4] %136 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %138 = trunci %137#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %139 = constant %78#2 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %140 = addi %49#2, %83#2 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %142 = andi %138, %139 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %143 = constant %87#2 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %144 = cmpi eq, %142, %143 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i1>
    %145 = shli %137#3, %76#1 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %146 = xori %137#2, %145 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %147 = shrui %146, %83#1 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %148 = shli %141#1, %80#3 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %149 = addi %147, %148 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %151 = shli %150#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %152 = xori %150#0, %151 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %153 = xori %152, %70#1 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %154 = shrui %137#1, %80#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %155 = xori %154, %67#1 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %157 = shli %156#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "shli18"} : <i32>
    %158 = addi %156#0, %157 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i32>
    %159 = addi %158, %141#0 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %161 = shrui %160#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %162 = xori %160#0, %161 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %163 = select %144[%153, %162] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %164:4 = fork [4] %163 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %166 = constant %78#3 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %167 = addi %49#1, %85 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %169 = andi %165, %166 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i1>
    %170 = constant %87#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %171 = cmpi eq, %169, %170 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i1>
    %172 = shli %164#3, %76#0 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %173 = xori %164#2, %172 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %174 = shrui %173, %83#0 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %175 = shli %168#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %176 = addi %174, %175 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 3 : ui32, handshake.name = "fork41"} : <i32>
    %178 = shli %177#1, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %179 = xori %177#0, %178 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %180 = xori %179, %70#0 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %181 = shrui %164#1, %80#0 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %182 = xori %181, %67#0 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 3 : ui32, handshake.name = "fork42"} : <i32>
    %184 = shli %183#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli19"} : <i32>
    %185 = addi %183#0, %184 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i32>
    %186 = addi %185, %168#0 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 3 : ui32, handshake.name = "fork43"} : <i32>
    %188 = shrui %187#1, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %189 = xori %187#0, %188 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %190 = select %171[%180, %189] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %191 = addi %49#0, %61#0 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 3 : ui32, handshake.name = "fork44"} : <i32>
    %193 = cmpi ne, %192#1, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %194:6 = fork [6] %193 {handshake.bb = 3 : ui32, handshake.name = "fork45"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %194#5, %192#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %194#4, %190 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %194#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_24, %falseResult_25 = cond_br %194#3, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %194#2, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %194#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %195 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %196 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i2>
    %197 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %198 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %199 = constant %198 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 4 : i32} : <>, <i32>
    %200 = addi %197, %199 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i32>
    %201 = br %195 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 4 : ui32, handshake.name = "fork46"} : <i32>
    %203 = br %200 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %204 = br %196 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i2>
    %205 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <>
    %206 = mux %211#1 [%23#0, %202#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %207 = mux %211#2 [%23#1, %203] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %208 = mux %211#3 [%trueResult_6, %202#0] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %209 = mux %211#0 [%trueResult_8, %204] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %210:2 = fork [2] %209 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_10, %205]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %211:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i1>
    %212:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <>
    %213 = constant %212#0 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 0 : i2} : <>, <i2>
    %214 = cmpi ne, %210#1, %213 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i2>
    %215:6 = fork [6] %214 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %215#1, %207 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink8"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %215#2, %208 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink9"} : <i32>
    %216 = constant %212#1 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %215#5, %216 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink10"} : <i1>
    %217 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %215#0, %210#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink11"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %215#3, %212#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %215#4, %206 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink12"} : <i32>
    %218 = mux %228#1 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %219:3 = fork [3] %218 {handshake.bb = 6 : ui32, handshake.name = "fork51"} : <i32>
    %220 = mux %228#2 [%trueResult_36, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %221:4 = fork [4] %220 {handshake.bb = 6 : ui32, handshake.name = "fork52"} : <i32>
    %222 = trunci %221#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %223 = constant %242#0 {handshake.bb = 6 : ui32, handshake.name = "constant41", value = true} : <>, <i1>
    %224 = mux %228#3 [%217, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %225 = mux %228#0 [%trueResult_40, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %226:2 = fork [2] %225 {handshake.bb = 6 : ui32, handshake.name = "fork53"} : <i2>
    %227 = extui %226#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_56]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %228:4 = fork [4] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork54"} : <i1>
    %229 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %230 = constant %229 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 4 : i32} : <>, <i32>
    %231 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %232 = constant %231 {handshake.bb = 6 : ui32, handshake.name = "constant32", value = 13 : i32} : <>, <i32>
    %233 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %234 = constant %233 {handshake.bb = 6 : ui32, handshake.name = "constant33", value = -306674912 : i32} : <>, <i32>
    %235 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %236 = constant %235 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 625341585 : i32} : <>, <i32>
    %237 = source {handshake.bb = 6 : ui32, handshake.name = "source20"} : <>
    %238 = constant %237 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 5 : i32} : <>, <i32>
    %239 = source {handshake.bb = 6 : ui32, handshake.name = "source21"} : <>
    %240 = constant %239 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 9 : i32} : <>, <i32>
    %241 = source {handshake.bb = 6 : ui32, handshake.name = "source22"} : <>
    %242:2 = fork [2] %241 {handshake.bb = 6 : ui32, handshake.name = "fork55"} : <>
    %243 = constant %242#1 {handshake.bb = 6 : ui32, handshake.name = "constant37", value = 1 : i32} : <>, <i32>
    %244:4 = fork [4] %243 {handshake.bb = 6 : ui32, handshake.name = "fork56"} : <i32>
    %245 = source {handshake.bb = 6 : ui32, handshake.name = "source23"} : <>
    %246 = constant %245 {handshake.bb = 6 : ui32, handshake.name = "constant38", value = 2 : i32} : <>, <i32>
    %247 = source {handshake.bb = 6 : ui32, handshake.name = "source24"} : <>
    %248 = andi %222, %223 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i1>
    %249 = constant %247 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %250 = cmpi eq, %248, %249 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i1>
    %251 = shli %221#3, %240 {handshake.bb = 6 : ui32, handshake.name = "shli13"} : <i32>
    %252 = xori %221#2, %251 {handshake.bb = 6 : ui32, handshake.name = "xori20"} : <i32>
    %253 = shrui %252, %246 {handshake.bb = 6 : ui32, handshake.name = "shrui13"} : <i32>
    %254 = shli %219#2, %244#3 {handshake.bb = 6 : ui32, handshake.name = "shli14"} : <i32>
    %255 = addi %253, %254 {handshake.bb = 6 : ui32, handshake.name = "addi15"} : <i32>
    %256:2 = fork [2] %255 {handshake.bb = 6 : ui32, handshake.name = "fork57"} : <i32>
    %257 = shli %256#1, %238 {handshake.bb = 6 : ui32, handshake.name = "shli15"} : <i32>
    %258 = xori %256#0, %257 {handshake.bb = 6 : ui32, handshake.name = "xori21"} : <i32>
    %259 = xori %258, %236 {handshake.bb = 6 : ui32, handshake.name = "xori22"} : <i32>
    %260 = shrui %221#1, %244#2 {handshake.bb = 6 : ui32, handshake.name = "shrui14"} : <i32>
    %261 = xori %260, %234 {handshake.bb = 6 : ui32, handshake.name = "xori23"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 6 : ui32, handshake.name = "fork58"} : <i32>
    %263 = shli %262#1, %230 {handshake.bb = 6 : ui32, handshake.name = "shli20"} : <i32>
    %264 = addi %262#0, %263 {handshake.bb = 6 : ui32, handshake.name = "addi23"} : <i32>
    %265 = addi %264, %219#1 {handshake.bb = 6 : ui32, handshake.name = "addi16"} : <i32>
    %266:2 = fork [2] %265 {handshake.bb = 6 : ui32, handshake.name = "fork59"} : <i32>
    %267 = shrui %266#1, %232 {handshake.bb = 6 : ui32, handshake.name = "shrui15"} : <i32>
    %268 = xori %266#0, %267 {handshake.bb = 6 : ui32, handshake.name = "xori24"} : <i32>
    %269 = select %250[%259, %268] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %270 = addi %219#0, %244#1 {handshake.bb = 6 : ui32, handshake.name = "addi17"} : <i32>
    %271 = addi %224, %244#0 {handshake.bb = 6 : ui32, handshake.name = "addi18"} : <i32>
    %272:2 = fork [2] %271 {handshake.bb = 6 : ui32, handshake.name = "fork60"} : <i32>
    %273 = cmpi ne, %272#1, %227 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %274:5 = fork [5] %273 {handshake.bb = 6 : ui32, handshake.name = "fork61"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %274#4, %270 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink13"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %274#3, %269 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %274#2, %272#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink14"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %274#0, %226#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink15"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %274#1, %result_46 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %275 = mux %index_59 [%falseResult, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_58, %index_59 = control_merge [%falseResult_3, %falseResult_43, %falseResult_57]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_58 {handshake.name = "sink16"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %275, %0#0 : <i32>, <>
  }
}

