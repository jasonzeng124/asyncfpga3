module {
  handshake.func @nest3(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -56507 : i17} : <>, <i17>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i17>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i17> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i17> to <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %10 = mux %15#0 [%7, %trueResult_84] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %15#1 [%9, %trueResult_86] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %15#2 [%trueResult_2, %trueResult_88] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %15#3 [%trueResult_4, %trueResult_90] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_92]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#2 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %18 = cmpi sgt, %14#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19:6 = fork [6] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_8, %falseResult_9 = cond_br %19#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_9 {handshake.name = "sink3"} : <i1>
    %21 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %19#5, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %19#4, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %19#3, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %19#2, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %19#1, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %22 = mux %29#0 [%21, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %24 = mux %29#1 [%trueResult_10, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %29#2 [%trueResult_12, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %29#3 [%trueResult_14, %trueResult_76] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %29#4 [%trueResult_16, %trueResult_78] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_80]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %29:5 = fork [5] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %32 = xori %28#1, %23#1 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %33 = trunci %32 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %34 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = -1 : i2} : <>, <i2>
    %35 = andi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i2>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i2>
    %37 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 0 : i2} : <>, <i2>
    %38 = cmpi ugt, %36#1, %37 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %39:7 = fork [7] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %39#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %39#2, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %39#3, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %39#4, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %39#5, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %39#0, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br23"} : <i1>, <i2>
    sink %falseResult_33 {handshake.name = "sink4"} : <i2>
    %trueResult_34, %falseResult_35 = cond_br %39#6, %result_20 {handshake.bb = 2 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %40 = merge %trueResult_22 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %41 = merge %trueResult_24 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %42 = merge %trueResult_26 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %44 = merge %trueResult_28 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %46 = merge %trueResult_30 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %48 = merge %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i2>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i2>
    %result_36, %index_37 = control_merge [%trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink5"} : <i1>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %52 = constant %51#1 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %59 = shrui %47#1, %58 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %60 = xori %47#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %61 = shli %43#1, %56 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %62 = shli %45#1, %54 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %63 = xori %61, %62 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %64 = addi %60, %63 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %65 = addi %64, %52 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %66 = constant %51#0 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i2} : <>, <i2>
    %67 = cmpi ugt, %49#1, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %68:7 = fork [7] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %68#1, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %68#2, %41 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %68#3, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %68#4, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %68#0, %49#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i2>
    sink %falseResult_47 {handshake.name = "sink6"} : <i2>
    %trueResult_48, %falseResult_49 = cond_br %68#5, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %68#6, %result_36 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %69 = merge %trueResult_38 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %70 = merge %trueResult_40 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %71 = merge %trueResult_42 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i32>
    %73 = merge %trueResult_44 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %75 = merge %trueResult_46 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i2>
    %76 = merge %trueResult_48 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %result_52, %index_53 = control_merge [%trueResult_50]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_53 {handshake.name = "sink7"} : <i1>
    %78 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %79 = constant %78 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %81 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %82:2 = fork [2] %81 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %83 = constant %82#1 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %85 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %86 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %87 = constant %86 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 5 : i32} : <>, <i32>
    %88 = shrui %77#1, %87 {handshake.bb = 4 : ui32, handshake.name = "shrui1"} : <i32>
    %89 = xori %77#0, %88 {handshake.bb = 4 : ui32, handshake.name = "xori3"} : <i32>
    %90 = shli %72#1, %85 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i32>
    %91 = shli %74#1, %83 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i32>
    %92 = xori %90, %91 {handshake.bb = 4 : ui32, handshake.name = "xori4"} : <i32>
    %93 = xori %92, %80#1 {handshake.bb = 4 : ui32, handshake.name = "xori5"} : <i32>
    %94 = addi %89, %93 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %95 = addi %94, %80#0 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %96 = constant %82#0 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = -2 : i2} : <>, <i2>
    %97 = cmpi ugt, %75, %96 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i2>
    %98:6 = fork [6] %97 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %98#0, %69 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %98#1, %70 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %98#2, %72#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %98#3, %74#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %98#4, %95 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %98#5, %result_52 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %99 = merge %trueResult_54 {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %100 = merge %trueResult_56 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i32>
    %101 = merge %trueResult_58 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %103 = merge %trueResult_60 {handshake.bb = 5 : ui32, handshake.name = "merge15"} : <i32>
    %104:2 = fork [2] %103 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %105 = merge %trueResult_62 {handshake.bb = 5 : ui32, handshake.name = "merge16"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %result_66, %index_67 = control_merge [%trueResult_64]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_67 {handshake.name = "sink8"} : <i1>
    %107 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %108 = constant %107 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %109 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %110 = constant %109 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 4 : i32} : <>, <i32>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %115 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %116 = shrui %106#1, %115 {handshake.bb = 5 : ui32, handshake.name = "shrui2"} : <i32>
    %117 = xori %106#0, %116 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %118 = shli %102#1, %113 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i32>
    %119 = shli %104#1, %111#1 {handshake.bb = 5 : ui32, handshake.name = "shli5"} : <i32>
    %120 = xori %118, %119 {handshake.bb = 5 : ui32, handshake.name = "xori7"} : <i32>
    %121 = xori %120, %111#0 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %122 = addi %117, %121 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %123 = addi %122, %108 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %124 = br %123 {handshake.bb = 5 : ui32, handshake.name = "br1"} : <i32>
    %125 = br %99 {handshake.bb = 5 : ui32, handshake.name = "br2"} : <i32>
    %126 = br %100 {handshake.bb = 5 : ui32, handshake.name = "br3"} : <i32>
    %127 = br %102#0 {handshake.bb = 5 : ui32, handshake.name = "br4"} : <i32>
    %128 = br %104#0 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %129 = br %result_66 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <>
    %130 = mux %136#0 [%falseResult_31, %falseResult_49, %falseResult_63, %124] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %131 = mux %136#1 [%falseResult_23, %falseResult_39, %falseResult_55, %125] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %132 = mux %136#2 [%falseResult_25, %falseResult_41, %falseResult_57, %126] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %133:2 = fork [2] %132 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %134 = mux %136#3 [%falseResult_27, %falseResult_43, %falseResult_59, %127] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %135 = mux %136#4 [%falseResult_29, %falseResult_45, %falseResult_61, %128] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%falseResult_35, %falseResult_51, %falseResult_65, %129]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>] to <>, <i2>
    %136:5 = fork [5] %index_69 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %137 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %138 = constant %137 {handshake.bb = 6 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %139 = addi %135, %138 {handshake.bb = 6 : ui32, handshake.name = "addi6"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %141 = cmpi ne, %140#1, %133#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %142:6 = fork [6] %141 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %142#5, %140#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %falseResult_71 {handshake.name = "sink9"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %142#4, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %142#3, %131 {handshake.bb = 6 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %142#2, %133#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %142#1, %134 {handshake.bb = 6 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %142#0, %result_68 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <>
    %143 = mux %148#0 [%falseResult_11, %falseResult_73] {handshake.bb = 7 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %148#1 [%falseResult_13, %falseResult_75] {handshake.bb = 7 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %145:2 = fork [2] %144 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %146 = mux %148#2 [%falseResult_15, %falseResult_77] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %148#3 [%falseResult_17, %falseResult_79] {handshake.bb = 7 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_19, %falseResult_81]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %148:4 = fork [4] %index_83 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <i1>
    %149 = source {handshake.bb = 7 : ui32, handshake.name = "source15"} : <>
    %150 = constant %149 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %151 = addi %147, %150 {handshake.bb = 7 : ui32, handshake.name = "addi7"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %153 = cmpi ne, %152#1, %145#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi6"} : <i32>
    %154:5 = fork [5] %153 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %154#4, %143 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %154#3, %152#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %falseResult_87 {handshake.name = "sink10"} : <i32>
    %trueResult_88, %falseResult_89 = cond_br %154#2, %145#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %falseResult_89 {handshake.name = "sink11"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %154#1, %146 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_91 {handshake.name = "sink12"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %154#0, %result_82 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %155 = mux %index_95 [%6, %falseResult_85] {handshake.bb = 8 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%falseResult_7, %falseResult_93]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    sink %result_94 {handshake.name = "sink13"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %155, %0#2 : <i32>, <>
  }
}

