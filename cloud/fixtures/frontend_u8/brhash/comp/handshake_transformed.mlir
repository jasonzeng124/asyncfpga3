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
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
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
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %35 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = addi %36#1, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %38 = shrui %37, %32#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = shli %38, %32#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %40 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %41 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %43 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i3>
    %45 = br %36#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %48 = mux %58#1 [%42, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:10 = fork [10] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %58#2 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %53 = constant %85#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %54 = mux %58#0 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %55 = mux %58#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = mux %58#4 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 4 : i32} : <>, <i32>
    %65:9 = fork [9] %64 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 13 : i32} : <>, <i32>
    %68:8 = fork [8] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = -306674912 : i32} : <>, <i32>
    %71:8 = fork [8] %70 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 625341585 : i32} : <>, <i32>
    %74:8 = fork [8] %73 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 5 : i32} : <>, <i32>
    %77:9 = fork [9] %76 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 2 : i32} : <>, <i32>
    %80:9 = fork [9] %79 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 9 : i32} : <>, <i32>
    %83:8 = fork [8] %82 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %85:9 = fork [9] %84 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <>
    %86 = constant %85#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 1 : i32} : <>, <i32>
    %87:17 = fork [17] %86 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source15"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = 3 : i32} : <>, <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source16"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant33", value = 7 : i32} : <>, <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source17"} : <>
    %93:8 = fork [8] %92 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <>
    %94 = andi %52, %53 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %95 = constant %93#0 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %96 = cmpi eq, %94, %95 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i1>
    %97 = shli %51#3, %83#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %98 = xori %51#2, %97 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %99 = shrui %98, %80#8 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %100 = shli %49#9, %87#16 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %101 = addi %99, %100 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %103 = shli %102#1, %77#8 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %104 = xori %102#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %105 = xori %104, %74#7 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %106 = shrui %51#1, %87#15 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %107 = xori %106, %71#7 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %109 = shli %108#1, %65#8 {handshake.bb = 3 : ui32, handshake.name = "shli28"} : <i32>
    %110 = addi %108#0, %109 {handshake.bb = 3 : ui32, handshake.name = "addi31"} : <i32>
    %111 = addi %110, %49#8 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %113 = shrui %112#1, %68#7 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %114 = xori %112#0, %113 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %115 = select %96[%105, %114] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %116:4 = fork [4] %115 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %117 = trunci %116#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %118 = constant %85#1 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %119 = addi %49#7, %87#14 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %121 = andi %117, %118 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %122 = constant %93#1 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %123 = cmpi eq, %121, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %124 = shli %116#3, %83#6 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %125 = xori %116#2, %124 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %126 = shrui %125, %80#7 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %127 = shli %120#1, %87#13 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %128 = addi %126, %127 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %130 = shli %129#1, %77#7 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %131 = xori %129#0, %130 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %132 = xori %131, %74#6 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %133 = shrui %116#1, %87#12 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %134 = xori %133, %71#6 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %136 = shli %135#1, %65#7 {handshake.bb = 3 : ui32, handshake.name = "shli29"} : <i32>
    %137 = addi %135#0, %136 {handshake.bb = 3 : ui32, handshake.name = "addi32"} : <i32>
    %138 = addi %137, %120#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %140 = shrui %139#1, %68#6 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %141 = xori %139#0, %140 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %142 = select %123[%132, %141] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %143:4 = fork [4] %142 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %144 = trunci %143#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %145 = constant %85#2 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %146 = addi %49#6, %80#6 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %148 = andi %144, %145 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %149 = constant %93#2 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %150 = cmpi eq, %148, %149 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i1>
    %151 = shli %143#3, %83#5 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %152 = xori %143#2, %151 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %153 = shrui %152, %80#5 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %154 = shli %147#1, %87#11 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %155 = addi %153, %154 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %157 = shli %156#1, %77#6 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %158 = xori %156#0, %157 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %159 = xori %158, %74#5 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %160 = shrui %143#1, %87#10 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %161 = xori %160, %71#5 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %163 = shli %162#1, %65#6 {handshake.bb = 3 : ui32, handshake.name = "shli30"} : <i32>
    %164 = addi %162#0, %163 {handshake.bb = 3 : ui32, handshake.name = "addi33"} : <i32>
    %165 = addi %164, %147#0 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %167 = shrui %166#1, %68#5 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %168 = xori %166#0, %167 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %169 = select %150[%159, %168] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %170:4 = fork [4] %169 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %172 = constant %85#3 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %173 = addi %49#5, %89 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %175 = andi %171, %172 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i1>
    %176 = constant %93#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %177 = cmpi eq, %175, %176 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i1>
    %178 = shli %170#3, %83#4 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %179 = xori %170#2, %178 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %180 = shrui %179, %80#4 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %181 = shli %174#1, %87#9 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %182 = addi %180, %181 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 3 : ui32, handshake.name = "fork41"} : <i32>
    %184 = shli %183#1, %77#5 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %185 = xori %183#0, %184 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %186 = xori %185, %74#4 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %187 = shrui %170#1, %87#8 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %188 = xori %187, %71#4 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 3 : ui32, handshake.name = "fork42"} : <i32>
    %190 = shli %189#1, %65#5 {handshake.bb = 3 : ui32, handshake.name = "shli31"} : <i32>
    %191 = addi %189#0, %190 {handshake.bb = 3 : ui32, handshake.name = "addi34"} : <i32>
    %192 = addi %191, %174#0 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %193:2 = fork [2] %192 {handshake.bb = 3 : ui32, handshake.name = "fork43"} : <i32>
    %194 = shrui %193#1, %68#4 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %195 = xori %193#0, %194 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %196 = select %177[%186, %195] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %197:4 = fork [4] %196 {handshake.bb = 3 : ui32, handshake.name = "fork44"} : <i32>
    %198 = trunci %197#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %199 = constant %85#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %200 = addi %49#4, %65#4 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 3 : ui32, handshake.name = "fork45"} : <i32>
    %202 = andi %198, %199 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i1>
    %203 = constant %93#4 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = false} : <>, <i1>
    %204 = cmpi eq, %202, %203 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i1>
    %205 = shli %197#3, %83#3 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %206 = xori %197#2, %205 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %207 = shrui %206, %80#3 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %208 = shli %201#1, %87#7 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %209 = addi %207, %208 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %210:2 = fork [2] %209 {handshake.bb = 3 : ui32, handshake.name = "fork46"} : <i32>
    %211 = shli %210#1, %77#4 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %212 = xori %210#0, %211 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %213 = xori %212, %74#3 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %214 = shrui %197#1, %87#6 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %215 = xori %214, %71#3 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %216:2 = fork [2] %215 {handshake.bb = 3 : ui32, handshake.name = "fork47"} : <i32>
    %217 = shli %216#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "shli32"} : <i32>
    %218 = addi %216#0, %217 {handshake.bb = 3 : ui32, handshake.name = "addi35"} : <i32>
    %219 = addi %218, %201#0 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 3 : ui32, handshake.name = "fork48"} : <i32>
    %221 = shrui %220#1, %68#3 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %222 = xori %220#0, %221 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %223 = select %204[%213, %222] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %224:4 = fork [4] %223 {handshake.bb = 3 : ui32, handshake.name = "fork49"} : <i32>
    %225 = trunci %224#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %226 = constant %85#5 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %227 = addi %49#3, %77#3 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 3 : ui32, handshake.name = "fork50"} : <i32>
    %229 = andi %225, %226 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %230 = constant %93#5 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %231 = cmpi eq, %229, %230 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i1>
    %232 = shli %224#3, %83#2 {handshake.bb = 3 : ui32, handshake.name = "shli16"} : <i32>
    %233 = xori %224#2, %232 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %234 = shrui %233, %80#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %235 = shli %228#1, %87#5 {handshake.bb = 3 : ui32, handshake.name = "shli17"} : <i32>
    %236 = addi %234, %235 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 3 : ui32, handshake.name = "fork51"} : <i32>
    %238 = shli %237#1, %77#2 {handshake.bb = 3 : ui32, handshake.name = "shli18"} : <i32>
    %239 = xori %237#0, %238 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %240 = xori %239, %74#2 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %241 = shrui %224#1, %87#4 {handshake.bb = 3 : ui32, handshake.name = "shrui17"} : <i32>
    %242 = xori %241, %71#2 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 3 : ui32, handshake.name = "fork52"} : <i32>
    %244 = shli %243#1, %65#2 {handshake.bb = 3 : ui32, handshake.name = "shli33"} : <i32>
    %245 = addi %243#0, %244 {handshake.bb = 3 : ui32, handshake.name = "addi36"} : <i32>
    %246 = addi %245, %228#0 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 3 : ui32, handshake.name = "fork53"} : <i32>
    %248 = shrui %247#1, %68#2 {handshake.bb = 3 : ui32, handshake.name = "shrui18"} : <i32>
    %249 = xori %247#0, %248 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %250 = select %231[%240, %249] {handshake.bb = 3 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %251:4 = fork [4] %250 {handshake.bb = 3 : ui32, handshake.name = "fork54"} : <i32>
    %252 = trunci %251#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %253 = constant %85#6 {handshake.bb = 3 : ui32, handshake.name = "constant46", value = true} : <>, <i1>
    %254 = addi %49#2, %62 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i32>
    %255:2 = fork [2] %254 {handshake.bb = 3 : ui32, handshake.name = "fork55"} : <i32>
    %256 = andi %252, %253 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %257 = constant %93#6 {handshake.bb = 3 : ui32, handshake.name = "constant47", value = false} : <>, <i1>
    %258 = cmpi eq, %256, %257 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i1>
    %259 = shli %251#3, %83#1 {handshake.bb = 3 : ui32, handshake.name = "shli19"} : <i32>
    %260 = xori %251#2, %259 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %261 = shrui %260, %80#1 {handshake.bb = 3 : ui32, handshake.name = "shrui19"} : <i32>
    %262 = shli %255#1, %87#3 {handshake.bb = 3 : ui32, handshake.name = "shli20"} : <i32>
    %263 = addi %261, %262 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i32>
    %264:2 = fork [2] %263 {handshake.bb = 3 : ui32, handshake.name = "fork56"} : <i32>
    %265 = shli %264#1, %77#1 {handshake.bb = 3 : ui32, handshake.name = "shli21"} : <i32>
    %266 = xori %264#0, %265 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %267 = xori %266, %74#1 {handshake.bb = 3 : ui32, handshake.name = "xori32"} : <i32>
    %268 = shrui %251#1, %87#2 {handshake.bb = 3 : ui32, handshake.name = "shrui20"} : <i32>
    %269 = xori %268, %71#1 {handshake.bb = 3 : ui32, handshake.name = "xori33"} : <i32>
    %270:2 = fork [2] %269 {handshake.bb = 3 : ui32, handshake.name = "fork57"} : <i32>
    %271 = shli %270#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shli34"} : <i32>
    %272 = addi %270#0, %271 {handshake.bb = 3 : ui32, handshake.name = "addi37"} : <i32>
    %273 = addi %272, %255#0 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i32>
    %274:2 = fork [2] %273 {handshake.bb = 3 : ui32, handshake.name = "fork58"} : <i32>
    %275 = shrui %274#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shrui21"} : <i32>
    %276 = xori %274#0, %275 {handshake.bb = 3 : ui32, handshake.name = "xori34"} : <i32>
    %277 = select %258[%267, %276] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %278:4 = fork [4] %277 {handshake.bb = 3 : ui32, handshake.name = "fork59"} : <i32>
    %279 = trunci %278#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %280 = constant %85#7 {handshake.bb = 3 : ui32, handshake.name = "constant48", value = true} : <>, <i1>
    %281 = addi %49#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i32>
    %282:2 = fork [2] %281 {handshake.bb = 3 : ui32, handshake.name = "fork60"} : <i32>
    %283 = andi %279, %280 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %284 = constant %93#7 {handshake.bb = 3 : ui32, handshake.name = "constant49", value = false} : <>, <i1>
    %285 = cmpi eq, %283, %284 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i1>
    %286 = shli %278#3, %83#0 {handshake.bb = 3 : ui32, handshake.name = "shli22"} : <i32>
    %287 = xori %278#2, %286 {handshake.bb = 3 : ui32, handshake.name = "xori35"} : <i32>
    %288 = shrui %287, %80#0 {handshake.bb = 3 : ui32, handshake.name = "shrui22"} : <i32>
    %289 = shli %282#1, %87#1 {handshake.bb = 3 : ui32, handshake.name = "shli23"} : <i32>
    %290 = addi %288, %289 {handshake.bb = 3 : ui32, handshake.name = "addi23"} : <i32>
    %291:2 = fork [2] %290 {handshake.bb = 3 : ui32, handshake.name = "fork61"} : <i32>
    %292 = shli %291#1, %77#0 {handshake.bb = 3 : ui32, handshake.name = "shli24"} : <i32>
    %293 = xori %291#0, %292 {handshake.bb = 3 : ui32, handshake.name = "xori36"} : <i32>
    %294 = xori %293, %74#0 {handshake.bb = 3 : ui32, handshake.name = "xori37"} : <i32>
    %295 = shrui %278#1, %87#0 {handshake.bb = 3 : ui32, handshake.name = "shrui23"} : <i32>
    %296 = xori %295, %71#0 {handshake.bb = 3 : ui32, handshake.name = "xori38"} : <i32>
    %297:2 = fork [2] %296 {handshake.bb = 3 : ui32, handshake.name = "fork62"} : <i32>
    %298 = shli %297#1, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shli35"} : <i32>
    %299 = addi %297#0, %298 {handshake.bb = 3 : ui32, handshake.name = "addi38"} : <i32>
    %300 = addi %299, %282#0 {handshake.bb = 3 : ui32, handshake.name = "addi24"} : <i32>
    %301:2 = fork [2] %300 {handshake.bb = 3 : ui32, handshake.name = "fork63"} : <i32>
    %302 = shrui %301#1, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shrui24"} : <i32>
    %303 = xori %301#0, %302 {handshake.bb = 3 : ui32, handshake.name = "xori39"} : <i32>
    %304 = select %285[%294, %303] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %305 = addi %49#0, %60 {handshake.bb = 3 : ui32, handshake.name = "addi25"} : <i32>
    %306:2 = fork [2] %305 {handshake.bb = 3 : ui32, handshake.name = "fork64"} : <i32>
    %307 = cmpi ne, %306#1, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i32>
    %308:6 = fork [6] %307 {handshake.bb = 3 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %308#5, %306#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %308#4, %304 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %308#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %308#3, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %308#2, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %308#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %309 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %310 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i3>
    %311 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %312 = source {handshake.bb = 4 : ui32, handshake.name = "source18"} : <>
    %313 = constant %312 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = 8 : i32} : <>, <i32>
    %314 = addi %311, %313 {handshake.bb = 4 : ui32, handshake.name = "addi26"} : <i32>
    %315 = br %309 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %316:2 = fork [2] %315 {handshake.bb = 4 : ui32, handshake.name = "fork66"} : <i32>
    %317 = br %314 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %318 = br %310 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i3>
    %319 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <>
    %320 = mux %325#1 [%23#0, %316#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %321 = mux %325#2 [%23#1, %317] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %322 = mux %325#3 [%trueResult_6, %316#0] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %323 = mux %325#0 [%trueResult_8, %318] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %324:2 = fork [2] %323 {handshake.bb = 5 : ui32, handshake.name = "fork67"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_10, %319]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %325:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork68"} : <i1>
    %326:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork69"} : <>
    %327 = constant %326#0 {handshake.bb = 5 : ui32, handshake.name = "constant50", value = 0 : i3} : <>, <i3>
    %328 = cmpi ne, %324#1, %327 {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i3>
    %329:6 = fork [6] %328 {handshake.bb = 5 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %329#1, %321 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink8"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %329#2, %322 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink9"} : <i32>
    %330 = constant %326#1 {handshake.bb = 5 : ui32, handshake.name = "constant51", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %329#5, %330 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink10"} : <i1>
    %331 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %329#0, %324#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink11"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %329#3, %326#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %329#4, %320 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink12"} : <i32>
    %332 = mux %342#1 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %333:3 = fork [3] %332 {handshake.bb = 6 : ui32, handshake.name = "fork71"} : <i32>
    %334 = mux %342#2 [%trueResult_36, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %335:4 = fork [4] %334 {handshake.bb = 6 : ui32, handshake.name = "fork72"} : <i32>
    %336 = trunci %335#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i1>
    %337 = constant %358#0 {handshake.bb = 6 : ui32, handshake.name = "constant52", value = true} : <>, <i1>
    %338 = mux %342#3 [%331, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %339 = mux %342#0 [%trueResult_40, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %340:2 = fork [2] %339 {handshake.bb = 6 : ui32, handshake.name = "fork73"} : <i3>
    %341 = extui %340#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_56]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %342:4 = fork [4] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork74"} : <i1>
    %343 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %344 = constant %343 {handshake.bb = 6 : ui32, handshake.name = "constant37", value = 4 : i32} : <>, <i32>
    %345 = source {handshake.bb = 6 : ui32, handshake.name = "source20"} : <>
    %346 = constant %345 {handshake.bb = 6 : ui32, handshake.name = "constant38", value = 13 : i32} : <>, <i32>
    %347 = source {handshake.bb = 6 : ui32, handshake.name = "source21"} : <>
    %348 = constant %347 {handshake.bb = 6 : ui32, handshake.name = "constant39", value = -306674912 : i32} : <>, <i32>
    %349 = source {handshake.bb = 6 : ui32, handshake.name = "source22"} : <>
    %350 = constant %349 {handshake.bb = 6 : ui32, handshake.name = "constant40", value = 625341585 : i32} : <>, <i32>
    %351 = source {handshake.bb = 6 : ui32, handshake.name = "source23"} : <>
    %352 = constant %351 {handshake.bb = 6 : ui32, handshake.name = "constant41", value = 5 : i32} : <>, <i32>
    %353 = source {handshake.bb = 6 : ui32, handshake.name = "source24"} : <>
    %354 = constant %353 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = 2 : i32} : <>, <i32>
    %355 = source {handshake.bb = 6 : ui32, handshake.name = "source25"} : <>
    %356 = constant %355 {handshake.bb = 6 : ui32, handshake.name = "constant43", value = 9 : i32} : <>, <i32>
    %357 = source {handshake.bb = 6 : ui32, handshake.name = "source26"} : <>
    %358:2 = fork [2] %357 {handshake.bb = 6 : ui32, handshake.name = "fork75"} : <>
    %359 = constant %358#1 {handshake.bb = 6 : ui32, handshake.name = "constant44", value = 1 : i32} : <>, <i32>
    %360:4 = fork [4] %359 {handshake.bb = 6 : ui32, handshake.name = "fork76"} : <i32>
    %361 = source {handshake.bb = 6 : ui32, handshake.name = "source27"} : <>
    %362 = andi %336, %337 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i1>
    %363 = constant %361 {handshake.bb = 6 : ui32, handshake.name = "constant53", value = false} : <>, <i1>
    %364 = cmpi eq, %362, %363 {handshake.bb = 6 : ui32, handshake.name = "cmpi12"} : <i1>
    %365 = shli %335#3, %356 {handshake.bb = 6 : ui32, handshake.name = "shli25"} : <i32>
    %366 = xori %335#2, %365 {handshake.bb = 6 : ui32, handshake.name = "xori40"} : <i32>
    %367 = shrui %366, %354 {handshake.bb = 6 : ui32, handshake.name = "shrui25"} : <i32>
    %368 = shli %333#2, %360#3 {handshake.bb = 6 : ui32, handshake.name = "shli26"} : <i32>
    %369 = addi %367, %368 {handshake.bb = 6 : ui32, handshake.name = "addi27"} : <i32>
    %370:2 = fork [2] %369 {handshake.bb = 6 : ui32, handshake.name = "fork77"} : <i32>
    %371 = shli %370#1, %352 {handshake.bb = 6 : ui32, handshake.name = "shli27"} : <i32>
    %372 = xori %370#0, %371 {handshake.bb = 6 : ui32, handshake.name = "xori41"} : <i32>
    %373 = xori %372, %350 {handshake.bb = 6 : ui32, handshake.name = "xori42"} : <i32>
    %374 = shrui %335#1, %360#2 {handshake.bb = 6 : ui32, handshake.name = "shrui26"} : <i32>
    %375 = xori %374, %348 {handshake.bb = 6 : ui32, handshake.name = "xori43"} : <i32>
    %376:2 = fork [2] %375 {handshake.bb = 6 : ui32, handshake.name = "fork78"} : <i32>
    %377 = shli %376#1, %344 {handshake.bb = 6 : ui32, handshake.name = "shli36"} : <i32>
    %378 = addi %376#0, %377 {handshake.bb = 6 : ui32, handshake.name = "addi39"} : <i32>
    %379 = addi %378, %333#1 {handshake.bb = 6 : ui32, handshake.name = "addi28"} : <i32>
    %380:2 = fork [2] %379 {handshake.bb = 6 : ui32, handshake.name = "fork79"} : <i32>
    %381 = shrui %380#1, %346 {handshake.bb = 6 : ui32, handshake.name = "shrui27"} : <i32>
    %382 = xori %380#0, %381 {handshake.bb = 6 : ui32, handshake.name = "xori44"} : <i32>
    %383 = select %364[%373, %382] {handshake.bb = 6 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %384 = addi %333#0, %360#1 {handshake.bb = 6 : ui32, handshake.name = "addi29"} : <i32>
    %385 = addi %338, %360#0 {handshake.bb = 6 : ui32, handshake.name = "addi30"} : <i32>
    %386:2 = fork [2] %385 {handshake.bb = 6 : ui32, handshake.name = "fork80"} : <i32>
    %387 = cmpi ne, %386#1, %341 {handshake.bb = 6 : ui32, handshake.name = "cmpi13"} : <i32>
    %388:5 = fork [5] %387 {handshake.bb = 6 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %388#4, %384 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink13"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %388#3, %383 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %388#2, %386#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink14"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %388#0, %340#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink15"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %388#1, %result_46 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %389 = mux %index_59 [%falseResult, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_58, %index_59 = control_merge [%falseResult_3, %falseResult_43, %falseResult_57]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_58 {handshake.name = "sink16"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %389, %0#0 : <i32>, <>
  }
}

