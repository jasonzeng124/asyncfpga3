module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6:6 = fork [6] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#5, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %6#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %8 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %6#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %11 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %12 = extui %11 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %13 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %14 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %17 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink4"} : <i1>
    %18:5 = fork [5] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %19 = constant %18#4 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %25 = addi %15#2, %24 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %27 = cmpi ult, %25, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28:8 = fork [8] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %29 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %30 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %32 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %28#2, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %33 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %34 = extui %33 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %28#7, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %35 = constant %18#2 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %28#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %36 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %37 = extui %36 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %28#6, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %28#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i2>
    %trueResult_22, %falseResult_23 = cond_br %28#5, %18#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %28#4, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %38 = merge %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %39 = merge %falseResult_25 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %40 = merge %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i2>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %42 = extui %41#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %result_26, %index_27 = control_merge [%falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_27 {handshake.name = "sink10"} : <i1>
    %43:5 = fork [5] %result_26 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %44 = constant %43#4 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %45 = subi %39, %42 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %46 = constant %43#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %47 = br %46 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %49 = constant %43#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %50 = br %49 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i27>
    %51 = extsi %50 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %53 = br %38 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %54 = constant %43#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %55 = br %54 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i30>
    %56 = extsi %55 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %58 = br %44 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %59 = br %41#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i2>
    %60 = br %45 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %61 = br %43#3 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %62 = mux %73#1 [%48, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = mux %73#2 [%52, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %65 = mux %73#3 [%53, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %73#4 [%57, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %68 = mux %73#5 [%58, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %70 = mux %73#0 [%59, %trueResult_40] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i2>, <i2>] to <i2>
    %71 = mux %73#6 [%60, %trueResult_42] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result_28, %index_29 = control_merge [%61, %trueResult_44]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %73:7 = fork [7] %index_29 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %78:4 = fork [4] %77 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %79 = xori %67#1, %69#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %80 = addi %65, %79 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %81 = shrui %64#3, %78#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %82 = addi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %84 = xori %69#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %85 = addi %67#0, %84 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %86 = shrui %83#3, %78#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %87 = addi %85, %86 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %89 = xori %64#1, %83#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %90 = addi %69#0, %89 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %91 = shrui %88#2, %78#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %92 = addi %90, %91 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %94 = xori %83#1, %88#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %95 = addi %64#0, %94 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %96 = shrui %93#1, %78#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %97 = addi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %98 = addi %62, %75 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %100 = cmpi ne, %99#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %101:8 = fork [8] %100 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %101#7, %99#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink11"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %101#6, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %102:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %101#5, %83#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %103:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %101#4, %88#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %104:2 = fork [2] %falseResult_37 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %101#3, %93#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %105:2 = fork [2] %falseResult_39 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %101#0, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %trueResult_42, %falseResult_43 = cond_br %101#2, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink12"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %101#1, %result_28 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %106 = mux %116#1 [%31#0, %105#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %116#2 [%31#1, %103#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %116#3 [%31#2, %104#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %116#4 [%31#3, %102#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %116#5 [%34, %102#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %116#6 [%trueResult_14, %103#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %116#7 [%37, %104#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %116#8 [%trueResult_18, %105#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %116#0 [%trueResult_20, %falseResult_41] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %115:2 = fork [2] %114 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i2>
    %result_46, %index_47 = control_merge [%trueResult_22, %falseResult_45]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %116:9 = fork [9] %index_47 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %117:3 = fork [3] %result_46 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %118 = constant %117#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i2} : <>, <i2>
    %119 = cmpi ne, %115#1, %118 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %120:11 = fork [11] %119 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %120#1, %110 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink13"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %120#2, %111 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink14"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %120#3, %112 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink15"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %120#4, %113 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink16"} : <i32>
    %121 = constant %117#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_56, %falseResult_57 = cond_br %120#10, %121 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_57 {handshake.name = "sink17"} : <i1>
    %122 = extui %trueResult_56 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_58, %falseResult_59 = cond_br %120#0, %115#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink18"} : <i2>
    %trueResult_60, %falseResult_61 = cond_br %120#5, %117#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %120#6, %106 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink19"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %120#7, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink20"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %120#8, %107 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink21"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %120#9, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_68 {handshake.name = "sink22"} : <i32>
    %123 = mux %134#1 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %124:2 = fork [2] %123 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %125 = mux %134#2 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %134#3 [%trueResult_52, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %127:2 = fork [2] %126 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %128 = mux %134#4 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %129:2 = fork [2] %128 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %130 = mux %134#5 [%122, %trueResult_80] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %134#0 [%trueResult_58, %trueResult_82] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i2>
    %133 = extui %132#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i2> to <i32>
    %result_70, %index_71 = control_merge [%trueResult_60, %trueResult_84]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %134:6 = fork [6] %index_71 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %135 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %136 = constant %135 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %137 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %138 = constant %137 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %139 = xori %127#1, %129#1 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %140 = addi %125, %139 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %141 = shrui %124#1, %138 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %142 = addi %140, %141 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %143 = addi %130, %136 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %145 = cmpi ne, %144#1, %133 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %146:7 = fork [7] %145 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %146#6, %142 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %146#5, %127#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %146#4, %129#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %146#3, %124#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %146#2, %144#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_81 {handshake.name = "sink23"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %146#0, %132#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i2>
    sink %falseResult_83 {handshake.name = "sink24"} : <i2>
    %trueResult_84, %falseResult_85 = cond_br %146#1, %result_70 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %147 = mux %151#0 [%falseResult_5, %falseResult_63, %falseResult_79] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %148 = mux %151#1 [%9, %falseResult_65, %falseResult_77] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %149 = mux %151#2 [%falseResult, %falseResult_67, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %150 = mux %151#3 [%12, %falseResult_69, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_86, %index_87 = control_merge [%falseResult_3, %falseResult_61, %falseResult_85]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %151:4 = fork [4] %index_87 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i2>
    sink %result_86 {handshake.name = "sink25"} : <>
    %152 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %153 = constant %152 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %154 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %155 = constant %154 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %156 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %157 = constant %156 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 3 : i32} : <>, <i32>
    %158 = shli %148, %155 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %159 = shli %147, %153 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %160 = xori %158, %159 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    %161 = shli %150, %157 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %162 = xori %160, %161 {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i32>
    %163 = xori %162, %149 {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %163, %0#2 : <i32>, <>
  }
}

