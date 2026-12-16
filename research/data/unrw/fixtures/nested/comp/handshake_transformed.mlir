module {
  handshake.func @nested(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %11:4 = fork [4] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -2 : i32} : <>, <i32>
    %16 = constant %11#3 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %17:4 = fork [4] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %21 = addi %10#2, %20#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = shrui %10#1, %17#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %23 = shli %22, %17#2 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %24 = addi %23, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %25 = shrui %24, %17#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %26 = shli %25, %17#0 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %27 = addi %26, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %28 = addi %8, %20#0 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %29 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %30 = br %29 {handshake.bb = 1 : ui32, handshake.name = "br3"} : <i1>
    %31 = extui %30 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %32 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %33 = br %32 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %34 = extui %33 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %35 = br %10#0 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %36 = br %21 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %37 = br %27 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %38 = br %28 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %39 = br %11#2 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %40 = mux %47#0 [%31, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %47#1 [%34, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %47#2 [%35, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %44 = mux %47#3 [%36, %trueResult_76] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %47#4 [%37, %trueResult_78] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %47#5 [%38, %trueResult_80] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_6, %index_7 = control_merge [%39, %trueResult_82]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %47:6 = fork [6] %index_7 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %50 = cmpi sgt, %43#1, %49 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %51:7 = fork [7] %50 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %51#6, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %51#5, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %51#4, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %51#3, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %51#2, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %51#1, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %51#0, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %52 = merge %trueResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %55 = constant %64#0 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %56 = merge %trueResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %58 = merge %trueResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %59 = merge %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %60 = merge %trueResult_16 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %61 = merge %trueResult_18 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink4"} : <i1>
    %62:2 = fork [2] %result_22 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <>
    %65 = constant %64#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %66 = andi %54, %55 {handshake.bb = 3 : ui32, handshake.name = "andi0"} : <i1>
    %67 = cmpi ult, %57#1, %65 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %68:9 = fork [9] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %69 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = false} : <>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %68#1, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i1>
    sink %falseResult_25 {handshake.name = "sink5"} : <i1>
    %70 = extui %trueResult_24 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %68#8, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %68#7, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %68#6, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %72 = trunci %trueResult_30 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %73 = extui %72 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_32, %falseResult_33 = cond_br %68#5, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %68#4, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %68#3, %60 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %68#0, %66 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    %trueResult_40, %falseResult_41 = cond_br %68#2, %62#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %74 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i32>
    %76 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %77 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %78 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %79 = merge %falseResult_37 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %80 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %81 = merge %falseResult_39 {handshake.bb = 4 : ui32, handshake.name = "merge14"} : <i1>
    %82:2 = fork [2] %81 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %83 = extui %82#1 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %result_42, %index_43 = control_merge [%falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink6"} : <i1>
    %84:2 = fork [2] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %87 = subi %75#1, %83 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %88 = addi %87, %86 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %89 = constant %84#0 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = false} : <>, <i1>
    %90 = br %89 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i1>
    %91 = extui %90 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %92 = br %80 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %93 = br %75#0 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %94 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %95 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %96 = br %78 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i32>
    %97 = br %79 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %98 = br %82#0 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i1>
    %99 = br %88 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %100 = br %84#1 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <>
    %101 = mux %114#1 [%91, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %102:4 = fork [4] %101 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i32>
    %103 = mux %114#2 [%92, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %104:2 = fork [2] %103 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i32>
    %105 = mux %114#3 [%93, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %114#4 [%94, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %114#5 [%95, %trueResult_54] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %114#6 [%96, %trueResult_56] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %114#7 [%97, %trueResult_58] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %110:3 = fork [3] %109 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %111 = mux %114#0 [%98, %trueResult_60] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i1>, <i1>] to <i1>
    %112 = mux %114#8 [%99, %trueResult_62] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %113:2 = fork [2] %112 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i32>
    %result_44, %index_45 = control_merge [%100, %trueResult_64]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %114:9 = fork [9] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %117:2 = fork [2] %116 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %122 = shli %104#1, %117#1 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %123 = xori %104#0, %122 {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i32>
    %124 = addi %123, %110#2 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %125 = addi %124, %102#3 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %127 = addi %102#2, %121 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %128 = shli %126#1, %117#0 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %129 = xori %126#0, %128 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %130 = addi %129, %110#1 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %131 = addi %130, %127 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %132 = addi %102#1, %119 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %133 = cmpi ne, %102#0, %113#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %134:10 = fork [10] %133 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %134#9, %132 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink7"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %134#8, %131 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %135:2 = fork [2] %falseResult_49 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %134#7, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %134#6, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %134#5, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %136:2 = fork [2] %falseResult_55 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %134#4, %108 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %134#3, %110#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %134#0, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %134#2, %113#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %falseResult_63 {handshake.name = "sink8"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %134#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %137 = mux %148#1 [%71#0, %135#1] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %148#2 [%71#1, %136#1] {handshake.bb = 6 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %148#3 [%trueResult_26, %135#0] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %140:2 = fork [2] %139 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %141 = mux %148#4 [%trueResult_28, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = mux %148#5 [%73, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = mux %148#6 [%trueResult_32, %136#0] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %148#7 [%trueResult_34, %falseResult_57] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %148#8 [%trueResult_36, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %146:2 = fork [2] %145 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %147 = mux %148#0 [%trueResult_38, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i1>, <i1>] to <i1>
    %result_66, %index_67 = control_merge [%trueResult_40, %falseResult_65]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %148:9 = fork [9] %index_67 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %149 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %150 = constant %149 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %151 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %152 = constant %151 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = false} : <>, <i1>
    %153 = cmpi ne, %147, %152 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i1>
    %154 = shli %140#1, %150 {handshake.bb = 6 : ui32, handshake.name = "shli4"} : <i32>
    %155 = xori %140#0, %154 {handshake.bb = 6 : ui32, handshake.name = "xori2"} : <i32>
    %156 = addi %155, %146#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %157 = addi %156, %138 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %158 = select %153[%157, %137] {handshake.bb = 6 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %159 = br %158 {handshake.bb = 6 : ui32, handshake.name = "br20"} : <i32>
    %160 = br %141 {handshake.bb = 6 : ui32, handshake.name = "br21"} : <i32>
    %161 = br %142 {handshake.bb = 6 : ui32, handshake.name = "br22"} : <i32>
    %162 = br %143 {handshake.bb = 6 : ui32, handshake.name = "br23"} : <i32>
    %163 = br %144 {handshake.bb = 6 : ui32, handshake.name = "br24"} : <i32>
    %164 = br %146#0 {handshake.bb = 6 : ui32, handshake.name = "br25"} : <i32>
    %165 = br %result_66 {handshake.bb = 6 : ui32, handshake.name = "br26"} : <>
    %166 = mux %174#0 [%falseResult_19, %159] {handshake.bb = 7 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %167 = mux %174#1 [%falseResult_9, %160] {handshake.bb = 7 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %174#2 [%falseResult_11, %161] {handshake.bb = 7 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %174#3 [%falseResult_13, %162] {handshake.bb = 7 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = mux %174#4 [%falseResult_15, %163] {handshake.bb = 7 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %171:2 = fork [2] %170 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %172 = mux %174#5 [%falseResult_17, %164] {handshake.bb = 7 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %173:2 = fork [2] %172 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <i32>
    %result_68, %index_69 = control_merge [%falseResult_21, %165]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %174:6 = fork [6] %index_69 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %175 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %176 = constant %175 {handshake.bb = 7 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %177 = addi %173#1, %176 {handshake.bb = 7 : ui32, handshake.name = "addi13"} : <i32>
    %178 = cmpi ne, %173#0, %171#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %179:7 = fork [7] %178 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %179#6, %177 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %falseResult_71 {handshake.name = "sink9"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %179#5, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %179#4, %167 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %falseResult_75 {handshake.name = "sink10"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %179#3, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink11"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %179#2, %169 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    sink %falseResult_79 {handshake.name = "sink12"} : <i32>
    %trueResult_80, %falseResult_81 = cond_br %179#1, %171#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %falseResult_81 {handshake.name = "sink13"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %179#0, %result_68 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %180 = mux %index_85 [%7, %falseResult_73] {handshake.bb = 8 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_84, %index_85 = control_merge [%falseResult_3, %falseResult_83]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    sink %result_84 {handshake.name = "sink14"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %180, %0#1 : <i32>, <>
  }
}

