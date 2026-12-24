module {
  handshake.func @nest3(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -56507 : i17} : <>, <i17>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i17>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i17> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i17> to <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %urcmpi70s = source {handshake.bb = 0 : ui32, handshake.name = "sourceurcmpi70"} : <>
    %urcmpi70c = constant %urcmpi70s {handshake.bb = 0 : ui32, handshake.name = "constanturcmpi70", value = -1 : i32} : <>, <i32>
    %urcmpi70d = addi %1#0, %urcmpi70c {handshake.bb = 0 : ui32, handshake.name = "addiurcmpi70"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %urcmpi70d {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %10 = mux %15#0 [%7, %trueResult_114] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %15#1 [%9, %trueResult_116] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %15#2 [%trueResult_2, %trueResult_118] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %15#3 [%trueResult_4, %trueResult_120] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_122]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#2 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %18 = cmpi sgt, %14#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19:6 = fork [6] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_8, %falseResult_9 = cond_br %19#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_9 {handshake.name = "sink3"} : <i1>
    %21 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %19#5, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %19#4, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %19#3, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %19#2, %11 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %19#1, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %22 = mux %29#0 [%21, %trueResult_100] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %24 = mux %29#1 [%trueResult_10, %trueResult_102] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %29#2 [%trueResult_12, %trueResult_104] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %29#3 [%trueResult_14, %trueResult_106] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %29#4 [%trueResult_16, %trueResult_108] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_110]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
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
    %trueResult_22, %falseResult_23 = cond_br %39#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %39#2, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %39#3, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %39#4, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %39#5, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %39#0, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_33 {handshake.name = "sink4"} : <i2>
    %trueResult_34, %falseResult_35 = cond_br %39#6, %result_20 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %40 = merge %trueResult_22 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %41 = merge %trueResult_24 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %42 = merge %trueResult_26 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %43 = merge %trueResult_28 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %44 = merge %trueResult_30 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %45 = merge %trueResult_32 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i2>
    %46:3 = fork [3] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i2>
    %47 = extui %46#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i2> to <i4>
    %48 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = -1 : i4} : <>, <i4>
    %49 = trunci %46#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i2> to <i1>
    %50 = constant %53#1 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = true} : <>, <i1>
    %result_36, %index_37 = control_merge [%trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink5"} : <i1>
    %51:2 = fork [2] %result_36 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %55 = addi %47, %48 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i4>
    %56 = andi %49, %50 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %57 = constant %53#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i4} : <>, <i4>
    %58 = cmpi ult, %55, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i4>
    %59:9 = fork [9] %58 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %60 = constant %51#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %59#7, %60 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink6"} : <i1>
    %61:2 = fork [2] %trueResult_38 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %62 = extui %61#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i1> to <i3>
    %63 = extui %61#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %59#1, %44 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %59#2, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %59#3, %41 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %59#4, %42 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %59#5, %43 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %59#8, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %59#6, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %59#0, %46#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br34"} : <i1>, <i2>
    sink %trueResult_54 {handshake.name = "sink7"} : <i2>
    %64 = merge %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %65 = merge %falseResult_45 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %66 = merge %falseResult_47 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %67 = merge %falseResult_49 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %68 = merge %falseResult_41 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %69 = merge %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i2>
    %70 = extui %69 {handshake.bb = 4 : ui32, handshake.name = "extui7"} : <i2> to <i3>
    %71 = merge %falseResult_51 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i1>
    %72:2 = fork [2] %71 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %73 = extui %72#0 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i3>
    %result_56, %index_57 = control_merge [%falseResult_53]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_57 {handshake.name = "sink8"} : <i1>
    %74:2 = fork [2] %result_56 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <>
    %75 = subi %70, %73 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i3>
    %76 = constant %74#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %77 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i1>
    %78 = extui %77 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %79 = br %68 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %80 = br %64 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %81 = br %65 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %82 = br %66 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %83 = br %67 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %84 = br %72#1 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i1>
    %85 = br %75 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i3>
    %86 = br %74#1 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <>
    %87 = mux %101#2 [%78, %trueResult_60] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %88:3 = fork [3] %87 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i32>
    %89 = mux %101#3 [%79, %trueResult_62] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %90:2 = fork [2] %89 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i32>
    %91 = mux %101#4 [%80, %trueResult_64] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %101#5 [%81, %trueResult_66] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %101#6 [%82, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %94:3 = fork [3] %93 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %95 = mux %101#7 [%83, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %96:3 = fork [3] %95 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i32>
    %97 = mux %101#1 [%84, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i1>, <i1>] to <i1>
    %98 = mux %101#0 [%85, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %99:2 = fork [2] %98 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %100 = extsi %99#1 {handshake.bb = 5 : ui32, handshake.name = "extsi0"} : <i3> to <i32>
    %result_58, %index_59 = control_merge [%86, %trueResult_76]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %101:8 = fork [8] %index_59 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %102 = source {handshake.bb = 5 : ui32, handshake.name = "source4"} : <>
    %103 = constant %102 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %104:3 = fork [3] %103 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %105 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %106 = constant %105 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %108 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %109 = constant %108 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 5 : i32} : <>, <i32>
    %110:2 = fork [2] %109 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %111 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %112 = constant %111 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %113:3 = fork [3] %112 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %114 = shrui %90#1, %110#1 {handshake.bb = 5 : ui32, handshake.name = "shrui0"} : <i32>
    %115 = xori %90#0, %114 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %116 = shli %94#2, %107#1 {handshake.bb = 5 : ui32, handshake.name = "shli0"} : <i32>
    %117 = shli %96#2, %104#2 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %118 = xori %116, %117 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %119 = xori %118, %88#2 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %120 = addi %115, %119 {handshake.bb = 5 : ui32, handshake.name = "addi1"} : <i32>
    %121 = addi %120, %113#2 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %123 = addi %88#1, %113#1 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i32>
    %124 = shrui %122#1, %110#0 {handshake.bb = 5 : ui32, handshake.name = "shrui1"} : <i32>
    %125 = xori %122#0, %124 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %126 = shli %94#1, %107#0 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %127 = shli %96#1, %104#1 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %128 = xori %126, %127 {handshake.bb = 5 : ui32, handshake.name = "xori5"} : <i32>
    %129 = xori %128, %123 {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i32>
    %130 = addi %125, %129 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i32>
    %131 = addi %130, %113#0 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %132 = addi %88#0, %104#0 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %134 = cmpi ne, %133#1, %100 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %135:9 = fork [9] %134 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %135#8, %133#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %136 = trunci %falseResult_61 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %trueResult_62, %falseResult_63 = cond_br %135#7, %131 {handshake.bb = 5 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %137:2 = fork [2] %falseResult_63 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %135#6, %91 {handshake.bb = 5 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %135#5, %92 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %135#4, %94#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %135#3, %96#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %135#1, %97 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i1>
    %trueResult_74, %falseResult_75 = cond_br %135#0, %99#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i3>
    sink %falseResult_75 {handshake.name = "sink9"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %135#2, %result_58 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <>
    %138 = mux %146#2 [%63, %137#1] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %146#0 [%62, %136] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %140 = mux %146#3 [%trueResult_40, %137#0] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = mux %146#4 [%trueResult_42, %falseResult_65] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = mux %146#5 [%trueResult_44, %falseResult_67] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = mux %146#6 [%trueResult_46, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %146#7 [%trueResult_48, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %146#1 [%trueResult_50, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i1>, [<i1>, <i1>] to <i1>
    %result_78, %index_79 = control_merge [%trueResult_52, %falseResult_77]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %146:8 = fork [8] %index_79 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %147 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %148 = constant %147 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %149 = cmpi ne, %145, %148 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i1>
    %150:8 = fork [8] %149 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %150#1, %141 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %150#2, %142 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %150#3, %143 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %150#4, %144 {handshake.bb = 6 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %150#0, %139 {handshake.bb = 6 : ui32, handshake.name = "cond_br48"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink10"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %150#5, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %falseResult_91 {handshake.name = "sink11"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %150#6, %result_78 {handshake.bb = 6 : ui32, handshake.name = "cond_br50"} : <i1>, <>
    %trueResult_94, %falseResult_95 = cond_br %150#7, %138 {handshake.bb = 6 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_94 {handshake.name = "sink12"} : <i32>
    %151 = merge %trueResult_80 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i32>
    %152 = merge %trueResult_82 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i32>
    %153 = merge %trueResult_84 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %154:2 = fork [2] %153 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i32>
    %155 = merge %trueResult_86 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i32>
    %157 = merge %trueResult_88 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i3>
    %158 = extsi %157 {handshake.bb = 7 : ui32, handshake.name = "extsi1"} : <i3> to <i32>
    %159 = merge %trueResult_90 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i32>
    %result_96, %index_97 = control_merge [%trueResult_92]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_97 {handshake.name = "sink13"} : <i1>
    %161 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %162 = constant %161 {handshake.bb = 7 : ui32, handshake.name = "constant20", value = 2 : i32} : <>, <i32>
    %163 = source {handshake.bb = 7 : ui32, handshake.name = "source10"} : <>
    %164 = constant %163 {handshake.bb = 7 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %165 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %166 = constant %165 {handshake.bb = 7 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %167 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %168 = constant %167 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %169 = shrui %160#1, %166 {handshake.bb = 7 : ui32, handshake.name = "shrui2"} : <i32>
    %170 = xori %160#0, %169 {handshake.bb = 7 : ui32, handshake.name = "xori7"} : <i32>
    %171 = shli %154#1, %164 {handshake.bb = 7 : ui32, handshake.name = "shli4"} : <i32>
    %172 = shli %156#1, %162 {handshake.bb = 7 : ui32, handshake.name = "shli5"} : <i32>
    %173 = xori %171, %172 {handshake.bb = 7 : ui32, handshake.name = "xori8"} : <i32>
    %174 = xori %173, %158 {handshake.bb = 7 : ui32, handshake.name = "xori9"} : <i32>
    %175 = addi %170, %174 {handshake.bb = 7 : ui32, handshake.name = "addi7"} : <i32>
    %176 = addi %175, %168 {handshake.bb = 7 : ui32, handshake.name = "addi8"} : <i32>
    %177 = br %176 {handshake.bb = 7 : ui32, handshake.name = "br11"} : <i32>
    %178 = br %151 {handshake.bb = 7 : ui32, handshake.name = "br12"} : <i32>
    %179 = br %152 {handshake.bb = 7 : ui32, handshake.name = "br13"} : <i32>
    %180 = br %154#0 {handshake.bb = 7 : ui32, handshake.name = "br14"} : <i32>
    %181 = br %156#0 {handshake.bb = 7 : ui32, handshake.name = "br15"} : <i32>
    %182 = br %result_96 {handshake.bb = 7 : ui32, handshake.name = "br16"} : <>
    %183 = mux %189#0 [%falseResult_31, %falseResult_95, %177] {handshake.bb = 8 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %184 = mux %189#1 [%falseResult_23, %falseResult_81, %178] {handshake.bb = 8 : ui32, handshake.name = "mux26"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %185 = mux %189#2 [%falseResult_25, %falseResult_83, %179] {handshake.bb = 8 : ui32, handshake.name = "mux27"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %186:2 = fork [2] %185 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <i32>
    %187 = mux %189#3 [%falseResult_27, %falseResult_85, %180] {handshake.bb = 8 : ui32, handshake.name = "mux28"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %188 = mux %189#4 [%falseResult_29, %falseResult_87, %181] {handshake.bb = 8 : ui32, handshake.name = "mux29"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_98, %index_99 = control_merge [%falseResult_35, %falseResult_93, %182]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>] to <>, <i2>
    %189:5 = fork [5] %index_99 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i2>
    %190 = source {handshake.bb = 8 : ui32, handshake.name = "source13"} : <>
    %191 = constant %190 {handshake.bb = 8 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %192 = addi %188, %191 {handshake.bb = 8 : ui32, handshake.name = "addi9"} : <i32>
    %193:2 = fork [2] %192 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i32>
    %194 = cmpi ne, %193#1, %186#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i32>
    %195:6 = fork [6] %194 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_100, %falseResult_101 = cond_br %195#5, %193#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %falseResult_101 {handshake.name = "sink14"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %195#4, %183 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %195#3, %184 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %195#2, %186#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %195#1, %187 {handshake.bb = 8 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_110, %falseResult_111 = cond_br %195#0, %result_98 {handshake.bb = 8 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %196 = mux %201#0 [%falseResult_11, %falseResult_103] {handshake.bb = 9 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %197 = mux %201#1 [%falseResult_13, %falseResult_105] {handshake.bb = 9 : ui32, handshake.name = "mux31"} : <i1>, [<i32>, <i32>] to <i32>
    %198:2 = fork [2] %197 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %199 = mux %201#2 [%falseResult_15, %falseResult_107] {handshake.bb = 9 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %201#3 [%falseResult_17, %falseResult_109] {handshake.bb = 9 : ui32, handshake.name = "mux33"} : <i1>, [<i32>, <i32>] to <i32>
    %result_112, %index_113 = control_merge [%falseResult_19, %falseResult_111]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %201:4 = fork [4] %index_113 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %202 = source {handshake.bb = 9 : ui32, handshake.name = "source14"} : <>
    %203 = constant %202 {handshake.bb = 9 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %urcmpi7f:2 = fork [2] %200 {handshake.bb = 9 : ui32, handshake.name = "forkurcmpi7f"} : <i32>
    %204 = addi %urcmpi7f#0, %203 {handshake.bb = 9 : ui32, handshake.name = "addi10"} : <i32>
    %206 = cmpi ne, %urcmpi7f#1, %198#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi7"} : <i32>
    %207:5 = fork [5] %206 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i1>
    %trueResult_114, %falseResult_115 = cond_br %207#4, %196 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %207#3, %204 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink15"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %207#2, %198#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %falseResult_119 {handshake.name = "sink16"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %207#1, %199 {handshake.bb = 9 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_121 {handshake.name = "sink17"} : <i32>
    %trueResult_122, %falseResult_123 = cond_br %207#0, %result_112 {handshake.bb = 9 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %208 = mux %index_125 [%6, %falseResult_115] {handshake.bb = 10 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %result_124, %index_125 = control_merge [%falseResult_7, %falseResult_123]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    sink %result_124 {handshake.name = "sink18"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %208, %0#2 : <i32>, <>
  }
}

