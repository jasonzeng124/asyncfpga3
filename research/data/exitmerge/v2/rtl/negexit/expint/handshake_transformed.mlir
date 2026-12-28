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
    %19 = extui %18 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i7>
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
    %33 = mux %46#0 [%19, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %35 = extui %34#0 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %36 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i8} : <>, <i8>
    %37 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i7> to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %39 = mux %46#1 [%24#0, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %40 = mux %46#2 [%25, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %41 = mux %46#3 [%29, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %46#4 [%24#1, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %43 = mux %46#5 [%30, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %44 = mux %46#6 [%31, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %result_6, %index_7 = control_merge [%32, %trueResult_22]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %46:7 = fork [7] %index_7 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i64>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %58 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %59 = constant %58 {handshake.bb = 2 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %60 = addi %45#1, %38#0 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %61 = muli %38#1, %60 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %62 = subi %54, %61 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %64 = extsi %63#1 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %65 = addi %40, %52 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i64>
    %66:3 = fork [3] %65 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %67 = muli %42, %64 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i64>
    %68 = addi %67, %66#2 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %70 = shli %69#1, %57 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %71 = shli %69#0, %59 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %72 = addi %70, %71 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i64>
    %73:2 = fork [2] %72 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %74 = divsi %63#0, %41 {handshake.bb = 2 : ui32, handshake.name = "divsi0"} : <i32>
    %75 = extsi %74 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %76 = addi %66#1, %75 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %77:2 = fork [2] %76 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %78 = muli %77#1, %73#1 {handshake.bb = 2 : ui32, handshake.name = "muli3"} : <i64>
    %79:3 = fork [3] %78 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i64>
    %80 = muli %39, %79#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i64>
    %81 = cmpi slt, %79#1, %50#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i64>
    %82 = addi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i8>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i8>
    %84 = trunci %83#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %85 = trunci %77#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %86 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 101 : i8} : <>, <i8>
    %87 = cmpi ult, %83#1, %86 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i8>
    %88 = cmpi sge, %79#0, %50#0 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i64>
    %89 = andi %88, %87 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %90:9 = fork [9] %89 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %90#0, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_9 {handshake.name = "sink1"} : <i7>
    %trueResult_10, %falseResult_11 = cond_br %90#8, %80 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %90#7, %66#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_13 {handshake.name = "sink2"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %90#6, %85 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink3"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %90#5, %73#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink4"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %90#4, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_20, %falseResult_21 = cond_br %90#3, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %90#2, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %90#1, %81 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_24 {handshake.name = "sink6"} : <i1>
    %91 = merge %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i64>
    %92 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i64>
    %93 = merge %falseResult_25 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i1>
    %94:4 = fork [4] %93 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %result_26, %index_27 = control_merge [%falseResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_27 {handshake.name = "sink7"} : <i1>
    %95:2 = fork [2] %result_26 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <>
    %96 = constant %95#0 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %94#0, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %97 = extui %trueResult_28 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i1> to <i64>
    %trueResult_30, %falseResult_31 = cond_br %94#3, %95#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_32, %falseResult_33 = cond_br %94#2, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink9"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %94#1, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink10"} : <i64>
    %98 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i64>
    %99 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i64>
    %result_36, %index_37 = control_merge [%falseResult_31]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink11"} : <i1>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %101 = constant %100 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %102 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %103 = constant %102 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %104 = muli %98, %99 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %105 = subi %103, %104 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %106:2 = fork [2] %105 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %107 = shrui %106#1, %101 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %108 = xori %107, %106#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %109 = trunci %108 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %110 = br %109 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %111 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %112 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i32>
    %113 = merge %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i64>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i64>
    %115 = merge %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_5]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink12"} : <i1>
    %117:3 = fork [3] %result_38 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %121 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %123 = cmpi eq, %116#1, %122#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %124 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %125 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %126 = select %123[%124, %125] {handshake.bb = 5 : ui32, handshake.name = "select1"} : <i1>, <i10>
    %127 = trunci %114#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %128 = subi %122#0, %127 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %129 = br %126 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i10>
    %130 = extui %129 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %131 = constant %117#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %132 = br %131 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <i1>
    %133 = extui %132 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %134 = constant %117#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %135 = br %134 {handshake.bb = 5 : ui32, handshake.name = "br17"} : <i1>
    %136 = extui %135 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %137 = br %112 {handshake.bb = 5 : ui32, handshake.name = "br18"} : <i32>
    %138 = br %114#0 {handshake.bb = 5 : ui32, handshake.name = "br19"} : <i64>
    %139 = br %116#0 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %140 = br %128 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %141 = br %117#2 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <>
    %142 = mux %154#1 [%130, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %143 = mux %154#0 [%133, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %144:2 = fork [2] %143 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i7>
    %145 = extui %144#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %146:2 = fork [2] %145 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %147 = mux %154#2 [%136, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %148 = mux %154#3 [%137, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %154#4 [%138, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %150 = mux %154#5 [%139, %trueResult_118] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %152 = mux %154#6 [%140, %trueResult_120] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %153:2 = fork [2] %152 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_40, %index_41 = control_merge [%141, %trueResult_122]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %154:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %155 = divsi %153#1, %146#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %156 = extsi %155 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %157 = muli %147, %156 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %158 = cmpi eq, %146#1, %151#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %159:8 = fork [8] %158 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %159#7, %148 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %159#6, %149 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %159#5, %151#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %160 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %trueResult_48, %falseResult_49 = cond_br %159#4, %153#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %159#3, %142 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %159#0, %144#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i7>
    %trueResult_54, %falseResult_55 = cond_br %159#2, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i64>
    %trueResult_56, %falseResult_57 = cond_br %159#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %161 = merge %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "merge11"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <i32>
    %163 = merge %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i64>
    %164 = merge %160 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i7>
    %165 = merge %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i32>
    %166 = merge %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i64>
    %167 = merge %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i7>
    %168 = merge %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i64>
    %result_58, %index_59 = control_merge [%trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink13"} : <i1>
    %169:4 = fork [4] %result_58 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <>
    %170 = constant %169#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %171 = cmpi sgt, %162#1, %170 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %172:10 = fork [10] %171 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i1>
    %173 = constant %169#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %172#2, %173 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i1>
    %174 = extsi %falseResult_61 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %175 = extsi %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %176 = extui %174 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %177 = extui %175 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %178 = constant %169#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %172#3, %178 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i1>
    sink %falseResult_63 {handshake.name = "sink14"} : <i1>
    %179 = extui %trueResult_62 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_64, %falseResult_65 = cond_br %172#9, %162#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %172#8, %163 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i64>
    %trueResult_68, %falseResult_69 = cond_br %172#0, %164 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i7>
    %trueResult_70, %falseResult_71 = cond_br %172#7, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %172#6, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i64>
    %trueResult_74, %falseResult_75 = cond_br %172#1, %167 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i7>
    %trueResult_76, %falseResult_77 = cond_br %172#5, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i64>
    %trueResult_78, %falseResult_79 = cond_br %172#4, %169#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %180 = merge %falseResult_43 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i32>
    %181 = merge %falseResult_45 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i64>
    %182 = merge %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i32>
    %184 = merge %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %185 = merge %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i64>
    %186 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i7>
    %187:2 = fork [2] %186 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i7>
    %188 = extui %187#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %189 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i64>
    %190:2 = fork [2] %189 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <i64>
    %result_80, %index_81 = control_merge [%falseResult_57]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_81 {handshake.name = "sink15"} : <i1>
    %191 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %192 = constant %191 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %193 = trunci %190#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %194 = subi %192, %193 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %195 = subi %188, %183#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %196 = divsi %194, %195 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %197 = br %196 {handshake.bb = 8 : ui32, handshake.name = "br23"} : <i32>
    %198 = extsi %197 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %199 = br %180 {handshake.bb = 8 : ui32, handshake.name = "br24"} : <i32>
    %200 = br %181 {handshake.bb = 8 : ui32, handshake.name = "br25"} : <i64>
    %201 = br %183#0 {handshake.bb = 8 : ui32, handshake.name = "br26"} : <i32>
    %202 = br %184 {handshake.bb = 8 : ui32, handshake.name = "br27"} : <i32>
    %203 = br %185 {handshake.bb = 8 : ui32, handshake.name = "br28"} : <i64>
    %204 = br %187#0 {handshake.bb = 8 : ui32, handshake.name = "br29"} : <i7>
    %205 = br %190#0 {handshake.bb = 8 : ui32, handshake.name = "br30"} : <i64>
    %206 = br %result_80 {handshake.bb = 8 : ui32, handshake.name = "br31"} : <>
    %207 = mux %220#2 [%177, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %208 = mux %220#3 [%179, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %209:2 = fork [2] %208 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %210 = mux %220#4 [%trueResult_64, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %211:2 = fork [2] %210 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i32>
    %212 = mux %220#5 [%trueResult_66, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %213 = mux %220#0 [%trueResult_68, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %214:2 = fork [2] %213 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i7>
    %215 = extui %214#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %216 = mux %220#6 [%trueResult_70, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = mux %220#7 [%trueResult_72, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %218 = mux %220#1 [%trueResult_74, %trueResult_98] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %219 = mux %220#8 [%trueResult_76, %trueResult_100] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_82, %index_83 = control_merge [%trueResult_78, %trueResult_102]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %220:9 = fork [9] %index_83 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i1>
    %221 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %222 = constant %221 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %223 = addi %209#1, %215 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %224 = extsi %223 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %225 = addi %207, %224 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %226 = addi %209#0, %222 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i32>
    %228 = cmpi slt, %227#1, %211#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %229:10 = fork [10] %228 {handshake.bb = 9 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %229#9, %225 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_86, %falseResult_87 = cond_br %229#8, %227#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_87 {handshake.name = "sink16"} : <i32>
    %trueResult_88, %falseResult_89 = cond_br %229#7, %211#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %229#6, %212 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <i64>
    %trueResult_92, %falseResult_93 = cond_br %229#0, %214#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i7>
    %trueResult_94, %falseResult_95 = cond_br %229#5, %216 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %229#4, %217 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i64>
    %trueResult_98, %falseResult_99 = cond_br %229#1, %218 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i7>
    %trueResult_100, %falseResult_101 = cond_br %229#3, %219 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i64>
    %trueResult_102, %falseResult_103 = cond_br %229#2, %result_82 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %230 = mux %240#2 [%176, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %231 = mux %240#3 [%falseResult_65, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %232 = mux %240#4 [%falseResult_67, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %233:4 = fork [4] %232 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %234 = mux %240#0 [%falseResult_69, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %235 = mux %240#5 [%falseResult_71, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %236 = mux %240#6 [%falseResult_73, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %237 = mux %240#1 [%falseResult_75, %falseResult_99] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %238 = mux %240#7 [%falseResult_77, %falseResult_101] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %239:2 = fork [2] %238 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i64>
    %result_104, %index_105 = control_merge [%falseResult_79, %falseResult_103]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %240:8 = fork [8] %index_105 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i1>
    %241 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %242 = constant %241 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %243 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %244 = constant %243 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %245 = addi %233#3, %244 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %246 = muli %245, %233#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %247 = subi %242, %233#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %248 = shli %246, %247 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %249 = muli %239#1, %248 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %250 = addi %230, %249 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %251 = br %250 {handshake.bb = 10 : ui32, handshake.name = "br32"} : <i64>
    %252 = br %231 {handshake.bb = 10 : ui32, handshake.name = "br33"} : <i32>
    %253 = br %233#0 {handshake.bb = 10 : ui32, handshake.name = "br34"} : <i64>
    %254 = br %234 {handshake.bb = 10 : ui32, handshake.name = "br35"} : <i7>
    %255 = extui %254 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %256 = br %235 {handshake.bb = 10 : ui32, handshake.name = "br36"} : <i32>
    %257 = br %236 {handshake.bb = 10 : ui32, handshake.name = "br37"} : <i64>
    %258 = br %237 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i7>
    %259 = br %239#0 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i64>
    %260 = br %result_104 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <>
    %261 = mux %271#1 [%198, %251] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %262 = mux %271#2 [%199, %252] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %263 = mux %271#3 [%200, %253] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %264 = mux %271#4 [%201, %255] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %265 = mux %271#5 [%202, %256] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %266 = mux %271#6 [%203, %257] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %267 = mux %271#0 [%204, %258] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %268 = extui %267 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %269 = constant %273 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %270 = mux %271#7 [%205, %259] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_106, %index_107 = control_merge [%206, %260]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %271:8 = fork [8] %index_107 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i1>
    %272 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %273 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %274 = addi %266, %261 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %275 = addi %268, %269 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %276:2 = fork [2] %275 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i8>
    %277 = trunci %276#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %278 = constant %272 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %279 = cmpi ult, %276#1, %278 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %280:8 = fork [8] %279 {handshake.bb = 11 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %280#1, %274 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %trueResult_110, %falseResult_111 = cond_br %280#0, %277 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    sink %falseResult_111 {handshake.name = "sink17"} : <i7>
    %trueResult_112, %falseResult_113 = cond_br %280#2, %270 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink18"} : <i64>
    %trueResult_114, %falseResult_115 = cond_br %280#3, %262 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink19"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %280#4, %263 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    sink %falseResult_117 {handshake.name = "sink20"} : <i64>
    %trueResult_118, %falseResult_119 = cond_br %280#5, %264 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    sink %falseResult_119 {handshake.name = "sink21"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %280#6, %265 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %falseResult_121 {handshake.name = "sink22"} : <i32>
    %trueResult_122, %falseResult_123 = cond_br %280#7, %result_106 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <>
    %281 = mux %index_125 [%97, %falseResult_109] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %282:2 = fork [2] %281 {handshake.bb = 12 : ui32, handshake.name = "fork51"} : <i64>
    %result_124, %index_125 = control_merge [%trueResult_30, %falseResult_123]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %283 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %284 = constant %283 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %285 = shrui %282#1, %284 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %286 = xori %282#0, %285 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %287 = trunci %286 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %288 = br %287 {handshake.bb = 12 : ui32, handshake.name = "br41"} : <i32>
    %289 = br %result_124 {handshake.bb = 12 : ui32, handshake.name = "br42"} : <>
    %290 = mux %index_127 [%110, %288] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_126, %index_127 = control_merge [%111, %289]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_126 {handshake.name = "sink23"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %290, %0#0 : <i32>, <>
  }
}

