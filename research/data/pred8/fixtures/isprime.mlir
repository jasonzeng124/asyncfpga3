module {
  handshake.func @isprime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %7 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %9:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 4 : i32} : <>, <i32>
    %12 = cmpi slt, %8#1, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %14 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %13#0, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %13#3, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %15 = constant %9#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -2 : i2} : <>, <i2>
    %trueResult_8, %falseResult_9 = cond_br %13#1, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    sink %trueResult_8 {handshake.name = "sink4"} : <i2>
    %16 = extui %falseResult_9 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i2> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %13#2, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink5"} : <i32>
    %17 = merge %falseResult_67 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %18:3 = fork [3] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %19 = merge %falseResult_69 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_65]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink6"} : <i1>
    %21:2 = fork [2] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %22 = muli %18#1, %18#2 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %23 = cmpi sgt, %22, %20#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %25 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %24#0, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink7"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %24#3, %21#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %24#2, %18#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %24#1, %20#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink9"} : <i32>
    %26 = mux %29#0 [%16, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %29#1 [%falseResult_11, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result_22, %index_23 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %29:2 = fork [2] %index_23 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %30 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %31 = constant %30 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %32 = shrsi %28#1, %31 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %33 = br %26 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %35 = br %28#0 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <i32>
    %36 = br %32 {handshake.bb = 3 : ui32, handshake.name = "br3"} : <i32>
    %37 = br %result_22 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <>
    %38 = mux %44#0 [%34#1, %falseResult_35] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39:4 = fork [4] %38 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i32>
    %40 = mux %44#1 [%35, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %44#2 [%34#0, %falseResult_31] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %44#3 [%36, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43:10 = fork [10] %42 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i32>
    %result_24, %index_25 = control_merge [%37, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %44:4 = fork [4] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i1>
    %51 = cmpi sgt, %39#3, %43#9 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %52:3 = fork [3] %51 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i1>
    %cs1_7s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_7"} : <>
    %cs1_7c = constant %cs1_7s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %53 = shli %39#2, %cs1_7c {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %55 = cmpi sgt, %54#3, %43#8 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %cs1_6s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_6"} : <>
    %cs1_6c = constant %cs1_6s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %56 = shli %54#2, %cs1_6c {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %58 = select %52#2[%39#1, %54#1] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %59 = select %52#1[%54#0, %57#3] {handshake.bb = 4 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %60 = cmpi sle, %39#0, %43#7 {handshake.bb = 4 : ui32, handshake.name = "cmpi29"} : <i32>
    %61 = andi %60, %55 {handshake.bb = 4 : ui32, handshake.name = "andi0"} : <i1>
    %62 = ori %52#0, %61 {handshake.bb = 4 : ui32, handshake.name = "ori0"} : <i1>
    %63:4 = fork [4] %62 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %64 = cmpi sgt, %57#2, %43#6 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %cs1_5s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %65 = shli %57#1, %cs1_5c {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i32>
    %66:4 = fork [4] %65 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %67 = select %63#3[%58, %57#0] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %68 = select %63#2[%59, %66#3] {handshake.bb = 4 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %cs0_5s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_5"} : <>
    %cs0_5c = constant %cs0_5s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %69 = xori %63#1, %cs0_5c {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i1>
    %70 = andi %69, %64 {handshake.bb = 4 : ui32, handshake.name = "andi1"} : <i1>
    %71 = ori %63#0, %70 {handshake.bb = 4 : ui32, handshake.name = "ori1"} : <i1>
    %72:4 = fork [4] %71 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %73 = cmpi sgt, %66#2, %43#5 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %cs1_4s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %74 = shli %66#1, %cs1_4c {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i32>
    %75:4 = fork [4] %74 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %76 = select %72#3[%67, %66#0] {handshake.bb = 4 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %77 = select %72#2[%68, %75#3] {handshake.bb = 4 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %cs0_4s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_4"} : <>
    %cs0_4c = constant %cs0_4s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %78 = xori %72#1, %cs0_4c {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i1>
    %79 = andi %78, %73 {handshake.bb = 4 : ui32, handshake.name = "andi2"} : <i1>
    %80 = ori %72#0, %79 {handshake.bb = 4 : ui32, handshake.name = "ori2"} : <i1>
    %81:4 = fork [4] %80 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %82 = cmpi sgt, %75#2, %43#4 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i32>
    %cs1_3s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %83 = shli %75#1, %cs1_3c {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %85 = select %81#3[%76, %75#0] {handshake.bb = 4 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %86 = select %81#2[%77, %84#3] {handshake.bb = 4 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %cs0_3s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %87 = xori %81#1, %cs0_3c {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i1>
    %88 = andi %87, %82 {handshake.bb = 4 : ui32, handshake.name = "andi3"} : <i1>
    %89 = ori %81#0, %88 {handshake.bb = 4 : ui32, handshake.name = "ori3"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <i1>
    %91 = cmpi sgt, %84#2, %43#3 {handshake.bb = 4 : ui32, handshake.name = "cmpi8"} : <i32>
    %cs1_2s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %92 = shli %84#1, %cs1_2c {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i32>
    %93:4 = fork [4] %92 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i32>
    %94 = select %90#3[%85, %84#0] {handshake.bb = 4 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %95 = select %90#2[%86, %93#3] {handshake.bb = 4 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %cs0_2s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %96 = xori %90#1, %cs0_2c {handshake.bb = 4 : ui32, handshake.name = "xori3"} : <i1>
    %97 = andi %96, %91 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %98 = ori %90#0, %97 {handshake.bb = 4 : ui32, handshake.name = "ori4"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %100 = cmpi sgt, %93#2, %43#2 {handshake.bb = 4 : ui32, handshake.name = "cmpi9"} : <i32>
    %cs1_1s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %101 = shli %93#1, %cs1_1c {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i32>
    %102:4 = fork [4] %101 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i32>
    %103 = select %99#3[%94, %93#0] {handshake.bb = 4 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %104 = select %99#2[%95, %102#3] {handshake.bb = 4 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %cs0_1s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %105 = xori %99#1, %cs0_1c {handshake.bb = 4 : ui32, handshake.name = "xori4"} : <i1>
    %106 = andi %105, %100 {handshake.bb = 4 : ui32, handshake.name = "andi5"} : <i1>
    %107 = ori %99#0, %106 {handshake.bb = 4 : ui32, handshake.name = "ori5"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %109 = cmpi sgt, %102#2, %43#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi10"} : <i32>
    %cs1_0s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %110 = shli %102#1, %cs1_0c {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i32>
    %111 = select %108#3[%103, %102#0] {handshake.bb = 4 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %112 = select %108#2[%104, %110] {handshake.bb = 4 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %cs0_0s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %113 = xori %108#1, %cs0_0c {handshake.bb = 4 : ui32, handshake.name = "xori5"} : <i1>
    %114 = andi %113, %109 {handshake.bb = 4 : ui32, handshake.name = "andi6"} : <i1>
    %115 = ori %108#0, %114 {handshake.bb = 4 : ui32, handshake.name = "ori6"} : <i1>
    %116:6 = fork [6] %115 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %116#5, %111 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink10"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %116#4, %40 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %116#3, %41 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %116#2, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %116#1, %112 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %116#0, %43#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %117 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %119 = merge %trueResult_28 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %120 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %result_38, %index_39 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink13"} : <i1>
    %122 = cmpi slt, %118#1, %121#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i32>
    %123:4 = fork [4] %122 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %123#3, %119 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %124:2 = fork [2] %falseResult_41 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %125:2 = fork [2] %trueResult_40 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %123#2, %121#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %123#1, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %123#0, %118#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink14"} : <i32>
    %126 = mux %133#0 [%falseResult_47, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %127:3 = fork [3] %126 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i32>
    %128 = mux %133#1 [%124#1, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %129:3 = fork [3] %128 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %130 = mux %133#2 [%124#0, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %133#3 [%falseResult_43, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %132:10 = fork [10] %131 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %result_48, %index_49 = control_merge [%falseResult_45, %falseResult_57]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %133:4 = fork [4] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i1>
    %140 = cmpi slt, %129#2, %127#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi12"} : <i32>
    %141 = subi %129#1, %127#1 {handshake.bb = 6 : ui32, handshake.name = "subi0"} : <i32>
    %142 = select %140[%129#0, %141] {handshake.bb = 6 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %143:4 = fork [4] %142 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %cs3_7s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_7"} : <>
    %cs3_7c = constant %cs3_7s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_7", value = 1 : i32} : <>, <i32>
    %144 = shrsi %127#0, %cs3_7c {handshake.bb = 6 : ui32, handshake.name = "shrsi1"} : <i32>
    %145:6 = fork [6] %144 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i32>
    %146 = cmpi slt, %145#5, %132#9 {handshake.bb = 6 : ui32, handshake.name = "cmpi13"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %148 = cmpi slt, %143#3, %145#4 {handshake.bb = 6 : ui32, handshake.name = "cmpi14"} : <i32>
    %149 = subi %143#2, %145#3 {handshake.bb = 6 : ui32, handshake.name = "subi1"} : <i32>
    %150 = select %148[%143#1, %149] {handshake.bb = 6 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %151:4 = fork [4] %150 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %cs3_6s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_6"} : <>
    %cs3_6c = constant %cs3_6s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_6", value = 1 : i32} : <>, <i32>
    %152 = shrsi %145#2, %cs3_6c {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %153:5 = fork [5] %152 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %154 = cmpi slt, %153#4, %132#8 {handshake.bb = 6 : ui32, handshake.name = "cmpi15"} : <i32>
    %155 = select %147#2[%143#0, %151#3] {handshake.bb = 6 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %156 = select %147#1[%145#1, %153#3] {handshake.bb = 6 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %157 = cmpi sge, %145#0, %132#7 {handshake.bb = 6 : ui32, handshake.name = "cmpi30"} : <i32>
    %158 = andi %157, %154 {handshake.bb = 6 : ui32, handshake.name = "andi7"} : <i1>
    %159 = ori %147#0, %158 {handshake.bb = 6 : ui32, handshake.name = "ori7"} : <i1>
    %160:4 = fork [4] %159 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i1>
    %161 = cmpi slt, %151#2, %153#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi16"} : <i32>
    %162 = subi %151#1, %153#1 {handshake.bb = 6 : ui32, handshake.name = "subi2"} : <i32>
    %163 = select %161[%151#0, %162] {handshake.bb = 6 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %164:4 = fork [4] %163 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i32>
    %cs3_5s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_5"} : <>
    %cs3_5c = constant %cs3_5s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_5", value = 1 : i32} : <>, <i32>
    %165 = shrsi %153#0, %cs3_5c {handshake.bb = 6 : ui32, handshake.name = "shrsi3"} : <i32>
    %166:5 = fork [5] %165 {handshake.bb = 6 : ui32, handshake.name = "fork51"} : <i32>
    %167 = cmpi slt, %166#4, %132#6 {handshake.bb = 6 : ui32, handshake.name = "cmpi17"} : <i32>
    %168 = select %160#3[%155, %164#3] {handshake.bb = 6 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %169 = select %160#2[%156, %166#3] {handshake.bb = 6 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %cs2_5s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_5", value = true} : <>, <i1>
    %170 = xori %160#1, %cs2_5c {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i1>
    %171 = andi %170, %167 {handshake.bb = 6 : ui32, handshake.name = "andi8"} : <i1>
    %172 = ori %160#0, %171 {handshake.bb = 6 : ui32, handshake.name = "ori8"} : <i1>
    %173:4 = fork [4] %172 {handshake.bb = 6 : ui32, handshake.name = "fork52"} : <i1>
    %174 = cmpi slt, %164#2, %166#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi18"} : <i32>
    %175 = subi %164#1, %166#1 {handshake.bb = 6 : ui32, handshake.name = "subi3"} : <i32>
    %176 = select %174[%164#0, %175] {handshake.bb = 6 : ui32, handshake.name = "select30"} : <i1>, <i32>
    %177:4 = fork [4] %176 {handshake.bb = 6 : ui32, handshake.name = "fork53"} : <i32>
    %cs3_4s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_4"} : <>
    %cs3_4c = constant %cs3_4s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_4", value = 1 : i32} : <>, <i32>
    %178 = shrsi %166#0, %cs3_4c {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %179:5 = fork [5] %178 {handshake.bb = 6 : ui32, handshake.name = "fork54"} : <i32>
    %180 = cmpi slt, %179#4, %132#5 {handshake.bb = 6 : ui32, handshake.name = "cmpi19"} : <i32>
    %181 = select %173#3[%168, %177#3] {handshake.bb = 6 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %182 = select %173#2[%169, %179#3] {handshake.bb = 6 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %cs2_4s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_4", value = true} : <>, <i1>
    %183 = xori %173#1, %cs2_4c {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i1>
    %184 = andi %183, %180 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i1>
    %185 = ori %173#0, %184 {handshake.bb = 6 : ui32, handshake.name = "ori9"} : <i1>
    %186:4 = fork [4] %185 {handshake.bb = 6 : ui32, handshake.name = "fork55"} : <i1>
    %187 = cmpi slt, %177#2, %179#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi20"} : <i32>
    %188 = subi %177#1, %179#1 {handshake.bb = 6 : ui32, handshake.name = "subi4"} : <i32>
    %189 = select %187[%177#0, %188] {handshake.bb = 6 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %190:4 = fork [4] %189 {handshake.bb = 6 : ui32, handshake.name = "fork56"} : <i32>
    %cs3_3s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_3"} : <>
    %cs3_3c = constant %cs3_3s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_3", value = 1 : i32} : <>, <i32>
    %191 = shrsi %179#0, %cs3_3c {handshake.bb = 6 : ui32, handshake.name = "shrsi5"} : <i32>
    %192:5 = fork [5] %191 {handshake.bb = 6 : ui32, handshake.name = "fork57"} : <i32>
    %193 = cmpi slt, %192#4, %132#4 {handshake.bb = 6 : ui32, handshake.name = "cmpi21"} : <i32>
    %194 = select %186#3[%181, %190#3] {handshake.bb = 6 : ui32, handshake.name = "select35"} : <i1>, <i32>
    %195 = select %186#2[%182, %192#3] {handshake.bb = 6 : ui32, handshake.name = "select36"} : <i1>, <i32>
    %cs2_3s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_3", value = true} : <>, <i1>
    %196 = xori %186#1, %cs2_3c {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i1>
    %197 = andi %196, %193 {handshake.bb = 6 : ui32, handshake.name = "andi10"} : <i1>
    %198 = ori %186#0, %197 {handshake.bb = 6 : ui32, handshake.name = "ori10"} : <i1>
    %199:4 = fork [4] %198 {handshake.bb = 6 : ui32, handshake.name = "fork58"} : <i1>
    %200 = cmpi slt, %190#2, %192#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi22"} : <i32>
    %201 = subi %190#1, %192#1 {handshake.bb = 6 : ui32, handshake.name = "subi5"} : <i32>
    %202 = select %200[%190#0, %201] {handshake.bb = 6 : ui32, handshake.name = "select38"} : <i1>, <i32>
    %203:4 = fork [4] %202 {handshake.bb = 6 : ui32, handshake.name = "fork59"} : <i32>
    %cs3_2s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_2"} : <>
    %cs3_2c = constant %cs3_2s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_2", value = 1 : i32} : <>, <i32>
    %204 = shrsi %192#0, %cs3_2c {handshake.bb = 6 : ui32, handshake.name = "shrsi6"} : <i32>
    %205:5 = fork [5] %204 {handshake.bb = 6 : ui32, handshake.name = "fork60"} : <i32>
    %206 = cmpi slt, %205#4, %132#3 {handshake.bb = 6 : ui32, handshake.name = "cmpi23"} : <i32>
    %207 = select %199#3[%194, %203#3] {handshake.bb = 6 : ui32, handshake.name = "select39"} : <i1>, <i32>
    %208 = select %199#2[%195, %205#3] {handshake.bb = 6 : ui32, handshake.name = "select40"} : <i1>, <i32>
    %cs2_2s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_2", value = true} : <>, <i1>
    %209 = xori %199#1, %cs2_2c {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i1>
    %210 = andi %209, %206 {handshake.bb = 6 : ui32, handshake.name = "andi11"} : <i1>
    %211 = ori %199#0, %210 {handshake.bb = 6 : ui32, handshake.name = "ori11"} : <i1>
    %212:4 = fork [4] %211 {handshake.bb = 6 : ui32, handshake.name = "fork61"} : <i1>
    %213 = cmpi slt, %203#2, %205#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi24"} : <i32>
    %214 = subi %203#1, %205#1 {handshake.bb = 6 : ui32, handshake.name = "subi6"} : <i32>
    %215 = select %213[%203#0, %214] {handshake.bb = 6 : ui32, handshake.name = "select42"} : <i1>, <i32>
    %216:4 = fork [4] %215 {handshake.bb = 6 : ui32, handshake.name = "fork62"} : <i32>
    %cs3_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_1", value = 1 : i32} : <>, <i32>
    %217 = shrsi %205#0, %cs3_1c {handshake.bb = 6 : ui32, handshake.name = "shrsi7"} : <i32>
    %218:5 = fork [5] %217 {handshake.bb = 6 : ui32, handshake.name = "fork63"} : <i32>
    %219 = cmpi slt, %218#4, %132#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi25"} : <i32>
    %220 = select %212#3[%207, %216#3] {handshake.bb = 6 : ui32, handshake.name = "select43"} : <i1>, <i32>
    %221 = select %212#2[%208, %218#3] {handshake.bb = 6 : ui32, handshake.name = "select44"} : <i1>, <i32>
    %cs2_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_1", value = true} : <>, <i1>
    %222 = xori %212#1, %cs2_1c {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i1>
    %223 = andi %222, %219 {handshake.bb = 6 : ui32, handshake.name = "andi12"} : <i1>
    %224 = ori %212#0, %223 {handshake.bb = 6 : ui32, handshake.name = "ori12"} : <i1>
    %225:4 = fork [4] %224 {handshake.bb = 6 : ui32, handshake.name = "fork64"} : <i1>
    %226 = cmpi slt, %216#2, %218#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi26"} : <i32>
    %227 = subi %216#1, %218#1 {handshake.bb = 6 : ui32, handshake.name = "subi7"} : <i32>
    %228 = select %226[%216#0, %227] {handshake.bb = 6 : ui32, handshake.name = "select46"} : <i1>, <i32>
    %cs3_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_0", value = 1 : i32} : <>, <i32>
    %229 = shrsi %218#0, %cs3_0c {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 6 : ui32, handshake.name = "fork65"} : <i32>
    %231 = cmpi slt, %230#1, %132#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi27"} : <i32>
    %232 = select %225#3[%220, %228] {handshake.bb = 6 : ui32, handshake.name = "select47"} : <i1>, <i32>
    %233 = select %225#2[%221, %230#0] {handshake.bb = 6 : ui32, handshake.name = "select48"} : <i1>, <i32>
    %cs2_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_0", value = true} : <>, <i1>
    %234 = xori %225#1, %cs2_0c {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i1>
    %235 = andi %234, %231 {handshake.bb = 6 : ui32, handshake.name = "andi13"} : <i1>
    %236 = ori %225#0, %235 {handshake.bb = 6 : ui32, handshake.name = "ori13"} : <i1>
    %237:5 = fork [5] %236 {handshake.bb = 6 : ui32, handshake.name = "fork66"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %237#4, %232 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %237#3, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %237#2, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %237#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %237#0, %233 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink15"} : <i32>
    %238 = mux %241#0 [%125#1, %trueResult_50] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %239 = mux %241#1 [%125#0, %trueResult_52] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %240 = mux %241#2 [%trueResult_42, %trueResult_54] {handshake.bb = 7 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%trueResult_44, %trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %241:3 = fork [3] %index_61 {handshake.bb = 7 : ui32, handshake.name = "fork67"} : <i1>
    %242:3 = fork [3] %result_60 {handshake.bb = 7 : ui32, handshake.name = "fork68"} : <>
    %243 = constant %242#2 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %244 = source {handshake.bb = 7 : ui32, handshake.name = "source7"} : <>
    %245 = constant %244 {handshake.bb = 7 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %246 = cmpi eq, %238, %243 {handshake.bb = 7 : ui32, handshake.name = "cmpi28"} : <i32>
    %247:4 = fork [4] %246 {handshake.bb = 7 : ui32, handshake.name = "fork69"} : <i1>
    %248 = addi %240, %245 {handshake.bb = 7 : ui32, handshake.name = "addi0"} : <i32>
    %249 = constant %242#0 {handshake.bb = 7 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %247#0, %249 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i1>
    sink %falseResult_63 {handshake.name = "sink16"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %247#3, %242#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %247#2, %248 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink17"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %247#1, %239 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_68 {handshake.name = "sink18"} : <i32>
    %250 = mux %index_71 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_62] {handshake.bb = 8 : ui32, handshake.name = "mux13"} : <i2>, [<i1>, <i1>, <i1>, <i1>] to <i1>
    %251 = extui %250 {handshake.bb = 8 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_70, %index_71 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>, <>] to <>, <i2>
    sink %result_70 {handshake.name = "sink19"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %251, %0#1 : <i32>, <>
  }
}

