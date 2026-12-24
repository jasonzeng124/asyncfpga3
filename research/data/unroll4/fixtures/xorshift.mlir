module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], resNames = ["out0", "end"]} {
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
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %24 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %25 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i2>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %28:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %29 = subi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %30 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %31 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i1>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33 = br %23 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %34 = br %26#0 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i2>
    %35 = br %29 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %36 = br %28#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <>
    %37 = mux %43#1 [%32, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %43#2 [%33, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = mux %43#0 [%34, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %41 = mux %43#3 [%35, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result_16, %index_17 = control_merge [%36, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %43:4 = fork [4] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %48:4 = fork [4] %47 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = shli %39#1, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %56 = xori %39#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = shrui %57#1, %51#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %59 = xori %57#0, %58 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = shli %60#1, %48#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %62 = xori %60#0, %61 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = shli %63#1, %54#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %65 = xori %63#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %67 = shrui %66#1, %51#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %70 = shli %69#1, %48#2 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %71 = xori %69#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %73 = shli %72#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %74 = xori %72#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %76 = shrui %75#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %77 = xori %75#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %79 = shli %78#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %80 = xori %78#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %82 = shli %81#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %83 = xori %81#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %85 = shrui %84#1, %51#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %86 = xori %84#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %88 = shli %87#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %89 = xori %87#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %90 = addi %37, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %92 = cmpi ne, %91#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %93:5 = fork [5] %92 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %93#4, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %93#3, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %94:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %93#0, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_24, %falseResult_25 = cond_br %93#2, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %93#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %95 = mux %99#1 [%22, %94#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %96 = mux %99#2 [%trueResult_6, %94#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %97 = mux %99#0 [%trueResult_8, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %result_28, %index_29 = control_merge [%trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %99:3 = fork [3] %index_29 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %100:3 = fork [3] %result_28 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %101 = constant %100#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %102 = cmpi ne, %98#1, %101 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %103:5 = fork [5] %102 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %103#1, %96 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink7"} : <i32>
    %104 = constant %100#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %103#4, %104 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink8"} : <i1>
    %105 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %103#0, %98#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink9"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %103#2, %100#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %103#3, %95 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink10"} : <i32>
    %106 = mux %112#1 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %108 = mux %112#2 [%105, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %112#0 [%trueResult_34, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %110:2 = fork [2] %109 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %111 = extui %110#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_48]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %112:3 = fork [3] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %114 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %117 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %118 = constant %117 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %120 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %121 = shli %107#1, %120 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %122 = xori %107#0, %121 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %124 = shrui %123#1, %118 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %125 = xori %123#0, %124 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %127 = shli %126#1, %116 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %128 = xori %126#0, %127 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %129 = addi %108, %114 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %131 = cmpi ne, %130#1, %111 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %132:4 = fork [4] %131 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %132#3, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %132#2, %130#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink11"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %132#0, %110#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_47 {handshake.name = "sink12"} : <i2>
    %trueResult_48, %falseResult_49 = cond_br %132#1, %result_40 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %133 = mux %index_51 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_50, %index_51 = control_merge [%falseResult_3, %falseResult_37, %falseResult_49]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_50 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %133, %0#0 : <i32>, <>
  }
}

