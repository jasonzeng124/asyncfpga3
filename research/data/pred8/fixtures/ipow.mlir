module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = mux %17#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %17#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %15 = mux %17#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %26 = andi %13, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %28 = cmpi eq, %26, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = muli %16#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = select %28[%16#0, %29] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %32 = muli %10#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %cs1_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %cs1_7c = constant %cs1_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %34 = shrsi %12#1, %cs1_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %36 = trunci %35#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %38 = cmpi sgt, %35#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %40 = andi %36, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %42 = cmpi eq, %40, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %43 = muli %31#2, %33#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %44 = select %42[%31#1, %43] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %46 = muli %33#1, %33#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %cs1_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %cs1_6c = constant %cs1_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %48 = shrsi %35#2, %cs1_6c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %52 = cmpi sgt, %49#3, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %53 = select %39#3[%45#2, %31#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %54 = select %39#2[%47#3, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %55 = select %39#1[%49#2, %35#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %56 = andi %39#0, %52 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %57:4 = fork [4] %56 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %58 = andi %50, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %60 = cmpi eq, %58, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %61 = muli %45#1, %47#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %62 = select %60[%45#0, %61] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %64 = muli %47#0, %47#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %65:4 = fork [4] %64 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %66 = shrsi %49#1, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %70 = cmpi sgt, %67#3, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %71 = select %57#3[%63#2, %53] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %72 = select %57#2[%65#3, %54] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %73 = select %57#1[%67#2, %55] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %74 = andi %57#0, %70 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %75:4 = fork [4] %74 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %cs8_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %76 = andi %68, %cs8_0c {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %cs9_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %78 = cmpi eq, %76, %cs9_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %79 = muli %63#1, %65#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %80 = select %78[%63#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %82 = muli %65#0, %65#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %84 = shrsi %67#1, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %86 = trunci %85#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %88 = cmpi sgt, %85#3, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %89 = select %75#3[%81#2, %71] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %90 = select %75#2[%83#3, %72] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %91 = select %75#1[%85#2, %73] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %92 = andi %75#0, %88 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %cs10_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %94 = andi %86, %cs10_0c {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %cs11_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %96 = cmpi eq, %94, %cs11_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %97 = muli %81#1, %83#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %98 = select %96[%81#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %99:3 = fork [3] %98 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %100 = muli %83#0, %83#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %102 = shrsi %85#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %106 = cmpi sgt, %103#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %107 = select %93#3[%99#2, %89] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %108 = select %93#2[%101#3, %90] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %109 = select %93#1[%103#2, %91] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %110 = andi %93#0, %106 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %cs12_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %112 = andi %104, %cs12_0c {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %cs13_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %114 = cmpi eq, %112, %cs13_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %115 = muli %99#1, %101#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %116 = select %114[%99#0, %115] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %117:3 = fork [3] %116 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %118 = muli %101#0, %101#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %119:4 = fork [4] %118 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %120 = shrsi %103#1, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %121:4 = fork [4] %120 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %122 = trunci %121#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %124 = cmpi sgt, %121#3, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %125 = select %111#3[%117#2, %107] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %126 = select %111#2[%119#3, %108] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %127 = select %111#1[%121#2, %109] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %128 = andi %111#0, %124 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %129:4 = fork [4] %128 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %cs14_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %130 = andi %122, %cs14_0c {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %cs15_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %132 = cmpi eq, %130, %cs15_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %133 = muli %117#1, %119#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %134 = select %132[%117#0, %133] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %136 = muli %119#0, %119#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %137:4 = fork [4] %136 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %138 = shrsi %121#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %139:4 = fork [4] %138 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %140 = trunci %139#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %141 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %142 = cmpi sgt, %139#3, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %143 = select %129#3[%135#2, %125] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %144 = select %129#2[%137#3, %126] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %145 = select %129#1[%139#2, %127] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %146 = andi %129#0, %142 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %148 = andi %140, %141 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %149 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %150 = cmpi eq, %148, %149 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %151 = muli %135#1, %137#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %152 = select %150[%135#0, %151] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %153 = muli %137#0, %137#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %154 = shrsi %139#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %156 = cmpi sgt, %155#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %157 = select %147#3[%152, %143] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %158 = select %147#2[%153, %144] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %159 = select %147#1[%155#0, %145] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %160 = andi %147#0, %156 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %161:4 = fork [4] %160 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %161#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %161#2, %159 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %161#1, %157 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %161#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %162 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %162, %0#1 : <i32>, <>
  }
}

