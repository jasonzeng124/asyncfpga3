module {
  handshake.func @nest3(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %3 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %5 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -1 : i32} : <>, <i32>
    %6:2 = fork [2] %5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %7 = cmpi sgt, %2#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %8:6 = fork [6] %7 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <i1>
    %9 = addi %1#1, %6#1 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %10 = addi %2#0, %6#0 {handshake.bb = 0 : ui32, handshake.name = "addi1"} : <i32>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -56507 : i17} : <>, <i17>
    %trueResult, %falseResult = cond_br %8#0, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i17>
    %12 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i17> to <i32>
    %13 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i17> to <i32>
    %14 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %8#1, %14 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %15 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %8#5, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %8#4, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %8#3, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink3"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %8#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %16 = mux %22#0 [%13, %trueResult_128] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %22#1 [%15, %trueResult_130] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %22#2 [%trueResult_2, %trueResult_132] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %20 = mux %22#3 [%trueResult_4, %trueResult_134] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %22#4 [%trueResult_6, %trueResult_136] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_8, %trueResult_138]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %24 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %25 = cmpi sgt, %19#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:7 = fork [7] %25 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %27 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %26#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink4"} : <i1>
    %28 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#6, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %26#5, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %26#4, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %26#3, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %26#2, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %26#1, %23#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %29 = mux %37#0 [%28, %trueResult_112] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %31 = mux %37#1 [%trueResult_12, %trueResult_114] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %37#2 [%trueResult_14, %trueResult_116] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %37#3 [%trueResult_16, %trueResult_118] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %37#4 [%trueResult_18, %trueResult_120] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %37#5 [%trueResult_20, %trueResult_122] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %result_24, %index_25 = control_merge [%trueResult_22, %trueResult_124]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %37:6 = fork [6] %index_25 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = xori %36#1, %30#1 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %41 = trunci %40 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %42 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %43 = andi %41, %42 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i2>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i2>
    %45 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 0 : i2} : <>, <i2>
    %46 = cmpi ugt, %44#1, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %47:8 = fork [8] %46 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %47#1, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %47#2, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %47#3, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %47#4, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %47#5, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %47#6, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %47#0, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink5"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %47#7, %result_24 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %48 = merge %trueResult_26 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %49 = merge %trueResult_28 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %50 = merge %trueResult_30 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %51 = merge %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %52 = merge %trueResult_34 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %53 = merge %trueResult_36 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %54 = merge %trueResult_38 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i2>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i2>
    %56 = extui %55#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i2> to <i4>
    %57 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i4} : <>, <i4>
    %58 = trunci %55#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i2> to <i1>
    %59 = constant %62#1 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %result_42, %index_43 = control_merge [%trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink6"} : <i1>
    %60:2 = fork [2] %result_42 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %64 = addi %56, %57 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i4>
    %65 = andi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %66 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 1 : i4} : <>, <i4>
    %67 = cmpi ult, %64, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i4>
    %68:10 = fork [10] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %69 = constant %60#0 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_44, %falseResult_45 = cond_br %68#8, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i1>
    sink %falseResult_45 {handshake.name = "sink7"} : <i1>
    %70 = extui %trueResult_44 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %68#1, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %68#2, %48 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %68#3, %49 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %68#4, %50 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %68#5, %51 {handshake.bb = 3 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %68#6, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %68#9, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %68#7, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %68#0, %55#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br38"} : <i1>, <i2>
    sink %trueResult_62 {handshake.name = "sink8"} : <i2>
    %72 = merge %falseResult_49 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %73 = merge %falseResult_51 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %74 = merge %falseResult_53 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %75 = merge %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %76 = merge %falseResult_57 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %77 = merge %falseResult_47 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %78 = merge %falseResult_63 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i2>
    %79 = extui %78 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i2> to <i3>
    %80 = merge %falseResult_59 {handshake.bb = 4 : ui32, handshake.name = "merge14"} : <i1>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i1>
    %82 = extui %81#0 {handshake.bb = 4 : ui32, handshake.name = "extui7"} : <i1> to <i3>
    %result_64, %index_65 = control_merge [%falseResult_61]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_65 {handshake.name = "sink9"} : <i1>
    %83:2 = fork [2] %result_64 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %85 = subi %79, %82 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i3>
    %86 = extsi %85 {handshake.bb = 4 : ui32, handshake.name = "extsi0"} : <i3> to <i4>
    %87 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = -2 : i4} : <>, <i4>
    %88 = addi %86, %87 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i4>
    %89 = constant %83#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %90 = br %89 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i1>
    %91 = extui %90 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %92 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %93 = br %72 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %94 = br %73 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %95 = br %74 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %96 = br %75 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %97 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %98 = br %81#1 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i1>
    %99 = br %88 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i4>
    %100 = br %83#1 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <>
    %101 = mux %116#2 [%91, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %102:4 = fork [4] %101 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %103 = mux %116#3 [%92, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %104:2 = fork [2] %103 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i32>
    %105 = mux %116#4 [%93, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = mux %116#5 [%94, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %116#6 [%95, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %116#7 [%96, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %109:3 = fork [3] %108 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %110 = mux %116#8 [%97, %trueResult_80] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %111:3 = fork [3] %110 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i32>
    %112 = mux %116#1 [%98, %trueResult_82] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i1>, <i1>] to <i1>
    %113 = mux %116#0 [%99, %trueResult_84] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i4>, <i4>] to <i4>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i4>
    %115 = extsi %114#1 {handshake.bb = 5 : ui32, handshake.name = "extsi1"} : <i4> to <i32>
    %result_66, %index_67 = control_merge [%100, %trueResult_86]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %116:9 = fork [9] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %117 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %118 = constant %117 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %119:3 = fork [3] %118 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %121 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %124 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %126 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %127 = constant %126 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %128:3 = fork [3] %127 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %129 = shrui %104#1, %125#1 {handshake.bb = 5 : ui32, handshake.name = "shrui0"} : <i32>
    %130 = xori %104#0, %129 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %131 = shli %109#2, %122#1 {handshake.bb = 5 : ui32, handshake.name = "shli0"} : <i32>
    %132 = shli %111#2, %119#2 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %133 = xori %131, %132 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %134 = xori %133, %102#3 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %135 = addi %130, %134 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %136 = addi %135, %128#2 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %138 = addi %102#2, %128#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %139 = shrui %137#1, %125#0 {handshake.bb = 5 : ui32, handshake.name = "shrui1"} : <i32>
    %140 = xori %137#0, %139 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %141 = shli %109#1, %122#0 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %142 = shli %111#1, %119#1 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %143 = xori %141, %142 {handshake.bb = 5 : ui32, handshake.name = "xori5"} : <i32>
    %144 = xori %143, %138 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %145 = addi %140, %144 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %146 = addi %145, %128#0 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %147 = addi %102#1, %119#0 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %148 = cmpi ne, %102#0, %115 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %149:10 = fork [10] %148 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %149#9, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %149#8, %146 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %150:2 = fork [2] %falseResult_71 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %149#7, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %149#6, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %149#5, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %149#4, %109#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %149#3, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %149#1, %112 {handshake.bb = 5 : ui32, handshake.name = "cond_br46"} : <i1>, <i1>
    %trueResult_84, %falseResult_85 = cond_br %149#0, %114#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br47"} : <i1>, <i4>
    sink %falseResult_85 {handshake.name = "sink10"} : <i4>
    %trueResult_86, %falseResult_87 = cond_br %149#2, %result_66 {handshake.bb = 5 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %151 = mux %160#1 [%71#0, %150#1] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = mux %160#2 [%71#1, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %160#3 [%trueResult_46, %150#0] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %160#4 [%trueResult_48, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %160#5 [%trueResult_50, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = mux %160#6 [%trueResult_52, %falseResult_77] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = mux %160#7 [%trueResult_54, %falseResult_79] {handshake.bb = 6 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %160#8 [%trueResult_56, %falseResult_81] {handshake.bb = 6 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %160#0 [%trueResult_58, %falseResult_83] {handshake.bb = 6 : ui32, handshake.name = "mux28"} : <i1>, [<i1>, <i1>] to <i1>
    %result_88, %index_89 = control_merge [%trueResult_60, %falseResult_87]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %160:9 = fork [9] %index_89 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %161 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %162 = constant %161 {handshake.bb = 6 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %163 = cmpi ne, %159, %162 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i1>
    %164:9 = fork [9] %163 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_90, %falseResult_91 = cond_br %164#0, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %164#1, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %164#2, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %164#3, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %164#4, %158 {handshake.bb = 6 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %164#5, %152 {handshake.bb = 6 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_101 {handshake.name = "sink11"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %164#6, %153 {handshake.bb = 6 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %falseResult_103 {handshake.name = "sink12"} : <i32>
    %trueResult_104, %falseResult_105 = cond_br %164#7, %result_88 {handshake.bb = 6 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %trueResult_106, %falseResult_107 = cond_br %164#8, %151 {handshake.bb = 6 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    sink %trueResult_106 {handshake.name = "sink13"} : <i32>
    %165 = merge %trueResult_90 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %166 = merge %trueResult_92 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %167 = merge %trueResult_94 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %168 = merge %trueResult_96 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %169:2 = fork [2] %168 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i32>
    %170 = merge %trueResult_98 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i32>
    %172 = merge %trueResult_100 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %173 = merge %trueResult_102 {handshake.bb = 7 : ui32, handshake.name = "merge21"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %result_108, %index_109 = control_merge [%trueResult_104]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_109 {handshake.name = "sink14"} : <i1>
    %175 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %176 = constant %175 {handshake.bb = 7 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %177 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %178 = constant %177 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %179 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %180 = constant %179 {handshake.bb = 7 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %181 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %182 = constant %181 {handshake.bb = 7 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %183 = shrui %174#1, %180 {handshake.bb = 7 : ui32, handshake.name = "shrui2"} : <i32>
    %184 = xori %174#0, %183 {handshake.bb = 7 : ui32, handshake.name = "xori7"} : <i32>
    %185 = shli %169#1, %178 {handshake.bb = 7 : ui32, handshake.name = "shli4"} : <i32>
    %186 = shli %171#1, %176 {handshake.bb = 7 : ui32, handshake.name = "shli5"} : <i32>
    %187 = xori %185, %186 {handshake.bb = 7 : ui32, handshake.name = "xori8"} : <i32>
    %188 = xori %187, %172 {handshake.bb = 7 : ui32, handshake.name = "xori9"} : <i32>
    %189 = addi %184, %188 {handshake.bb = 7 : ui32, handshake.name = "addi10"} : <i32>
    %190 = addi %189, %182 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i32>
    %191 = br %190 {handshake.bb = 7 : ui32, handshake.name = "br12"} : <i32>
    %192 = br %165 {handshake.bb = 7 : ui32, handshake.name = "br13"} : <i32>
    %193 = br %166 {handshake.bb = 7 : ui32, handshake.name = "br14"} : <i32>
    %194 = br %167 {handshake.bb = 7 : ui32, handshake.name = "br15"} : <i32>
    %195 = br %169#0 {handshake.bb = 7 : ui32, handshake.name = "br16"} : <i32>
    %196 = br %171#0 {handshake.bb = 7 : ui32, handshake.name = "br17"} : <i32>
    %197 = br %result_108 {handshake.bb = 7 : ui32, handshake.name = "br18"} : <>
    %198 = mux %206#0 [%falseResult_37, %falseResult_107, %191] {handshake.bb = 8 : ui32, handshake.name = "mux29"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %199 = mux %206#1 [%falseResult_27, %falseResult_91, %192] {handshake.bb = 8 : ui32, handshake.name = "mux30"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %200 = mux %206#2 [%falseResult_29, %falseResult_93, %193] {handshake.bb = 8 : ui32, handshake.name = "mux31"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %201:2 = fork [2] %200 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i32>
    %202 = mux %206#3 [%falseResult_31, %falseResult_95, %194] {handshake.bb = 8 : ui32, handshake.name = "mux32"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %203 = mux %206#4 [%falseResult_33, %falseResult_97, %195] {handshake.bb = 8 : ui32, handshake.name = "mux33"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %204 = mux %206#5 [%falseResult_35, %falseResult_99, %196] {handshake.bb = 8 : ui32, handshake.name = "mux34"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %205:2 = fork [2] %204 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i32>
    %result_110, %index_111 = control_merge [%falseResult_41, %falseResult_105, %197]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>] to <>, <i2>
    %206:6 = fork [6] %index_111 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i2>
    %207 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %208 = constant %207 {handshake.bb = 8 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %209 = addi %205#1, %208 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i32>
    %210 = cmpi ne, %205#0, %201#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i32>
    %211:7 = fork [7] %210 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %211#6, %209 {handshake.bb = 8 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %falseResult_113 {handshake.name = "sink15"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %211#5, %198 {handshake.bb = 8 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %211#4, %199 {handshake.bb = 8 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_118, %falseResult_119 = cond_br %211#3, %201#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %211#2, %202 {handshake.bb = 8 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %trueResult_122, %falseResult_123 = cond_br %211#1, %203 {handshake.bb = 8 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %211#0, %result_110 {handshake.bb = 8 : ui32, handshake.name = "cond_br64"} : <i1>, <>
    %212 = mux %219#0 [%falseResult_13, %falseResult_115] {handshake.bb = 9 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %213 = mux %219#1 [%falseResult_15, %falseResult_117] {handshake.bb = 9 : ui32, handshake.name = "mux36"} : <i1>, [<i32>, <i32>] to <i32>
    %214 = mux %219#2 [%falseResult_17, %falseResult_119] {handshake.bb = 9 : ui32, handshake.name = "mux37"} : <i1>, [<i32>, <i32>] to <i32>
    %215 = mux %219#3 [%falseResult_19, %falseResult_121] {handshake.bb = 9 : ui32, handshake.name = "mux38"} : <i1>, [<i32>, <i32>] to <i32>
    %216:2 = fork [2] %215 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i32>
    %217 = mux %219#4 [%falseResult_21, %falseResult_123] {handshake.bb = 9 : ui32, handshake.name = "mux39"} : <i1>, [<i32>, <i32>] to <i32>
    %218:2 = fork [2] %217 {handshake.bb = 9 : ui32, handshake.name = "fork44"} : <i32>
    %result_126, %index_127 = control_merge [%falseResult_23, %falseResult_125]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %219:5 = fork [5] %index_127 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i1>
    %220 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %221 = constant %220 {handshake.bb = 9 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %222 = addi %218#1, %221 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i32>
    %223 = cmpi ne, %218#0, %216#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi7"} : <i32>
    %224:6 = fork [6] %223 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <i1>
    %trueResult_128, %falseResult_129 = cond_br %224#5, %212 {handshake.bb = 9 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_130, %falseResult_131 = cond_br %224#4, %222 {handshake.bb = 9 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    sink %falseResult_131 {handshake.name = "sink16"} : <i32>
    %trueResult_132, %falseResult_133 = cond_br %224#3, %213 {handshake.bb = 9 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %falseResult_133 {handshake.name = "sink17"} : <i32>
    %trueResult_134, %falseResult_135 = cond_br %224#2, %214 {handshake.bb = 9 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %falseResult_135 {handshake.name = "sink18"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %224#1, %216#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %falseResult_137 {handshake.name = "sink19"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %224#0, %result_126 {handshake.bb = 9 : ui32, handshake.name = "cond_br70"} : <i1>, <>
    %225 = mux %index_141 [%12, %falseResult_129] {handshake.bb = 10 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_140, %index_141 = control_merge [%falseResult_9, %falseResult_139]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    sink %result_140 {handshake.name = "sink20"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %225, %0#2 : <i32>, <>
  }
}

