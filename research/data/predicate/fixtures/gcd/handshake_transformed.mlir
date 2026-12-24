module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %6 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %11 = cmpi eq, %8#1, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %12#2, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %12#0, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %13 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %15 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink3"} : <i1>
    %17:3 = fork [3] %result_10 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %19 = ori %14#1, %16#1 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i32>
    %20 = trunci %19 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %21 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %22 = andi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %23 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %24 = cmpi eq, %22, %23 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %25#0, %14#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %25#1, %16#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %26 = constant %17#1 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %25#3, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %27 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %25#2, %17#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %29 = mux %33#0 [%trueResult_12, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %33#1 [%trueResult_14, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %33#2 [%28, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %32:4 = fork [4] %31 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %33:3 = fork [3] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %cs0_8s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_8"} : <>
    %cs0_8c = constant %cs0_8s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_8", value = 1 : i32} : <>, <i32>
    %46 = shrsi %29, %cs0_8c {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %47:3 = fork [3] %46 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %cs0_7s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_7"} : <>
    %cs0_7c = constant %cs0_7s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_7", value = 1 : i32} : <>, <i32>
    %48 = shrsi %30, %cs0_7c {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %49:3 = fork [3] %48 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %cs0_6s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_6"} : <>
    %cs0_6c = constant %cs0_6s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_6", value = 1 : i32} : <>, <i32>
    %50 = addi %32#3, %cs0_6c {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %51 = ori %47#2, %49#2 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %52 = trunci %51 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs1_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %54 = andi %52, %cs1_0c {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = false} : <>, <i1>
    %56 = cmpi eq, %54, %cs2_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %57:4 = fork [4] %56 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %cs0_5s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_5"} : <>
    %cs0_5c = constant %cs0_5s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_5", value = 1 : i32} : <>, <i32>
    %58 = shrsi %47#1, %cs0_5c {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %59:3 = fork [3] %58 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %cs0_4s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_4"} : <>
    %cs0_4c = constant %cs0_4s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_4", value = 1 : i32} : <>, <i32>
    %60 = shrsi %49#1, %cs0_4c {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %62 = addi %32#2, %41 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %63 = ori %59#2, %61#2 {handshake.bb = 3 : ui32, handshake.name = "ori2"} : <i32>
    %64 = trunci %63 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %cs3_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = true} : <>, <i1>
    %66 = andi %64, %cs3_0c {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %cs4_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %68 = cmpi eq, %66, %cs4_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i1>
    %69 = select %57#0[%59#1, %47#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %70 = select %57#1[%61#1, %49#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %71 = select %57#2[%62, %50] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %72 = andi %57#3, %68 {handshake.bb = 3 : ui32, handshake.name = "andi17"} : <i1>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %cs0_3s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_3", value = 1 : i32} : <>, <i32>
    %74 = shrsi %59#0, %cs0_3c {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %cs0_2s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_2", value = 1 : i32} : <>, <i32>
    %76 = shrsi %61#0, %cs0_2c {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %77:3 = fork [3] %76 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %78 = addi %32#1, %43 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %79 = ori %75#2, %77#2 {handshake.bb = 3 : ui32, handshake.name = "ori3"} : <i32>
    %80 = trunci %79 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %cs5_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %82 = andi %80, %cs5_0c {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %cs6_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %84 = cmpi eq, %82, %cs6_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i1>
    %85 = select %73#3[%75#1, %69] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %86 = select %73#2[%77#1, %70] {handshake.bb = 3 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %87 = select %73#1[%78, %71] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %88 = andi %73#0, %84 {handshake.bb = 3 : ui32, handshake.name = "andi18"} : <i1>
    %89:4 = fork [4] %88 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %cs0_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_1", value = 1 : i32} : <>, <i32>
    %90 = shrsi %75#0, %cs0_1c {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %cs0_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_0", value = 1 : i32} : <>, <i32>
    %92 = shrsi %77#0, %cs0_0c {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %94 = addi %32#0, %45 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %95 = ori %91#1, %93#1 {handshake.bb = 3 : ui32, handshake.name = "ori4"} : <i32>
    %96 = trunci %95 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %97 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = true} : <>, <i1>
    %98 = andi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i1>
    %99 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %100 = cmpi eq, %98, %99 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i1>
    %101 = select %89#3[%91#0, %85] {handshake.bb = 3 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %102 = select %89#2[%93#0, %86] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %103 = select %89#1[%94, %87] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %104 = andi %89#0, %100 {handshake.bb = 3 : ui32, handshake.name = "andi19"} : <i1>
    %105:4 = fork [4] %104 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %105#3, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %105#2, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %105#1, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %105#0, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %106 = mux %109#0 [%27, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %109#1 [%falseResult_15, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %109#2 [%falseResult_13, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_19, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %109:3 = fork [3] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %110 = br %108 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %111 = br %106 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %112 = br %107 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %113 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %114 = mux %120#0 [%110, %falseResult_43] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %115:4 = fork [4] %114 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %118 = mux %120#1 [%111, %falseResult_37] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = mux %120#2 [%112, %falseResult_39] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%113, %falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %120:3 = fork [3] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %124 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %128 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %cs9_7s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_7"} : <>
    %cs9_7c = constant %cs9_7s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_7", value = 1 : i32} : <>, <i32>
    %130 = cmpi slt, %115#3, %cs9_7c {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %cs7_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %131 = andi %116, %cs7_0c {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %cs10_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs10_0", value = false} : <>, <i1>
    %133 = cmpi ne, %131, %cs10_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i1>
    %134 = ori %133, %130 {handshake.bb = 5 : ui32, handshake.name = "ori5"} : <i1>
    %135:4 = fork [4] %134 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %cs9_6s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_6"} : <>
    %cs9_6c = constant %cs9_6s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_6", value = 1 : i32} : <>, <i32>
    %136 = shrsi %115#2, %cs9_6c {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %137:5 = fork [5] %136 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %138 = trunci %137#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %cs9_5s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_5"} : <>
    %cs9_5c = constant %cs9_5s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_5", value = 1 : i32} : <>, <i32>
    %140 = cmpi slt, %137#4, %cs9_5c {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %cs11_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs11_0", value = true} : <>, <i1>
    %141 = andi %138, %cs11_0c {handshake.bb = 5 : ui32, handshake.name = "andi6"} : <i1>
    %cs12_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs12_0", value = false} : <>, <i1>
    %143 = cmpi ne, %141, %cs12_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi10"} : <i1>
    %144 = ori %143, %140 {handshake.bb = 5 : ui32, handshake.name = "ori6"} : <i1>
    %cs9_4s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_4"} : <>
    %cs9_4c = constant %cs9_4s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_4", value = 1 : i32} : <>, <i32>
    %145 = shrsi %137#3, %cs9_4c {handshake.bb = 5 : ui32, handshake.name = "shrsi9"} : <i32>
    %146:5 = fork [5] %145 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %147 = trunci %146#0 {handshake.bb = 5 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %149 = select %135#3[%115#1, %137#2] {handshake.bb = 5 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %150 = select %135#2[%137#1, %146#4] {handshake.bb = 5 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %cs8_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_2"} : <>
    %cs8_2c = constant %cs8_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_2", value = true} : <>, <i1>
    %151 = xori %135#1, %cs8_2c {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i1>
    %152 = andi %151, %144 {handshake.bb = 5 : ui32, handshake.name = "andi20"} : <i1>
    %153 = ori %135#0, %152 {handshake.bb = 5 : ui32, handshake.name = "ori17"} : <i1>
    %154:4 = fork [4] %153 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i1>
    %cs9_3s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_3"} : <>
    %cs9_3c = constant %cs9_3s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_3", value = 1 : i32} : <>, <i32>
    %155 = cmpi slt, %146#3, %cs9_3c {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i32>
    %cs13_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs13_0", value = true} : <>, <i1>
    %156 = andi %147, %cs13_0c {handshake.bb = 5 : ui32, handshake.name = "andi7"} : <i1>
    %cs14_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs14_0", value = false} : <>, <i1>
    %158 = cmpi ne, %156, %cs14_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi12"} : <i1>
    %159 = ori %158, %155 {handshake.bb = 5 : ui32, handshake.name = "ori7"} : <i1>
    %cs9_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_2"} : <>
    %cs9_2c = constant %cs9_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_2", value = 1 : i32} : <>, <i32>
    %160 = shrsi %146#2, %cs9_2c {handshake.bb = 5 : ui32, handshake.name = "shrsi10"} : <i32>
    %161:5 = fork [5] %160 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %162 = trunci %161#0 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %163 = constant %124 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = true} : <>, <i1>
    %164 = select %154#3[%149, %146#1] {handshake.bb = 5 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %165 = select %154#2[%150, %161#4] {handshake.bb = 5 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %cs8_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_1"} : <>
    %cs8_1c = constant %cs8_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_1", value = true} : <>, <i1>
    %166 = xori %154#1, %cs8_1c {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i1>
    %167 = andi %166, %159 {handshake.bb = 5 : ui32, handshake.name = "andi21"} : <i1>
    %168 = ori %154#0, %167 {handshake.bb = 5 : ui32, handshake.name = "ori18"} : <i1>
    %169:4 = fork [4] %168 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i1>
    %cs9_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_1"} : <>
    %cs9_1c = constant %cs9_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_1", value = 1 : i32} : <>, <i32>
    %170 = cmpi slt, %161#3, %cs9_1c {handshake.bb = 5 : ui32, handshake.name = "cmpi13"} : <i32>
    %171 = andi %162, %163 {handshake.bb = 5 : ui32, handshake.name = "andi8"} : <i1>
    %172 = constant %128 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %173 = cmpi ne, %171, %172 {handshake.bb = 5 : ui32, handshake.name = "cmpi14"} : <i1>
    %174 = ori %173, %170 {handshake.bb = 5 : ui32, handshake.name = "ori8"} : <i1>
    %cs9_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_0", value = 1 : i32} : <>, <i32>
    %175 = shrsi %161#2, %cs9_0c {handshake.bb = 5 : ui32, handshake.name = "shrsi11"} : <i32>
    %176 = select %169#3[%164, %161#1] {handshake.bb = 5 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %177 = select %169#2[%165, %175] {handshake.bb = 5 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %cs8_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %178 = xori %169#1, %cs8_0c {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i1>
    %179 = andi %178, %174 {handshake.bb = 5 : ui32, handshake.name = "andi22"} : <i1>
    %180 = ori %169#0, %179 {handshake.bb = 5 : ui32, handshake.name = "ori19"} : <i1>
    %181:5 = fork [5] %180 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %181#4, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink4"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %181#3, %118 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %181#2, %119 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %181#1, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %181#0, %177 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink5"} : <i32>
    %182 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %183 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %184 = merge %trueResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink6"} : <i1>
    %185 = br %184 {handshake.bb = 6 : ui32, handshake.name = "br8"} : <i32>
    %186 = br %183 {handshake.bb = 6 : ui32, handshake.name = "br9"} : <i32>
    %187 = br %182 {handshake.bb = 6 : ui32, handshake.name = "br10"} : <i32>
    %188 = br %result_44 {handshake.bb = 6 : ui32, handshake.name = "br11"} : <>
    %189 = mux %195#0 [%185, %falseResult_57] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %190:4 = fork [4] %189 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %191 = trunci %190#0 {handshake.bb = 7 : ui32, handshake.name = "trunci9"} : <i32> to <i1>
    %193 = mux %195#1 [%186, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = mux %195#2 [%187, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%188, %falseResult_55]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %195:3 = fork [3] %index_47 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i1>
    %199 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %203 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %cs17_7s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_7"} : <>
    %cs17_7c = constant %cs17_7s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_7", value = 1 : i32} : <>, <i32>
    %205 = cmpi slt, %190#3, %cs17_7c {handshake.bb = 7 : ui32, handshake.name = "cmpi15"} : <i32>
    %cs15_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs15_0", value = true} : <>, <i1>
    %206 = andi %191, %cs15_0c {handshake.bb = 7 : ui32, handshake.name = "andi9"} : <i1>
    %cs18_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs18_0"} : <>
    %cs18_0c = constant %cs18_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs18_0", value = false} : <>, <i1>
    %208 = cmpi ne, %206, %cs18_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i1>
    %209 = ori %208, %205 {handshake.bb = 7 : ui32, handshake.name = "ori9"} : <i1>
    %210:4 = fork [4] %209 {handshake.bb = 7 : ui32, handshake.name = "fork46"} : <i1>
    %cs17_6s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_6"} : <>
    %cs17_6c = constant %cs17_6s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_6", value = 1 : i32} : <>, <i32>
    %211 = shrsi %190#2, %cs17_6c {handshake.bb = 7 : ui32, handshake.name = "shrsi12"} : <i32>
    %212:5 = fork [5] %211 {handshake.bb = 7 : ui32, handshake.name = "fork47"} : <i32>
    %213 = trunci %212#0 {handshake.bb = 7 : ui32, handshake.name = "trunci10"} : <i32> to <i1>
    %cs17_5s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_5"} : <>
    %cs17_5c = constant %cs17_5s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_5", value = 1 : i32} : <>, <i32>
    %215 = cmpi slt, %212#4, %cs17_5c {handshake.bb = 7 : ui32, handshake.name = "cmpi17"} : <i32>
    %cs19_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs19_0"} : <>
    %cs19_0c = constant %cs19_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs19_0", value = true} : <>, <i1>
    %216 = andi %213, %cs19_0c {handshake.bb = 7 : ui32, handshake.name = "andi10"} : <i1>
    %cs20_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs20_0"} : <>
    %cs20_0c = constant %cs20_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs20_0", value = false} : <>, <i1>
    %218 = cmpi ne, %216, %cs20_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi18"} : <i1>
    %219 = ori %218, %215 {handshake.bb = 7 : ui32, handshake.name = "ori10"} : <i1>
    %cs17_4s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_4"} : <>
    %cs17_4c = constant %cs17_4s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_4", value = 1 : i32} : <>, <i32>
    %220 = shrsi %212#3, %cs17_4c {handshake.bb = 7 : ui32, handshake.name = "shrsi13"} : <i32>
    %221:5 = fork [5] %220 {handshake.bb = 7 : ui32, handshake.name = "fork48"} : <i32>
    %222 = trunci %221#0 {handshake.bb = 7 : ui32, handshake.name = "trunci11"} : <i32> to <i1>
    %224 = select %210#3[%190#1, %212#2] {handshake.bb = 7 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %225 = select %210#2[%212#1, %221#4] {handshake.bb = 7 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %cs16_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_2"} : <>
    %cs16_2c = constant %cs16_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_2", value = true} : <>, <i1>
    %226 = xori %210#1, %cs16_2c {handshake.bb = 7 : ui32, handshake.name = "xori3"} : <i1>
    %227 = andi %226, %219 {handshake.bb = 7 : ui32, handshake.name = "andi23"} : <i1>
    %228 = ori %210#0, %227 {handshake.bb = 7 : ui32, handshake.name = "ori20"} : <i1>
    %229:4 = fork [4] %228 {handshake.bb = 7 : ui32, handshake.name = "fork49"} : <i1>
    %cs17_3s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_3"} : <>
    %cs17_3c = constant %cs17_3s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_3", value = 1 : i32} : <>, <i32>
    %230 = cmpi slt, %221#3, %cs17_3c {handshake.bb = 7 : ui32, handshake.name = "cmpi19"} : <i32>
    %cs21_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs21_0"} : <>
    %cs21_0c = constant %cs21_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs21_0", value = true} : <>, <i1>
    %231 = andi %222, %cs21_0c {handshake.bb = 7 : ui32, handshake.name = "andi11"} : <i1>
    %cs22_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs22_0"} : <>
    %cs22_0c = constant %cs22_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs22_0", value = false} : <>, <i1>
    %233 = cmpi ne, %231, %cs22_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi20"} : <i1>
    %234 = ori %233, %230 {handshake.bb = 7 : ui32, handshake.name = "ori11"} : <i1>
    %cs17_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_2"} : <>
    %cs17_2c = constant %cs17_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_2", value = 1 : i32} : <>, <i32>
    %235 = shrsi %221#2, %cs17_2c {handshake.bb = 7 : ui32, handshake.name = "shrsi14"} : <i32>
    %236:5 = fork [5] %235 {handshake.bb = 7 : ui32, handshake.name = "fork50"} : <i32>
    %237 = trunci %236#0 {handshake.bb = 7 : ui32, handshake.name = "trunci12"} : <i32> to <i1>
    %238 = constant %199 {handshake.bb = 7 : ui32, handshake.name = "constant47", value = true} : <>, <i1>
    %239 = select %229#3[%224, %221#1] {handshake.bb = 7 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %240 = select %229#2[%225, %236#4] {handshake.bb = 7 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %cs16_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_1"} : <>
    %cs16_1c = constant %cs16_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_1", value = true} : <>, <i1>
    %241 = xori %229#1, %cs16_1c {handshake.bb = 7 : ui32, handshake.name = "xori4"} : <i1>
    %242 = andi %241, %234 {handshake.bb = 7 : ui32, handshake.name = "andi24"} : <i1>
    %243 = ori %229#0, %242 {handshake.bb = 7 : ui32, handshake.name = "ori21"} : <i1>
    %244:4 = fork [4] %243 {handshake.bb = 7 : ui32, handshake.name = "fork51"} : <i1>
    %cs17_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_1"} : <>
    %cs17_1c = constant %cs17_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_1", value = 1 : i32} : <>, <i32>
    %245 = cmpi slt, %236#3, %cs17_1c {handshake.bb = 7 : ui32, handshake.name = "cmpi21"} : <i32>
    %246 = andi %237, %238 {handshake.bb = 7 : ui32, handshake.name = "andi12"} : <i1>
    %247 = constant %203 {handshake.bb = 7 : ui32, handshake.name = "constant48", value = false} : <>, <i1>
    %248 = cmpi ne, %246, %247 {handshake.bb = 7 : ui32, handshake.name = "cmpi22"} : <i1>
    %249 = ori %248, %245 {handshake.bb = 7 : ui32, handshake.name = "ori12"} : <i1>
    %cs17_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_0"} : <>
    %cs17_0c = constant %cs17_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_0", value = 1 : i32} : <>, <i32>
    %250 = shrsi %236#2, %cs17_0c {handshake.bb = 7 : ui32, handshake.name = "shrsi15"} : <i32>
    %251 = select %244#3[%239, %236#1] {handshake.bb = 7 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %252 = select %244#2[%240, %250] {handshake.bb = 7 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %cs16_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_0", value = true} : <>, <i1>
    %253 = xori %244#1, %cs16_0c {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i1>
    %254 = andi %253, %249 {handshake.bb = 7 : ui32, handshake.name = "andi25"} : <i1>
    %255 = ori %244#0, %254 {handshake.bb = 7 : ui32, handshake.name = "ori22"} : <i1>
    %256:5 = fork [5] %255 {handshake.bb = 7 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %256#4, %251 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink7"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %256#3, %193 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %256#2, %194 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %256#1, %result_46 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_56, %falseResult_57 = cond_br %256#0, %252 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink8"} : <i32>
    %257 = merge %trueResult_48 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %258 = merge %trueResult_50 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %259 = merge %trueResult_52 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %260:2 = fork [2] %259 {handshake.bb = 8 : ui32, handshake.name = "fork53"} : <i32>
    %result_58, %index_59 = control_merge [%trueResult_54]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink9"} : <i1>
    %261 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %262 = constant %261 {handshake.bb = 8 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %263 = cmpi eq, %260#1, %262 {handshake.bb = 8 : ui32, handshake.name = "cmpi23"} : <i32>
    %264:4 = fork [4] %263 {handshake.bb = 8 : ui32, handshake.name = "fork54"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %264#3, %257 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %264#2, %258 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %264#1, %result_58 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %264#0, %260#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink10"} : <i32>
    %265 = merge %trueResult_82 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %266:2 = fork [2] %265 {handshake.bb = 9 : ui32, handshake.name = "fork55"} : <i32>
    %267 = merge %trueResult_84 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i32>
    %268 = merge %trueResult_86 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 9 : ui32, handshake.name = "fork56"} : <i32>
    %270 = merge %trueResult_88 {handshake.bb = 9 : ui32, handshake.name = "merge13"} : <i32>
    %271:2 = fork [2] %270 {handshake.bb = 9 : ui32, handshake.name = "fork57"} : <i32>
    %result_68, %index_69 = control_merge [%trueResult_90]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_69 {handshake.name = "sink11"} : <i1>
    %272 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %273 = constant %272 {handshake.bb = 9 : ui32, handshake.name = "constant22", value = 0 : i32} : <>, <i32>
    %274 = cmpi slt, %269#1, %271#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi24"} : <i32>
    %275 = select %274[%269#0, %271#0] {handshake.bb = 9 : ui32, handshake.name = "select30"} : <i1>, <i32>
    %276 = cmpi eq, %266#1, %273 {handshake.bb = 9 : ui32, handshake.name = "cmpi25"} : <i32>
    %277:4 = fork [4] %276 {handshake.bb = 9 : ui32, handshake.name = "fork58"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %277#3, %275 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %277#2, %267 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %277#1, %result_68 {handshake.bb = 9 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_76, %falseResult_77 = cond_br %277#0, %266#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_76 {handshake.name = "sink12"} : <i32>
    %278 = mux %283#0 [%falseResult_67, %falseResult_77] {handshake.bb = 10 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %279:2 = fork [2] %278 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %280 = mux %283#1 [%falseResult_61, %falseResult_71] {handshake.bb = 10 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %281:2 = fork [2] %280 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i32>
    %282 = mux %283#2 [%falseResult_63, %falseResult_73] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%falseResult_65, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %283:3 = fork [3] %index_79 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i1>
    %284 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %285 = constant %284 {handshake.bb = 10 : ui32, handshake.name = "constant23", value = -1 : i32} : <>, <i32>
    %286 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %287 = constant %286 {handshake.bb = 10 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %288 = subi %279#1, %281#1 {handshake.bb = 10 : ui32, handshake.name = "subi0"} : <i32>
    %289:3 = fork [3] %288 {handshake.bb = 10 : ui32, handshake.name = "fork62"} : <i32>
    %290 = cmpi sgt, %289#2, %285 {handshake.bb = 10 : ui32, handshake.name = "cmpi26"} : <i32>
    %291 = subi %287, %289#1 {handshake.bb = 10 : ui32, handshake.name = "subi1"} : <i32>
    %292 = select %290[%289#0, %291] {handshake.bb = 10 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %293 = br %292 {handshake.bb = 10 : ui32, handshake.name = "br12"} : <i32>
    %294 = br %282 {handshake.bb = 10 : ui32, handshake.name = "br13"} : <i32>
    %295 = br %279#0 {handshake.bb = 10 : ui32, handshake.name = "br14"} : <i32>
    %296 = br %281#0 {handshake.bb = 10 : ui32, handshake.name = "br15"} : <i32>
    %297 = br %result_78 {handshake.bb = 10 : ui32, handshake.name = "br16"} : <>
    %298 = mux %305#0 [%293, %falseResult_93] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %299:4 = fork [4] %298 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %300 = trunci %299#0 {handshake.bb = 11 : ui32, handshake.name = "trunci13"} : <i32> to <i1>
    %302 = mux %305#1 [%294, %falseResult_85] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %303 = mux %305#2 [%295, %falseResult_87] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %304 = mux %305#3 [%296, %falseResult_89] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_80, %index_81 = control_merge [%297, %falseResult_91]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %305:4 = fork [4] %index_81 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %309 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %313 = source {handshake.bb = 11 : ui32, handshake.name = "source20"} : <>
    %cs25_7s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_7"} : <>
    %cs25_7c = constant %cs25_7s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_7", value = 1 : i32} : <>, <i32>
    %315 = cmpi slt, %299#3, %cs25_7c {handshake.bb = 11 : ui32, handshake.name = "cmpi27"} : <i32>
    %cs23_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs23_0"} : <>
    %cs23_0c = constant %cs23_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs23_0", value = true} : <>, <i1>
    %316 = andi %300, %cs23_0c {handshake.bb = 11 : ui32, handshake.name = "andi13"} : <i1>
    %cs26_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs26_0"} : <>
    %cs26_0c = constant %cs26_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs26_0", value = false} : <>, <i1>
    %318 = cmpi ne, %316, %cs26_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi28"} : <i1>
    %319 = ori %318, %315 {handshake.bb = 11 : ui32, handshake.name = "ori13"} : <i1>
    %320:4 = fork [4] %319 {handshake.bb = 11 : ui32, handshake.name = "fork69"} : <i1>
    %cs25_6s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_6"} : <>
    %cs25_6c = constant %cs25_6s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_6", value = 1 : i32} : <>, <i32>
    %321 = shrsi %299#2, %cs25_6c {handshake.bb = 11 : ui32, handshake.name = "shrsi16"} : <i32>
    %322:5 = fork [5] %321 {handshake.bb = 11 : ui32, handshake.name = "fork70"} : <i32>
    %323 = trunci %322#0 {handshake.bb = 11 : ui32, handshake.name = "trunci14"} : <i32> to <i1>
    %cs25_5s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_5"} : <>
    %cs25_5c = constant %cs25_5s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_5", value = 1 : i32} : <>, <i32>
    %325 = cmpi slt, %322#4, %cs25_5c {handshake.bb = 11 : ui32, handshake.name = "cmpi29"} : <i32>
    %cs27_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs27_0"} : <>
    %cs27_0c = constant %cs27_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs27_0", value = true} : <>, <i1>
    %326 = andi %323, %cs27_0c {handshake.bb = 11 : ui32, handshake.name = "andi14"} : <i1>
    %cs28_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs28_0"} : <>
    %cs28_0c = constant %cs28_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs28_0", value = false} : <>, <i1>
    %328 = cmpi ne, %326, %cs28_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi30"} : <i1>
    %329 = ori %328, %325 {handshake.bb = 11 : ui32, handshake.name = "ori14"} : <i1>
    %cs25_4s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_4"} : <>
    %cs25_4c = constant %cs25_4s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_4", value = 1 : i32} : <>, <i32>
    %330 = shrsi %322#3, %cs25_4c {handshake.bb = 11 : ui32, handshake.name = "shrsi17"} : <i32>
    %331:5 = fork [5] %330 {handshake.bb = 11 : ui32, handshake.name = "fork71"} : <i32>
    %332 = trunci %331#0 {handshake.bb = 11 : ui32, handshake.name = "trunci15"} : <i32> to <i1>
    %334 = select %320#3[%299#1, %322#2] {handshake.bb = 11 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %335 = select %320#2[%322#1, %331#4] {handshake.bb = 11 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %cs24_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_2"} : <>
    %cs24_2c = constant %cs24_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_2", value = true} : <>, <i1>
    %336 = xori %320#1, %cs24_2c {handshake.bb = 11 : ui32, handshake.name = "xori6"} : <i1>
    %337 = andi %336, %329 {handshake.bb = 11 : ui32, handshake.name = "andi26"} : <i1>
    %338 = ori %320#0, %337 {handshake.bb = 11 : ui32, handshake.name = "ori23"} : <i1>
    %339:4 = fork [4] %338 {handshake.bb = 11 : ui32, handshake.name = "fork72"} : <i1>
    %cs25_3s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_3"} : <>
    %cs25_3c = constant %cs25_3s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_3", value = 1 : i32} : <>, <i32>
    %340 = cmpi slt, %331#3, %cs25_3c {handshake.bb = 11 : ui32, handshake.name = "cmpi31"} : <i32>
    %cs29_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs29_0"} : <>
    %cs29_0c = constant %cs29_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs29_0", value = true} : <>, <i1>
    %341 = andi %332, %cs29_0c {handshake.bb = 11 : ui32, handshake.name = "andi15"} : <i1>
    %cs30_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs30_0"} : <>
    %cs30_0c = constant %cs30_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs30_0", value = false} : <>, <i1>
    %343 = cmpi ne, %341, %cs30_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi32"} : <i1>
    %344 = ori %343, %340 {handshake.bb = 11 : ui32, handshake.name = "ori15"} : <i1>
    %cs25_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_2"} : <>
    %cs25_2c = constant %cs25_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_2", value = 1 : i32} : <>, <i32>
    %345 = shrsi %331#2, %cs25_2c {handshake.bb = 11 : ui32, handshake.name = "shrsi18"} : <i32>
    %346:5 = fork [5] %345 {handshake.bb = 11 : ui32, handshake.name = "fork73"} : <i32>
    %347 = trunci %346#0 {handshake.bb = 11 : ui32, handshake.name = "trunci16"} : <i32> to <i1>
    %348 = constant %309 {handshake.bb = 11 : ui32, handshake.name = "constant55", value = true} : <>, <i1>
    %349 = select %339#3[%334, %331#1] {handshake.bb = 11 : ui32, handshake.name = "select35"} : <i1>, <i32>
    %350 = select %339#2[%335, %346#4] {handshake.bb = 11 : ui32, handshake.name = "select36"} : <i1>, <i32>
    %cs24_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_1"} : <>
    %cs24_1c = constant %cs24_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_1", value = true} : <>, <i1>
    %351 = xori %339#1, %cs24_1c {handshake.bb = 11 : ui32, handshake.name = "xori7"} : <i1>
    %352 = andi %351, %344 {handshake.bb = 11 : ui32, handshake.name = "andi27"} : <i1>
    %353 = ori %339#0, %352 {handshake.bb = 11 : ui32, handshake.name = "ori24"} : <i1>
    %354:4 = fork [4] %353 {handshake.bb = 11 : ui32, handshake.name = "fork74"} : <i1>
    %cs25_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_1"} : <>
    %cs25_1c = constant %cs25_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_1", value = 1 : i32} : <>, <i32>
    %355 = cmpi slt, %346#3, %cs25_1c {handshake.bb = 11 : ui32, handshake.name = "cmpi33"} : <i32>
    %356 = andi %347, %348 {handshake.bb = 11 : ui32, handshake.name = "andi16"} : <i1>
    %357 = constant %313 {handshake.bb = 11 : ui32, handshake.name = "constant56", value = false} : <>, <i1>
    %358 = cmpi ne, %356, %357 {handshake.bb = 11 : ui32, handshake.name = "cmpi34"} : <i1>
    %359 = ori %358, %355 {handshake.bb = 11 : ui32, handshake.name = "ori16"} : <i1>
    %cs25_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_0"} : <>
    %cs25_0c = constant %cs25_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_0", value = 1 : i32} : <>, <i32>
    %360 = shrsi %346#2, %cs25_0c {handshake.bb = 11 : ui32, handshake.name = "shrsi19"} : <i32>
    %361 = select %354#3[%349, %346#1] {handshake.bb = 11 : ui32, handshake.name = "select38"} : <i1>, <i32>
    %362 = select %354#2[%350, %360] {handshake.bb = 11 : ui32, handshake.name = "select39"} : <i1>, <i32>
    %cs24_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_0"} : <>
    %cs24_0c = constant %cs24_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_0", value = true} : <>, <i1>
    %363 = xori %354#1, %cs24_0c {handshake.bb = 11 : ui32, handshake.name = "xori8"} : <i1>
    %364 = andi %363, %359 {handshake.bb = 11 : ui32, handshake.name = "andi28"} : <i1>
    %365 = ori %354#0, %364 {handshake.bb = 11 : ui32, handshake.name = "ori25"} : <i1>
    %366:6 = fork [6] %365 {handshake.bb = 11 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %366#5, %361 {handshake.bb = 11 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink13"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %366#4, %302 {handshake.bb = 11 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %366#3, %303 {handshake.bb = 11 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %366#2, %304 {handshake.bb = 11 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %366#1, %result_80 {handshake.bb = 11 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %366#0, %362 {handshake.bb = 11 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink14"} : <i32>
    %367 = mux %369#0 [%trueResult_60, %trueResult_70] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %368 = mux %369#1 [%trueResult_62, %trueResult_72] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%trueResult_64, %trueResult_74]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %369:2 = fork [2] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork76"} : <i1>
    %370 = shli %367, %368 {handshake.bb = 12 : ui32, handshake.name = "shli0"} : <i32>
    %371 = br %370 {handshake.bb = 12 : ui32, handshake.name = "br17"} : <i32>
    %372 = br %result_94 {handshake.bb = 12 : ui32, handshake.name = "br18"} : <>
    %373 = mux %index_97 [%trueResult, %trueResult_4, %371] {handshake.bb = 13 : ui32, handshake.name = "mux21"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_96, %index_97 = control_merge [%trueResult_0, %trueResult_6, %372]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_96 {handshake.name = "sink15"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %373, %0#0 : <i32>, <>
  }
}

