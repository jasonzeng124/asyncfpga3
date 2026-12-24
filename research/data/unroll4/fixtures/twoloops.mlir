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
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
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
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %35 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = addi %36#1, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %38 = shrui %37, %32#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = shli %38, %32#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %40 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %41 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i2>
    %45 = br %36#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %48 = mux %56#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %56#2 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:5 = fork [5] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = mux %56#0 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %53 = mux %56#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = mux %56#4 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %56:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %68 = shli %49#1, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %69 = xori %49#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %70 = addi %69, %51#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %72 = addi %51#3, %60 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %73 = shli %71#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %74 = xori %71#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %75 = addi %74, %72 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %77 = addi %51#2, %65 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %78 = shli %76#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %79 = xori %76#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %80 = addi %79, %77 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %82 = addi %51#1, %67 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %83 = shli %81#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %84 = xori %81#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %85 = addi %84, %82 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %86 = addi %51#0, %58 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %88 = cmpi ne, %87#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %89:6 = fork [6] %88 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %89#5, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %89#4, %87#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %89#0, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_24, %falseResult_25 = cond_br %89#3, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %89#2, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %89#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %90 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %91 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i2>
    %92 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %93 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %94 = constant %93 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %95 = addi %92, %94 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %96 = br %90 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %98 = br %95 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %99 = br %91 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i2>
    %100 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <>
    %101 = mux %106#1 [%23#0, %97#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %106#2 [%trueResult_6, %97#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %106#3 [%23#1, %98] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %106#0 [%trueResult_8, %99] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %105:2 = fork [2] %104 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_10, %100]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %106:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %107:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %108 = constant %107#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %109 = cmpi ne, %105#1, %108 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %110:6 = fork [6] %109 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %110#1, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink8"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %110#2, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink9"} : <i32>
    %111 = constant %107#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %110#5, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink10"} : <i1>
    %112 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %110#0, %105#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink11"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %110#3, %107#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %110#4, %101 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink12"} : <i32>
    %113 = mux %121#1 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %114:2 = fork [2] %113 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %115 = mux %121#2 [%trueResult_36, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %116:2 = fork [2] %115 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %117 = mux %121#3 [%112, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = mux %121#0 [%trueResult_40, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %119:2 = fork [2] %118 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %120 = extui %119#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_56]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %121:4 = fork [4] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %122 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %123 = constant %122 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %124:2 = fork [2] %123 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %125 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %126 = constant %125 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %127 = shli %114#1, %126 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %128 = xori %114#0, %127 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %129 = addi %128, %116#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %130 = addi %116#0, %124#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %131 = addi %117, %124#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %133 = cmpi ne, %132#1, %120 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %134:5 = fork [5] %133 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %134#4, %129 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %134#3, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink13"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %134#2, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink14"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %134#0, %119#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink15"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %134#1, %result_46 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %135 = mux %index_59 [%falseResult, %falseResult_45, %falseResult_49] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %136:2 = fork [2] %135 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %137 = trunci %136#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %138 = constant %139 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_58, %index_59 = control_merge [%falseResult_3, %falseResult_43, %falseResult_57]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %139 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %140 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %141 = andi %137, %138 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %142:2 = fork [2] %141 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %143 = constant %140 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %144 = cmpi ugt, %142#1, %143 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %145:3 = fork [3] %144 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %145#1, %136#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %145#0, %142#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_63 {handshake.name = "sink16"} : <i8>
    %trueResult_64, %falseResult_65 = cond_br %145#2, %result_58 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %146 = merge %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %147 = merge %trueResult_62 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i8>
    %148:3 = fork [3] %147 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %149 = extui %148#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %150 = constant %156 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %151 = trunci %148#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %152 = constant %155#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %result_66, %index_67 = control_merge [%trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_67 {handshake.name = "sink17"} : <i1>
    %153:2 = fork [2] %result_66 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %154 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %155:2 = fork [2] %154 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %156 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %157 = addi %149, %150 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %158 = andi %151, %152 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %159 = constant %155#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %160 = cmpi ult, %157, %159 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %161:5 = fork [5] %160 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %162 = constant %153#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_68, %falseResult_69 = cond_br %161#3, %162 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_69 {handshake.name = "sink18"} : <i1>
    %163 = extui %trueResult_68 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_70, %falseResult_71 = cond_br %161#1, %146 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %161#4, %158 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_74, %falseResult_75 = cond_br %161#2, %153#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_76, %falseResult_77 = cond_br %161#0, %148#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_76 {handshake.name = "sink19"} : <i8>
    %164 = merge %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %165 = merge %falseResult_77 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i8>
    %166 = extui %165 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %167 = merge %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i2>
    %168:2 = fork [2] %167 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %169 = extui %168#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %result_78, %index_79 = control_merge [%falseResult_75]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_79 {handshake.name = "sink20"} : <i1>
    %170:2 = fork [2] %result_78 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %171 = subi %166, %169 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %172 = constant %170#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %173 = br %172 {handshake.bb = 9 : ui32, handshake.name = "br13"} : <i1>
    %174 = extui %173 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %175 = br %164 {handshake.bb = 9 : ui32, handshake.name = "br14"} : <i32>
    %176 = br %168#1 {handshake.bb = 9 : ui32, handshake.name = "br15"} : <i2>
    %177 = br %171 {handshake.bb = 9 : ui32, handshake.name = "br16"} : <i9>
    %178 = br %170#1 {handshake.bb = 9 : ui32, handshake.name = "br17"} : <>
    %179 = mux %186#2 [%174, %trueResult_82] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = mux %186#3 [%175, %trueResult_84] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %181:2 = fork [2] %180 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %182 = mux %186#1 [%176, %trueResult_86] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %183 = mux %186#0 [%177, %trueResult_88] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %184:2 = fork [2] %183 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %185 = extsi %184#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_80, %index_81 = control_merge [%178, %trueResult_90]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %186:4 = fork [4] %index_81 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %187 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %188 = constant %187 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %189:4 = fork [4] %188 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %190 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %191 = constant %190 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %192 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %193 = constant %192 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %194:4 = fork [4] %193 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %195 = shrui %181#1, %194#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %196 = xori %181#0, %195 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %197 = addi %196, %189#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %199 = shrui %198#1, %194#2 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %200 = xori %198#0, %199 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %201 = addi %200, %189#2 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %203 = shrui %202#1, %194#1 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %204 = xori %202#0, %203 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %205 = addi %204, %189#1 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %207 = shrui %206#1, %194#0 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %208 = xori %206#0, %207 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %209 = addi %208, %189#0 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %210 = addi %179, %191 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %212 = cmpi ne, %211#1, %185 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %213:5 = fork [5] %212 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %213#4, %211#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink21"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %213#3, %209 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %214:2 = fork [2] %falseResult_85 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %trueResult_86, %falseResult_87 = cond_br %213#1, %182 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %trueResult_88, %falseResult_89 = cond_br %213#0, %184#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_89 {handshake.name = "sink22"} : <i9>
    %trueResult_90, %falseResult_91 = cond_br %213#2, %result_80 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %215 = mux %219#1 [%163, %214#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %216 = mux %219#2 [%trueResult_70, %214#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = mux %219#0 [%trueResult_72, %falseResult_87] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %218:2 = fork [2] %217 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_92, %index_93 = control_merge [%trueResult_74, %falseResult_91]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %219:3 = fork [3] %index_93 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %220:3 = fork [3] %result_92 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %221 = constant %220#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %222 = cmpi ne, %218#1, %221 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %223:5 = fork [5] %222 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %223#1, %216 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_95 {handshake.name = "sink23"} : <i32>
    %224 = constant %220#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_96, %falseResult_97 = cond_br %223#4, %224 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_97 {handshake.name = "sink24"} : <i1>
    %225 = extui %trueResult_96 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_98, %falseResult_99 = cond_br %223#0, %218#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_99 {handshake.name = "sink25"} : <i2>
    %trueResult_100, %falseResult_101 = cond_br %223#2, %220#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_102, %falseResult_103 = cond_br %223#3, %215 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink26"} : <i32>
    %226 = mux %232#1 [%trueResult_94, %trueResult_106] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %227:2 = fork [2] %226 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %228 = mux %232#2 [%225, %trueResult_108] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %229 = mux %232#0 [%trueResult_98, %trueResult_110] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %230:2 = fork [2] %229 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %231 = extui %230#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_104, %index_105 = control_merge [%trueResult_100, %trueResult_112]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %232:3 = fork [3] %index_105 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %233 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %234 = constant %233 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %235 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %236 = constant %235 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %237 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %238 = constant %237 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %239 = shrui %227#1, %238 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %240 = xori %227#0, %239 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %241 = addi %240, %234 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %242 = addi %228, %236 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %244 = cmpi ne, %243#1, %231 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %245:4 = fork [4] %244 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_106, %falseResult_107 = cond_br %245#3, %241 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %245#2, %243#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_109 {handshake.name = "sink27"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %245#0, %230#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_111 {handshake.name = "sink28"} : <i2>
    %trueResult_112, %falseResult_113 = cond_br %245#1, %result_104 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %246 = mux %index_115 [%falseResult_61, %falseResult_103, %falseResult_107] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_114, %index_115 = control_merge [%falseResult_65, %falseResult_101, %falseResult_113]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_114 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %246, %0#0 : <i32>, <>
  }
}

