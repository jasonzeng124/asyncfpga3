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
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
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
    %33 = mux %42#0 [%19, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %34:3 = fork [3] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %35 = mux %42#1 [%24#0, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %36 = mux %42#2 [%25, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %37 = mux %42#3 [%29, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %42#4 [%24#1, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %39 = mux %42#5 [%30, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %40 = mux %42#6 [%31, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %result_6, %index_7 = control_merge [%32, %trueResult_22]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %42:7 = fork [7] %index_7 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 101 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %58 = addi %41#1, %34#2 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %59 = muli %34#1, %58 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %60 = subi %51, %59 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %62 = extsi %61#1 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %63 = addi %36, %49 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i64>
    %64:3 = fork [3] %63 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %65 = muli %38, %62 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i64>
    %66 = addi %65, %64#2 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %68 = shli %67#1, %55 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %69 = shli %67#0, %57 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %70 = addi %68, %69 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %72 = divsi %61#0, %37 {handshake.bb = 2 : ui32, handshake.name = "divsi0"} : <i32>
    %73 = extsi %72 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %74 = addi %64#1, %73 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %76 = muli %75#1, %71#1 {handshake.bb = 2 : ui32, handshake.name = "muli3"} : <i64>
    %77:3 = fork [3] %76 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %78 = muli %35, %77#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i64>
    %79 = cmpi slt, %77#1, %47#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i1>
    %81 = addi %34#0, %53 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i32>
    %83 = trunci %75#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %84 = cmpi ult, %82#1, %44 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %85 = cmpi sge, %77#0, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i64>
    %86 = andi %85, %84 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %87 = ori %80#1, %86 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %88:9 = fork [9] %87 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %88#8, %82#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %88#7, %78 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %88#6, %64#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_13 {handshake.name = "sink2"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %88#5, %83 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink3"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %88#4, %71#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink4"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %88#3, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_20, %falseResult_21 = cond_br %88#2, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %88#1, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %88#0, %80#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_24 {handshake.name = "sink6"} : <i1>
    %89 = merge %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i64>
    %90 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i64>
    %91 = merge %falseResult_25 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %result_26, %index_27 = control_merge [%falseResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_27 {handshake.name = "sink7"} : <i1>
    %93:2 = fork [2] %result_26 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <>
    %trueResult_28, %falseResult_29 = cond_br %92#3, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_29 {handshake.name = "sink8"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %92#2, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_31 {handshake.name = "sink9"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %92#1, %93#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %94 = constant %93#0 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_34, %falseResult_35 = cond_br %92#0, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %trueResult_34 {handshake.name = "sink10"} : <i1>
    %95 = extui %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %96 = merge %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i64>
    %97 = merge %trueResult_30 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i64>
    %result_36, %index_37 = control_merge [%trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink11"} : <i1>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %99 = constant %98 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %101 = constant %100 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %102 = muli %96, %97 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %103 = subi %101, %102 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %105 = shrui %104#1, %99 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %106 = xori %105, %104#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %107 = trunci %106 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %108 = br %107 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %109 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %110 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i32>
    %111 = merge %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i64>
    %112:2 = fork [2] %111 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i64>
    %113 = merge %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_5]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink12"} : <i1>
    %115:3 = fork [3] %result_38 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %116 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %117 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %119 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %120:2 = fork [2] %119 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %121 = cmpi eq, %114#1, %120#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %122 = constant %117 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = -24 : i10} : <>, <i10>
    %123 = constant %116 {handshake.bb = 5 : ui32, handshake.name = "constant7", value = 2 : i10} : <>, <i10>
    %124 = select %121[%122, %123] {handshake.bb = 5 : ui32, handshake.name = "select1"} : <i1>, <i10>
    %125 = trunci %112#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %126 = subi %120#0, %125 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %127 = br %124 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i10>
    %128 = extui %127 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i10> to <i64>
    %129 = constant %115#0 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %130 = br %129 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <i1>
    %131 = extui %130 {handshake.bb = 6 : ui32, handshake.name = "extui6"} : <i1> to <i7>
    %132 = constant %115#1 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %133 = br %132 {handshake.bb = 5 : ui32, handshake.name = "br17"} : <i1>
    %134 = extui %133 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i1> to <i64>
    %135 = br %110 {handshake.bb = 5 : ui32, handshake.name = "br18"} : <i32>
    %136 = br %112#0 {handshake.bb = 5 : ui32, handshake.name = "br19"} : <i64>
    %137 = br %114#0 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %138 = br %126 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %139 = br %115#2 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <>
    %140 = mux %152#1 [%128, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %141 = mux %152#0 [%131, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i7>
    %143 = extui %142#1 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i7> to <i32>
    %144:2 = fork [2] %143 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %145 = mux %152#2 [%134, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %146 = mux %152#3 [%135, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %152#4 [%136, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %148 = mux %152#5 [%137, %trueResult_118] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %149:2 = fork [2] %148 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %150 = mux %152#6 [%138, %trueResult_120] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_40, %index_41 = control_merge [%139, %trueResult_122]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %152:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %153 = divsi %151#1, %144#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %154 = extsi %153 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %155 = muli %145, %154 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %156 = cmpi eq, %144#1, %149#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %157:8 = fork [8] %156 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %157#7, %146 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %157#6, %147 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %157#5, %149#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %158 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i7>
    %trueResult_48, %falseResult_49 = cond_br %157#4, %151#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %157#3, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %157#0, %142#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i7>
    %trueResult_54, %falseResult_55 = cond_br %157#2, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i64>
    %trueResult_56, %falseResult_57 = cond_br %157#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %159 = merge %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "merge11"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <i32>
    %161 = merge %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i64>
    %162 = merge %158 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i7>
    %163 = merge %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i32>
    %164 = merge %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i64>
    %165 = merge %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i7>
    %166 = merge %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i64>
    %result_58, %index_59 = control_merge [%trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink13"} : <i1>
    %167:4 = fork [4] %result_58 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <>
    %168 = constant %167#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %169 = cmpi sgt, %160#1, %168 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %170:10 = fork [10] %169 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i1>
    %171 = constant %167#0 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %170#2, %171 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i1>
    %172 = extsi %falseResult_61 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %173 = extsi %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %174 = extui %172 {handshake.bb = 7 : ui32, handshake.name = "extui9"} : <i8> to <i64>
    %175 = extui %173 {handshake.bb = 7 : ui32, handshake.name = "extui10"} : <i8> to <i64>
    %176 = constant %167#1 {handshake.bb = 7 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %170#3, %176 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i1>
    sink %falseResult_63 {handshake.name = "sink14"} : <i1>
    %177 = extui %trueResult_62 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i1> to <i32>
    %trueResult_64, %falseResult_65 = cond_br %170#9, %160#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %170#8, %161 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i64>
    %trueResult_68, %falseResult_69 = cond_br %170#0, %162 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i7>
    %trueResult_70, %falseResult_71 = cond_br %170#7, %163 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %170#6, %164 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i64>
    %trueResult_74, %falseResult_75 = cond_br %170#1, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i7>
    %trueResult_76, %falseResult_77 = cond_br %170#5, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i64>
    %trueResult_78, %falseResult_79 = cond_br %170#4, %167#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %178 = merge %falseResult_43 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i32>
    %179 = merge %falseResult_45 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i64>
    %180 = merge %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i32>
    %182 = merge %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %183 = merge %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i64>
    %184 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i7>
    %185:2 = fork [2] %184 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i7>
    %186 = extui %185#1 {handshake.bb = 8 : ui32, handshake.name = "extui12"} : <i7> to <i32>
    %187 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i64>
    %188:2 = fork [2] %187 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <i64>
    %result_80, %index_81 = control_merge [%falseResult_57]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_81 {handshake.name = "sink15"} : <i1>
    %189 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %190 = constant %189 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %191 = trunci %188#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %192 = subi %190, %191 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %193 = subi %186, %181#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %194 = divsi %192, %193 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %195 = br %194 {handshake.bb = 8 : ui32, handshake.name = "br23"} : <i32>
    %196 = extsi %195 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %197 = br %178 {handshake.bb = 8 : ui32, handshake.name = "br24"} : <i32>
    %198 = br %179 {handshake.bb = 8 : ui32, handshake.name = "br25"} : <i64>
    %199 = br %181#0 {handshake.bb = 8 : ui32, handshake.name = "br26"} : <i32>
    %200 = br %182 {handshake.bb = 8 : ui32, handshake.name = "br27"} : <i32>
    %201 = br %183 {handshake.bb = 8 : ui32, handshake.name = "br28"} : <i64>
    %202 = br %185#0 {handshake.bb = 8 : ui32, handshake.name = "br29"} : <i7>
    %203 = br %188#0 {handshake.bb = 8 : ui32, handshake.name = "br30"} : <i64>
    %204 = br %result_80 {handshake.bb = 8 : ui32, handshake.name = "br31"} : <>
    %205 = mux %218#2 [%175, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %206 = mux %218#3 [%177, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %207:2 = fork [2] %206 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %208 = mux %218#4 [%trueResult_64, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %209:2 = fork [2] %208 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i32>
    %210 = mux %218#5 [%trueResult_66, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %211 = mux %218#0 [%trueResult_68, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %212:2 = fork [2] %211 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i7>
    %213 = extui %212#1 {handshake.bb = 9 : ui32, handshake.name = "extui13"} : <i7> to <i32>
    %214 = mux %218#6 [%trueResult_70, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %215 = mux %218#7 [%trueResult_72, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %216 = mux %218#1 [%trueResult_74, %trueResult_98] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %217 = mux %218#8 [%trueResult_76, %trueResult_100] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_82, %index_83 = control_merge [%trueResult_78, %trueResult_102]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %218:9 = fork [9] %index_83 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i1>
    %219 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %220 = constant %219 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %221 = addi %207#1, %213 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %222 = extsi %221 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %223 = addi %205, %222 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %224 = addi %207#0, %220 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %225:2 = fork [2] %224 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i32>
    %226 = cmpi slt, %225#1, %209#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %227:10 = fork [10] %226 {handshake.bb = 9 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %227#9, %223 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_86, %falseResult_87 = cond_br %227#8, %225#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_87 {handshake.name = "sink16"} : <i32>
    %trueResult_88, %falseResult_89 = cond_br %227#7, %209#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %227#6, %210 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <i64>
    %trueResult_92, %falseResult_93 = cond_br %227#0, %212#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i7>
    %trueResult_94, %falseResult_95 = cond_br %227#5, %214 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %227#4, %215 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i64>
    %trueResult_98, %falseResult_99 = cond_br %227#1, %216 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i7>
    %trueResult_100, %falseResult_101 = cond_br %227#3, %217 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i64>
    %trueResult_102, %falseResult_103 = cond_br %227#2, %result_82 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %228 = mux %238#2 [%174, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %229 = mux %238#3 [%falseResult_65, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = mux %238#4 [%falseResult_67, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %231:4 = fork [4] %230 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %232 = mux %238#0 [%falseResult_69, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %233 = mux %238#5 [%falseResult_71, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %234 = mux %238#6 [%falseResult_73, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %235 = mux %238#1 [%falseResult_75, %falseResult_99] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %236 = mux %238#7 [%falseResult_77, %falseResult_101] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %237:2 = fork [2] %236 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i64>
    %result_104, %index_105 = control_merge [%falseResult_79, %falseResult_103]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %238:8 = fork [8] %index_105 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i1>
    %239 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %240 = constant %239 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %241 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %242 = constant %241 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %243 = addi %231#3, %242 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %244 = muli %243, %231#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %245 = subi %240, %231#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %246 = shli %244, %245 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %247 = muli %237#1, %246 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %248 = addi %228, %247 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %249 = br %248 {handshake.bb = 10 : ui32, handshake.name = "br32"} : <i64>
    %250 = br %229 {handshake.bb = 10 : ui32, handshake.name = "br33"} : <i32>
    %251 = br %231#0 {handshake.bb = 10 : ui32, handshake.name = "br34"} : <i64>
    %252 = br %232 {handshake.bb = 10 : ui32, handshake.name = "br35"} : <i7>
    %253 = extui %252 {handshake.bb = 10 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %254 = br %233 {handshake.bb = 10 : ui32, handshake.name = "br36"} : <i32>
    %255 = br %234 {handshake.bb = 10 : ui32, handshake.name = "br37"} : <i64>
    %256 = br %235 {handshake.bb = 10 : ui32, handshake.name = "br38"} : <i7>
    %257 = br %237#0 {handshake.bb = 10 : ui32, handshake.name = "br39"} : <i64>
    %258 = br %result_104 {handshake.bb = 10 : ui32, handshake.name = "br40"} : <>
    %259 = mux %269#1 [%196, %249] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %260 = mux %269#2 [%197, %250] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %261 = mux %269#3 [%198, %251] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %262 = mux %269#4 [%199, %253] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %263 = mux %269#5 [%200, %254] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %264 = mux %269#6 [%201, %255] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %265 = mux %269#0 [%202, %256] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %266 = extui %265 {handshake.bb = 11 : ui32, handshake.name = "extui15"} : <i7> to <i8>
    %267 = constant %271 {handshake.bb = 11 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %268 = mux %269#7 [%203, %257] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_106, %index_107 = control_merge [%204, %258]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %269:8 = fork [8] %index_107 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i1>
    %270 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %271 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %272 = addi %264, %259 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %273 = addi %266, %267 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %274:2 = fork [2] %273 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i8>
    %275 = trunci %274#0 {handshake.bb = 11 : ui32, handshake.name = "trunci6"} : <i8> to <i7>
    %276 = constant %270 {handshake.bb = 11 : ui32, handshake.name = "constant13", value = 101 : i8} : <>, <i8>
    %277 = cmpi ult, %274#1, %276 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %278:8 = fork [8] %277 {handshake.bb = 11 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %278#1, %272 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %trueResult_110, %falseResult_111 = cond_br %278#0, %275 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    sink %falseResult_111 {handshake.name = "sink17"} : <i7>
    %trueResult_112, %falseResult_113 = cond_br %278#2, %268 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink18"} : <i64>
    %trueResult_114, %falseResult_115 = cond_br %278#3, %260 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink19"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %278#4, %261 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    sink %falseResult_117 {handshake.name = "sink20"} : <i64>
    %trueResult_118, %falseResult_119 = cond_br %278#5, %262 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    sink %falseResult_119 {handshake.name = "sink21"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %278#6, %263 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %falseResult_121 {handshake.name = "sink22"} : <i32>
    %trueResult_122, %falseResult_123 = cond_br %278#7, %result_106 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <>
    %279 = mux %index_125 [%95, %falseResult_109] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %280:2 = fork [2] %279 {handshake.bb = 12 : ui32, handshake.name = "fork51"} : <i64>
    %result_124, %index_125 = control_merge [%falseResult_33, %falseResult_123]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %281 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %282 = constant %281 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %283 = shrui %280#1, %282 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %284 = xori %280#0, %283 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %285 = trunci %284 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %286 = br %285 {handshake.bb = 12 : ui32, handshake.name = "br41"} : <i32>
    %287 = br %result_124 {handshake.bb = 12 : ui32, handshake.name = "br42"} : <>
    %288 = mux %index_127 [%108, %286] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_126, %index_127 = control_merge [%109, %287]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_126 {handshake.name = "sink23"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %288, %0#0 : <i32>, <>
  }
}

