module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %7 = addi %2#1, %4 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = cmpi sgt, %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %9:4 = fork [4] %8 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %9#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %9#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %9#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %9#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %10 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %11 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i64>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %13 = merge %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "merge2"} : <i32>
    %result, %index = control_merge [%trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink0"} : <i1>
    %14:4 = fork [4] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = extsi %10 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %16 = addi %15, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %17 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %18 = br %17 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i1>
    %19 = extui %18 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %20 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %21 = br %20 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i23>
    %22 = extsi %21 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %23 = extui %22 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %25 = br %16 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i64>
    %26 = constant %14#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %27 = br %26 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i18>
    %28 = extsi %27 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %29 = extui %28 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %30 = br %12#0 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i64>
    %31 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i32>
    %32 = br %14#3 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %33 = merge %falseResult_35 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i64>
    %34 = merge %falseResult_37 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %35 = merge %falseResult_39 {handshake.bb = 2 : ui32, handshake.name = "merge5"} : <i64>
    %36 = merge %falseResult_29 {handshake.bb = 2 : ui32, handshake.name = "merge6"} : <i64>
    %37 = merge %falseResult_41 {handshake.bb = 2 : ui32, handshake.name = "merge7"} : <i8>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %39 = trunci %38#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %40 = merge %falseResult_31 {handshake.bb = 2 : ui32, handshake.name = "merge8"} : <i64>
    %41 = merge %falseResult_43 {handshake.bb = 2 : ui32, handshake.name = "merge9"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink1"} : <i1>
    %42:2 = fork [2] %result_6 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %45 = cmpi ult, %38#1, %44 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %46:9 = fork [9] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %46#0, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_9 {handshake.name = "sink2"} : <i7>
    %trueResult_10, %falseResult_11 = cond_br %46#1, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink3"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %46#2, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_13 {handshake.name = "sink4"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %46#3, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %46#4, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink6"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %46#5, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_19 {handshake.name = "sink7"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %46#6, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink8"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %46#7, %42#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %47 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %46#8, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_24 {handshake.name = "sink9"} : <i1>
    %48 = extui %falseResult_25 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %49 = mux %62#0 [%19, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %51 = extui %50#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %52 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %53 = extui %50#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %55 = mux %62#1 [%24#0, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %56 = mux %62#2 [%25, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %57 = mux %62#3 [%29, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %62#4 [%24#1, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %59 = mux %62#5 [%30, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %60 = mux %62#6 [%31, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %result_26, %index_27 = control_merge [%32, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:7 = fork [7] %index_27 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %74 = addi %61#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %75 = muli %54#1, %74 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %76 = subi %68, %75 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %78 = extsi %77#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %79 = addi %56, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %81 = muli %58, %78 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %82 = addi %81, %80#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %84 = shli %83#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %85 = shli %83#0, %73 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %86 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %88 = divsi %77#0, %57 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %89 = extsi %88 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %90 = addi %80#1, %89 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %92 = muli %91#1, %87#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %94 = muli %55, %93#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %95 = cmpi slt, %93#0, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %96:8 = fork [8] %95 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %97 = addi %51, %52 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %98 = trunci %91#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_28, %falseResult_29 = cond_br %96#7, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %trueResult_30, %falseResult_31 = cond_br %96#6, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_32, %falseResult_33 = cond_br %96#5, %result_26 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %96#4, %87#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink10"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %96#3, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink11"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %96#2, %80#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_38 {handshake.name = "sink12"} : <i64>
    %trueResult_40, %falseResult_41 = cond_br %96#0, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_40 {handshake.name = "sink13"} : <i8>
    %trueResult_42, %falseResult_43 = cond_br %96#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink14"} : <i32>
    %99 = merge %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i64>
    %100 = merge %trueResult_30 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i64>
    %result_44, %index_45 = control_merge [%trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink15"} : <i1>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %104 = constant %103 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %105 = muli %99, %100 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %106 = subi %104, %105 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %107:2 = fork [2] %106 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %108 = shrui %107#1, %102 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %109 = xori %108, %107#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %110 = trunci %109 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %111 = br %110 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %112 = br %result_44 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %113 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %114 = merge %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %116 = merge %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %result_46, %index_47 = control_merge [%falseResult_5]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_47 {handshake.name = "sink16"} : <i1>
    %118:3 = fork [3] %result_46 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %121 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %122 = constant %121 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %123:2 = fork [2] %122 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %124 = cmpi eq, %117#1, %123#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %125 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %126 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %127 = select %124[%125, %126] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %128 = trunci %115#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %129 = subi %123#0, %128 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %130 = br %127 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i10>
    %131 = extui %130 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %132 = constant %118#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %133 = br %132 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <i1>
    %134 = extui %133 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %135 = constant %118#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %136 = br %135 {handshake.bb = 5 : ui32, handshake.name = "br17"} : <i1>
    %137 = extui %136 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %138 = br %113 {handshake.bb = 5 : ui32, handshake.name = "br18"} : <i32>
    %139 = br %115#0 {handshake.bb = 5 : ui32, handshake.name = "br19"} : <i64>
    %140 = br %117#0 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %141 = br %129 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %142 = br %118#2 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <>
    %143 = mux %155#1 [%131, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %144 = mux %155#0 [%134, %trueResult_118] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %146 = extui %145#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %147:2 = fork [2] %146 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %148 = mux %155#2 [%137, %trueResult_120] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %149 = mux %155#3 [%138, %trueResult_122] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %155#4 [%139, %trueResult_124] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %151 = mux %155#5 [%140, %trueResult_126] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %152:2 = fork [2] %151 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %153 = mux %155#6 [%141, %trueResult_128] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %154:2 = fork [2] %153 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_48, %index_49 = control_merge [%142, %trueResult_130]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %155:7 = fork [7] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %156 = divsi %154#1, %147#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %157 = extsi %156 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %158 = muli %148, %157 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %159 = cmpi eq, %147#1, %152#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %160:8 = fork [8] %159 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %160#7, %149 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %160#6, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %trueResult_54, %falseResult_55 = cond_br %160#5, %152#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %161 = trunci %trueResult_54 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %trueResult_56, %falseResult_57 = cond_br %160#4, %154#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %160#3, %143 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_60, %falseResult_61 = cond_br %160#0, %145#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %trueResult_62, %falseResult_63 = cond_br %160#2, %158 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %trueResult_64, %falseResult_65 = cond_br %160#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %162 = merge %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %164 = merge %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i64>
    %165 = merge %161 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i7>
    %166 = merge %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %167 = merge %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i64>
    %168 = merge %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i7>
    %169 = merge %trueResult_62 {handshake.bb = 7 : ui32, handshake.name = "merge21"} : <i64>
    %result_66, %index_67 = control_merge [%trueResult_64]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_67 {handshake.name = "sink17"} : <i1>
    %170:4 = fork [4] %result_66 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %171 = constant %170#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %172 = cmpi sgt, %163#1, %171 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %173:10 = fork [10] %172 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %174 = constant %170#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_68, %falseResult_69 = cond_br %173#2, %174 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %175 = extsi %falseResult_69 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %176 = extsi %trueResult_68 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %177 = extui %175 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %178 = extui %176 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %179 = constant %170#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_70, %falseResult_71 = cond_br %173#3, %179 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_71 {handshake.name = "sink18"} : <i1>
    %180 = extui %trueResult_70 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_72, %falseResult_73 = cond_br %173#9, %163#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %173#8, %164 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %173#0, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_78, %falseResult_79 = cond_br %173#7, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %173#6, %167 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %173#1, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_84, %falseResult_85 = cond_br %173#5, %169 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_86, %falseResult_87 = cond_br %173#4, %170#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %181 = merge %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i32>
    %182 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i64>
    %183 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i32>
    %184:2 = fork [2] %183 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %185 = merge %falseResult_57 {handshake.bb = 8 : ui32, handshake.name = "merge25"} : <i32>
    %186 = merge %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "merge26"} : <i64>
    %187 = merge %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "merge27"} : <i7>
    %188:2 = fork [2] %187 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %189 = extui %188#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %190 = merge %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "merge28"} : <i64>
    %191:2 = fork [2] %190 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %result_88, %index_89 = control_merge [%falseResult_65]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_89 {handshake.name = "sink19"} : <i1>
    %192 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %193 = constant %192 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %194 = trunci %191#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %195 = subi %193, %194 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %196 = subi %189, %184#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %197 = divsi %195, %196 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %198 = br %197 {handshake.bb = 8 : ui32, handshake.name = "br23"} : <i32>
    %199 = extsi %198 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %200 = br %181 {handshake.bb = 8 : ui32, handshake.name = "br24"} : <i32>
    %201 = br %182 {handshake.bb = 8 : ui32, handshake.name = "br25"} : <i64>
    %202 = br %184#0 {handshake.bb = 8 : ui32, handshake.name = "br26"} : <i32>
    %203 = br %185 {handshake.bb = 8 : ui32, handshake.name = "br27"} : <i32>
    %204 = br %186 {handshake.bb = 8 : ui32, handshake.name = "br28"} : <i64>
    %205 = br %188#0 {handshake.bb = 8 : ui32, handshake.name = "br29"} : <i7>
    %206 = br %191#0 {handshake.bb = 8 : ui32, handshake.name = "br30"} : <i64>
    %207 = br %result_88 {handshake.bb = 8 : ui32, handshake.name = "br31"} : <>
    %208 = mux %221#2 [%178, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %209 = mux %221#3 [%180, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %210:2 = fork [2] %209 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %211 = mux %221#4 [%trueResult_72, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %212:2 = fork [2] %211 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %213 = mux %221#5 [%trueResult_74, %trueResult_98] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %214 = mux %221#0 [%trueResult_76, %trueResult_100] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %215:2 = fork [2] %214 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %216 = extui %215#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %217 = mux %221#6 [%trueResult_78, %trueResult_102] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %218 = mux %221#7 [%trueResult_80, %trueResult_104] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %219 = mux %221#1 [%trueResult_82, %trueResult_106] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %220 = mux %221#8 [%trueResult_84, %trueResult_108] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_90, %index_91 = control_merge [%trueResult_86, %trueResult_110]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %221:9 = fork [9] %index_91 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %222 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %223 = constant %222 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %224 = addi %210#1, %216 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %225 = extsi %224 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %226 = addi %208, %225 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %227 = addi %210#0, %223 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %229 = cmpi slt, %228#1, %212#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %230:10 = fork [10] %229 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_92, %falseResult_93 = cond_br %230#9, %226 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_94, %falseResult_95 = cond_br %230#8, %228#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_95 {handshake.name = "sink20"} : <i32>
    %trueResult_96, %falseResult_97 = cond_br %230#7, %212#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %230#6, %213 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %trueResult_100, %falseResult_101 = cond_br %230#0, %215#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %trueResult_102, %falseResult_103 = cond_br %230#5, %217 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %230#4, %218 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %230#1, %219 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %trueResult_108, %falseResult_109 = cond_br %230#3, %220 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %trueResult_110, %falseResult_111 = cond_br %230#2, %result_90 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %231 = mux %241#2 [%177, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %232 = mux %241#3 [%falseResult_73, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = mux %241#4 [%falseResult_75, %falseResult_99] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %234:4 = fork [4] %233 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %235 = mux %241#0 [%falseResult_77, %falseResult_101] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %236 = mux %241#5 [%falseResult_79, %falseResult_103] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %237 = mux %241#6 [%falseResult_81, %falseResult_105] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %238 = mux %241#1 [%falseResult_83, %falseResult_107] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %239 = mux %241#7 [%falseResult_85, %falseResult_109] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %240:2 = fork [2] %239 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_112, %index_113 = control_merge [%falseResult_87, %falseResult_111]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %241:8 = fork [8] %index_113 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %242 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %243 = constant %242 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %244 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %245 = constant %244 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %246 = addi %234#3, %245 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %247 = muli %246, %234#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %248 = subi %243, %234#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %249 = shli %247, %248 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %250 = muli %240#1, %249 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %251 = addi %231, %250 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %252 = br %251 {handshake.bb = 10 : ui32, handshake.name = "br32"} : <i64>
    %253 = br %232 {handshake.bb = 10 : ui32, handshake.name = "br33"} : <i32>
    %254 = br %234#0 {handshake.bb = 10 : ui32, handshake.name = "br34"} : <i64>
    %255 = br %235 {handshake.bb = 10 : ui32, handshake.name = "br35"} : <i7>
    %256 = extui %255 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %257 = br %236 {handshake.bb = 10 : ui32, handshake.name = "br36"} : <i32>
    %258 = br %237 {handshake.bb = 10 : ui32, handshake.name = "br37"} : <i64>
    %259 = br %238 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i7>
    %260 = br %240#0 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i64>
    %261 = br %result_112 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <>
    %262 = mux %272#1 [%199, %252] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %263 = mux %272#2 [%200, %253] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %264 = mux %272#3 [%201, %254] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %265 = mux %272#4 [%202, %256] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %266 = mux %272#5 [%203, %257] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %267 = mux %272#6 [%204, %258] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %268 = mux %272#0 [%205, %259] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %269 = extui %268 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %270 = constant %273 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %271 = mux %272#7 [%206, %260] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_114, %index_115 = control_merge [%207, %261]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %272:8 = fork [8] %index_115 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %273 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %274 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %275 = addi %267, %262 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %276 = addi %269, %270 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %277:2 = fork [2] %276 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %278 = trunci %277#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %279 = constant %274 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %280 = cmpi ult, %277#1, %279 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %281:8 = fork [8] %280 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %trueResult_116, %falseResult_117 = cond_br %281#1, %275 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_118, %falseResult_119 = cond_br %281#0, %278 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_119 {handshake.name = "sink21"} : <i7>
    %trueResult_120, %falseResult_121 = cond_br %281#2, %271 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_121 {handshake.name = "sink22"} : <i64>
    %trueResult_122, %falseResult_123 = cond_br %281#3, %263 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_123 {handshake.name = "sink23"} : <i32>
    %trueResult_124, %falseResult_125 = cond_br %281#4, %264 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_125 {handshake.name = "sink24"} : <i64>
    %trueResult_126, %falseResult_127 = cond_br %281#5, %265 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_127 {handshake.name = "sink25"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %281#6, %266 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_129 {handshake.name = "sink26"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %281#7, %result_114 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %282 = mux %index_133 [%48, %falseResult_117] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %283:2 = fork [2] %282 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_132, %index_133 = control_merge [%falseResult_23, %falseResult_131]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %284 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %285 = constant %284 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %286 = shrui %283#1, %285 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %287 = xori %283#0, %286 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %288 = trunci %287 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %289 = br %288 {handshake.bb = 12 : ui32, handshake.name = "br41"} : <i32>
    %290 = br %result_132 {handshake.bb = 12 : ui32, handshake.name = "br42"} : <>
    %291 = mux %index_135 [%111, %289] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_134, %index_135 = control_merge [%112, %290]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_134 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %291, %0#0 : <i32>, <>
  }
}

