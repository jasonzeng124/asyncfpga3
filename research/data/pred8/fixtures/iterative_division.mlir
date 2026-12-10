module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %8 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9:4 = fork [4] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = merge %falseResult_5 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %12:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %12#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %18 = cmpi sgt, %9#3, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = subi %17#1, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %20 = select %18[%9#1, %19] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %22 = cmpi sgt, %11#3, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %23 = subi %17#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %24 = select %22[%11#1, %23] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %26 = cmpi slt, %21#1, %25#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %28 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %29 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %27#5, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %27#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %27#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %31 = mux %38#0 [%falseResult_15, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %38#1 [%29, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33:8 = fork [8] %32 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = mux %38#2 [%falseResult_9, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %38#3 [%falseResult_11, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %38#4 [%falseResult_17, %falseResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %37:18 = fork [18] %36 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_13, %falseResult_27]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %38:5 = fork [5] %index_19 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %58 = subi %31, %37#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %60 = addi %33#7, %43 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %61 = cmpi slt, %59#3, %37#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %63 = subi %59#2, %37#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %65 = addi %33#6, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %66 = cmpi slt, %64#2, %37#14 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %67 = select %62#2[%59#1, %64#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %68 = select %62#1[%60, %65] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %69 = cmpi sge, %59#0, %37#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %70 = andi %69, %66 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %71 = ori %62#0, %70 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %72:4 = fork [4] %71 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %73 = subi %64#0, %37#12 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %74:3 = fork [3] %73 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %75 = addi %33#5, %47 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %76 = cmpi slt, %74#2, %37#11 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %77 = select %72#3[%67, %74#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %78 = select %72#2[%68, %75] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %cs1_5s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %79 = xori %72#1, %cs1_5c {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %80 = andi %79, %76 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %81 = ori %72#0, %80 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %82:4 = fork [4] %81 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %83 = subi %74#0, %37#10 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %85 = addi %33#4, %49 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %86 = cmpi slt, %84#2, %37#9 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %87 = select %82#3[%77, %84#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %88 = select %82#2[%78, %85] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %cs1_4s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %89 = xori %82#1, %cs1_4c {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %90 = andi %89, %86 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %91 = ori %82#0, %90 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %93 = subi %84#0, %37#8 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %95 = addi %33#3, %51 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %96 = cmpi slt, %94#2, %37#7 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %97 = select %92#3[%87, %94#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %98 = select %92#2[%88, %95] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %cs1_3s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %99 = xori %92#1, %cs1_3c {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %100 = andi %99, %96 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %101 = ori %92#0, %100 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %103 = subi %94#0, %37#6 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %105 = addi %33#2, %53 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %106 = cmpi slt, %104#2, %37#5 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %107 = select %102#3[%97, %104#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %108 = select %102#2[%98, %105] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %cs1_2s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %109 = xori %102#1, %cs1_2c {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %110 = andi %109, %106 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %111 = ori %102#0, %110 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %112:4 = fork [4] %111 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %113 = subi %104#0, %37#4 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %114:3 = fork [3] %113 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %115 = addi %33#1, %55 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %116 = cmpi slt, %114#2, %37#3 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %117 = select %112#3[%107, %114#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %118 = select %112#2[%108, %115] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %cs1_1s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %119 = xori %112#1, %cs1_1c {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %120 = andi %119, %116 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %121 = ori %112#0, %120 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %123 = subi %114#0, %37#2 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %125 = addi %33#0, %57 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %126 = cmpi slt, %124#1, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %127 = select %122#3[%117, %124#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %128 = select %122#2[%118, %125] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %cs1_0s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %129 = xori %122#1, %cs1_0c {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %130 = andi %129, %126 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %131 = ori %122#0, %130 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %132:6 = fork [6] %131 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %132#5, %128 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %132#4, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %132#3, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %132#2, %result_18 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %132#1, %127 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink6"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %132#0, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink7"} : <i32>
    %133 = mux %137#0 [%30, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %134:2 = fork [2] %133 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %135 = mux %137#1 [%trueResult_8, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %136 = mux %137#2 [%trueResult_10, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_12, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %137:3 = fork [3] %index_33 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %141 = xori %135, %136 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %cs2_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %142 = cmpi slt, %141, %cs2_1c {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %143 = subi %cs2_0c, %134#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %144 = select %142[%143, %134#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %145 = br %144 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %146 = br %result_32 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <>
    %147 = mux %index_35 [%7, %145] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%trueResult_0, %146]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %147, %0#1 : <i32>, <>
  }
}

