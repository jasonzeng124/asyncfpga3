module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %7 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %9 = mux %14#0 [%trueResult, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = mux %14#1 [%8, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_40]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %18 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %19 = cmpi eq, %17, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %21 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %23 = trunci %22#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %25 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink1"} : <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %cs0_0s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %28 = andi %23, %cs0_0c {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %31#0, %22#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %31#2, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = mux %35#0 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %35#1 [%trueResult_14, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34:4 = fork [4] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_18, %index_19 = control_merge [%trueResult_16, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %35:2 = fork [2] %index_19 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %cs2_4s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %46 = shrsi %32, %cs2_4c {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %47:3 = fork [3] %46 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %48 = trunci %47#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %cs2_3s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %50 = addi %34#3, %cs2_3c {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %cs3_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %51 = andi %48, %cs3_0c {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %cs4_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %53 = cmpi eq, %51, %cs4_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %54:3 = fork [3] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %cs2_2s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %55 = shrsi %47#2, %cs2_2c {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %57 = trunci %56#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %59 = addi %34#2, %43 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %cs5_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %60 = andi %57, %cs5_0c {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %cs6_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %62 = cmpi eq, %60, %cs6_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %63 = select %54#0[%56#2, %47#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %64 = select %54#1[%59, %50] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %65 = andi %54#2, %62 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %cs2_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %67 = shrsi %56#1, %cs2_1c {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %69 = trunci %68#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %cs1_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %71 = addi %34#1, %cs1_0c {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %cs7_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %72 = andi %69, %cs7_0c {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %cs8_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %74 = cmpi eq, %72, %cs8_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %75 = select %66#2[%68#2, %63] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %76 = select %66#1[%71, %64] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %77 = andi %66#0, %74 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %79 = shrsi %68#1, %cs2_0c {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %83 = addi %34#0, %45 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %cs9_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %85 = andi %81, %cs9_0c {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %86 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %87 = cmpi eq, %85, %86 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %88 = select %78#2[%80#2, %75] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %89 = select %78#1[%84#1, %76] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %90 = andi %78#0, %87 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %91:5 = fork [5] %90 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %91#4, %80#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %91#3, %84#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink3"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %91#2, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %91#1, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink4"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %91#0, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink5"} : <i32>
    %92 = mux %94#0 [%falseResult_15, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %94#1 [%falseResult_13, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_17, %falseResult_25]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %94:2 = fork [2] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i1>
    %95 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %96 = constant %95 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %97 = addi %93, %96 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %98 = br %92 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %99 = br %97 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %100 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <>
    %101 = merge %trueResult_4 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i32>
    %102 = merge %trueResult_6 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_8]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_33 {handshake.name = "sink6"} : <i1>
    %103 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %104 = constant %103 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %105 = shrsi %101, %104 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %106 = br %102 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %107 = br %105 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %108 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %109 = mux %112#0 [%98, %106] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %112#1 [%99, %107] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %111:2 = fork [2] %110 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i32>
    %result_34, %index_35 = control_merge [%100, %108]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %112:2 = fork [2] %index_35 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i1>
    %cs10_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %cs10_1c = constant %cs10_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %116 = addi %109, %cs10_1c {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %cs10_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %117 = cmpi sgt, %111#1, %cs10_0c {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %118#2, %111#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink7"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %118#1, %116 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %118#0, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %119 = mux %index_43 [%7, %falseResult_39] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_42, %index_43 = control_merge [%falseResult_3, %falseResult_41]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_42 {handshake.name = "sink8"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %119, %0#1 : <i32>, <>
  }
}

