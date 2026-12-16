module {
  handshake.func @nested(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %urcmpi50s = source {handshake.bb = 0 : ui32, handshake.name = "sourceurcmpi50"} : <>
    %urcmpi50c = constant %urcmpi50s {handshake.bb = 0 : ui32, handshake.name = "constanturcmpi50", value = -1 : i32} : <>, <i32>
    %urcmpi50d = addi %1#0, %urcmpi50c {handshake.bb = 0 : ui32, handshake.name = "addiurcmpi50"} : <i32>
    %trueResult, %falseResult = cond_br %5#3, %urcmpi50d {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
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
    %20 = addi %10#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = shrui %10#1, %17#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %22 = shli %21, %17#2 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %23 = addi %22, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %24 = shrui %23, %17#1 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %25 = shli %24, %17#0 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %26 = addi %25, %13 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %27 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %28 = br %27 {handshake.bb = 1 : ui32, handshake.name = "br3"} : <i1>
    %29 = extui %28 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %30 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %31 = br %30 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %32 = extui %31 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %34 = br %10#0 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %35 = br %20 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %36 = br %26 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %37 = br %11#2 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %38 = mux %45#0 [%29, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %45#1 [%32, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %45#2 [%33, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %45#3 [%34, %trueResult_76] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %43 = mux %45#4 [%35, %trueResult_78] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %45#5 [%36, %trueResult_80] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_6, %index_7 = control_merge [%37, %trueResult_82]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %45:6 = fork [6] %index_7 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %48 = cmpi sgt, %42#1, %47 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %49:7 = fork [7] %48 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %49#6, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %49#5, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %49#4, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %49#3, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %49#2, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %49#1, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %49#0, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %50 = merge %trueResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %51 = merge %trueResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %53 = trunci %52#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %54 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %55 = merge %trueResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %57 = merge %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %58 = merge %trueResult_16 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %59 = merge %trueResult_18 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink4"} : <i1>
    %60:2 = fork [2] %result_22 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    %63 = constant %62#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %64 = andi %53, %54 {handshake.bb = 3 : ui32, handshake.name = "andi0"} : <i1>
    %65 = cmpi ult, %56#1, %63 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %66:9 = fork [9] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %67 = constant %60#0 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = false} : <>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %66#1, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i1>
    sink %falseResult_25 {handshake.name = "sink5"} : <i1>
    %68 = extui %trueResult_24 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %66#8, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %66#7, %50 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %66#6, %52#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %66#5, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %70 = trunci %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %71 = extui %70 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %66#4, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %66#3, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %66#0, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    %trueResult_40, %falseResult_41 = cond_br %66#2, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %72 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %73 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i32>
    %75 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %76 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %77 = merge %falseResult_37 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %78 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %79 = merge %falseResult_39 {handshake.bb = 4 : ui32, handshake.name = "merge14"} : <i1>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i1>
    %81 = extui %80#1 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %result_42, %index_43 = control_merge [%falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink6"} : <i1>
    %82:2 = fork [2] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <>
    %83 = subi %74#1, %81 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %84 = constant %82#0 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = false} : <>, <i1>
    %85 = br %84 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i1>
    %86 = extui %85 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %87 = br %78 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %88 = br %72 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %89 = br %74#0 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %90 = br %75 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %91 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i32>
    %92 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %93 = br %80#0 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i1>
    %urcmpi30s = source {handshake.bb = 4 : ui32, handshake.name = "sourceurcmpi30"} : <>
    %urcmpi30c = constant %urcmpi30s {handshake.bb = 4 : ui32, handshake.name = "constanturcmpi30", value = -2 : i32} : <>, <i32>
    %urcmpi30d = addi %83, %urcmpi30c {handshake.bb = 4 : ui32, handshake.name = "addiurcmpi30"} : <i32>
    %94 = br %urcmpi30d {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %95 = br %82#1 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <>
    %96 = mux %109#1 [%86, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %97:3 = fork [3] %96 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i32>
    %98 = mux %109#2 [%87, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %99:2 = fork [2] %98 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i32>
    %100 = mux %109#3 [%88, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %101 = mux %109#4 [%89, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %109#5 [%90, %trueResult_54] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %109#6 [%91, %trueResult_56] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %109#7 [%92, %trueResult_58] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %105:3 = fork [3] %104 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i32>
    %106 = mux %109#0 [%93, %trueResult_60] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i1>, <i1>] to <i1>
    %107 = mux %109#8 [%94, %trueResult_62] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %108:2 = fork [2] %107 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %result_44, %index_45 = control_merge [%95, %trueResult_64]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %109:9 = fork [9] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %110 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %111 = constant %110 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 3 : i32} : <>, <i32>
    %112:2 = fork [2] %111 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %114 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %117 = shli %99#1, %112#1 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %118 = xori %99#0, %117 {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i32>
    %119 = addi %118, %105#2 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i32>
    %120 = addi %119, %97#2 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %122 = addi %97#1, %116 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %123 = shli %121#1, %112#0 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %124 = xori %121#0, %123 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %125 = addi %124, %105#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %126 = addi %125, %122 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %urcmpi3f:2 = fork [2] %97#0 {handshake.bb = 5 : ui32, handshake.name = "forkurcmpi3f"} : <i32>
    %127 = addi %urcmpi3f#0, %114 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %129 = cmpi ne, %urcmpi3f#1, %108#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %130:10 = fork [10] %129 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %130#9, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink7"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %130#8, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %131:2 = fork [2] %falseResult_49 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %130#7, %100 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %130#6, %101 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %130#5, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %130#4, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %132:2 = fork [2] %falseResult_57 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %130#3, %105#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %130#0, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %130#2, %108#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %falseResult_63 {handshake.name = "sink8"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %130#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %133 = mux %144#1 [%69#0, %131#1] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = mux %144#2 [%69#1, %132#1] {handshake.bb = 6 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %135 = mux %144#3 [%trueResult_26, %131#0] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %137 = mux %144#4 [%trueResult_28, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %144#5 [%trueResult_30, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %144#6 [%71, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %144#7 [%trueResult_34, %132#0] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = mux %144#8 [%trueResult_36, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %143 = mux %144#0 [%trueResult_38, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i1>, <i1>] to <i1>
    %result_66, %index_67 = control_merge [%trueResult_40, %falseResult_65]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %144:9 = fork [9] %index_67 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %145 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %146 = constant %145 {handshake.bb = 6 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %147 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %148 = constant %147 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = false} : <>, <i1>
    %149 = cmpi ne, %143, %148 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i1>
    %150 = shli %136#1, %146 {handshake.bb = 6 : ui32, handshake.name = "shli4"} : <i32>
    %151 = xori %136#0, %150 {handshake.bb = 6 : ui32, handshake.name = "xori2"} : <i32>
    %152 = addi %151, %142#1 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %153 = addi %152, %134 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %154 = select %149[%153, %133] {handshake.bb = 6 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %155 = br %154 {handshake.bb = 6 : ui32, handshake.name = "br20"} : <i32>
    %156 = br %137 {handshake.bb = 6 : ui32, handshake.name = "br21"} : <i32>
    %157 = br %138 {handshake.bb = 6 : ui32, handshake.name = "br22"} : <i32>
    %158 = br %139 {handshake.bb = 6 : ui32, handshake.name = "br23"} : <i32>
    %159 = br %140 {handshake.bb = 6 : ui32, handshake.name = "br24"} : <i32>
    %160 = br %142#0 {handshake.bb = 6 : ui32, handshake.name = "br25"} : <i32>
    %161 = br %result_66 {handshake.bb = 6 : ui32, handshake.name = "br26"} : <>
    %162 = mux %169#0 [%falseResult_19, %155] {handshake.bb = 7 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %163 = mux %169#1 [%falseResult_9, %156] {handshake.bb = 7 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %164:2 = fork [2] %163 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %165 = mux %169#2 [%falseResult_11, %157] {handshake.bb = 7 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = mux %169#3 [%falseResult_13, %158] {handshake.bb = 7 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %167 = mux %169#4 [%falseResult_15, %159] {handshake.bb = 7 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %169#5 [%falseResult_17, %160] {handshake.bb = 7 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%falseResult_21, %161]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %169:6 = fork [6] %index_69 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <i1>
    %170 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %171 = constant %170 {handshake.bb = 7 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %urcmpi5f:2 = fork [2] %168 {handshake.bb = 7 : ui32, handshake.name = "forkurcmpi5f"} : <i32>
    %172 = addi %urcmpi5f#0, %171 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i32>
    %174 = cmpi ne, %urcmpi5f#1, %164#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %175:7 = fork [7] %174 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %175#6, %172 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %falseResult_71 {handshake.name = "sink9"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %175#5, %162 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %175#4, %164#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %falseResult_75 {handshake.name = "sink10"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %175#3, %165 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink11"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %175#2, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    sink %falseResult_79 {handshake.name = "sink12"} : <i32>
    %trueResult_80, %falseResult_81 = cond_br %175#1, %167 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %falseResult_81 {handshake.name = "sink13"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %175#0, %result_68 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %176 = mux %index_85 [%7, %falseResult_73] {handshake.bb = 8 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_84, %index_85 = control_merge [%falseResult_3, %falseResult_83]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    sink %result_84 {handshake.name = "sink14"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %176, %0#1 : <i32>, <>
  }
}

