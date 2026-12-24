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
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %cs0_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_0", value = 1 : i32} : <>, <i32>
    %92 = shrsi %77#0, %cs0_0c {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %94 = addi %32#0, %45 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %96 = ori %91#2, %93#2 {handshake.bb = 3 : ui32, handshake.name = "ori4"} : <i32>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %98 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = true} : <>, <i1>
    %99 = andi %97, %98 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i1>
    %100 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %101 = cmpi eq, %99, %100 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i1>
    %102 = select %89#3[%91#1, %85] {handshake.bb = 3 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %103 = select %89#2[%93#1, %86] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %104 = select %89#1[%95#1, %87] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %105 = andi %89#0, %101 {handshake.bb = 3 : ui32, handshake.name = "andi19"} : <i1>
    %106:7 = fork [7] %105 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %106#6, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink4"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %106#5, %93#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink5"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %106#4, %95#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink6"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %106#3, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %106#2, %104 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink7"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %106#1, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink8"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %106#0, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink9"} : <i32>
    %107 = mux %110#0 [%27, %falseResult_31] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %110#1 [%falseResult_15, %falseResult_33] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %110#2 [%falseResult_13, %falseResult_35] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%falseResult_19, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %110:3 = fork [3] %index_37 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <i1>
    %111 = br %109 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %112 = br %107 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %113 = br %108 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %114 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %115 = mux %121#0 [%111, %falseResult_49] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %116:4 = fork [4] %115 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %117 = trunci %116#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %119 = mux %121#1 [%112, %falseResult_43] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %120 = mux %121#2 [%113, %falseResult_45] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%114, %falseResult_47]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %121:3 = fork [3] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i1>
    %125 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %129 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %cs9_7s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_7"} : <>
    %cs9_7c = constant %cs9_7s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_7", value = 1 : i32} : <>, <i32>
    %131 = cmpi slt, %116#3, %cs9_7c {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %cs7_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %132 = andi %117, %cs7_0c {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %cs10_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs10_0", value = false} : <>, <i1>
    %134 = cmpi ne, %132, %cs10_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i1>
    %135 = ori %134, %131 {handshake.bb = 5 : ui32, handshake.name = "ori5"} : <i1>
    %136:3 = fork [3] %135 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i1>
    %cs9_6s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_6"} : <>
    %cs9_6c = constant %cs9_6s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_6", value = 1 : i32} : <>, <i32>
    %137 = shrsi %116#2, %cs9_6c {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %138:4 = fork [4] %137 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %cs9_5s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_5"} : <>
    %cs9_5c = constant %cs9_5s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_5", value = 1 : i32} : <>, <i32>
    %141 = cmpi slt, %138#3, %cs9_5c {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %cs11_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs11_0", value = true} : <>, <i1>
    %142 = andi %139, %cs11_0c {handshake.bb = 5 : ui32, handshake.name = "andi6"} : <i1>
    %cs12_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs12_0", value = false} : <>, <i1>
    %144 = cmpi ne, %142, %cs12_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi10"} : <i1>
    %145 = ori %144, %141 {handshake.bb = 5 : ui32, handshake.name = "ori6"} : <i1>
    %cs9_4s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_4"} : <>
    %cs9_4c = constant %cs9_4s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_4", value = 1 : i32} : <>, <i32>
    %146 = shrsi %138#2, %cs9_4c {handshake.bb = 5 : ui32, handshake.name = "shrsi9"} : <i32>
    %147:4 = fork [4] %146 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %148 = trunci %147#0 {handshake.bb = 5 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %150 = select %136#2[%116#1, %138#1] {handshake.bb = 5 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %cs8_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_2"} : <>
    %cs8_2c = constant %cs8_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_2", value = true} : <>, <i1>
    %151 = xori %136#1, %cs8_2c {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i1>
    %152 = andi %151, %145 {handshake.bb = 5 : ui32, handshake.name = "andi20"} : <i1>
    %153 = ori %136#0, %152 {handshake.bb = 5 : ui32, handshake.name = "ori17"} : <i1>
    %154:3 = fork [3] %153 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %cs9_3s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_3"} : <>
    %cs9_3c = constant %cs9_3s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_3", value = 1 : i32} : <>, <i32>
    %155 = cmpi slt, %147#3, %cs9_3c {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i32>
    %cs13_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs13_0", value = true} : <>, <i1>
    %156 = andi %148, %cs13_0c {handshake.bb = 5 : ui32, handshake.name = "andi7"} : <i1>
    %cs14_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs14_0", value = false} : <>, <i1>
    %158 = cmpi ne, %156, %cs14_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi12"} : <i1>
    %159 = ori %158, %155 {handshake.bb = 5 : ui32, handshake.name = "ori7"} : <i1>
    %cs9_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_2"} : <>
    %cs9_2c = constant %cs9_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_2", value = 1 : i32} : <>, <i32>
    %160 = shrsi %147#2, %cs9_2c {handshake.bb = 5 : ui32, handshake.name = "shrsi10"} : <i32>
    %161:4 = fork [4] %160 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %162 = trunci %161#0 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %163 = constant %125 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = true} : <>, <i1>
    %164 = select %154#2[%150, %147#1] {handshake.bb = 5 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %cs8_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_1"} : <>
    %cs8_1c = constant %cs8_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_1", value = true} : <>, <i1>
    %165 = xori %154#1, %cs8_1c {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i1>
    %166 = andi %165, %159 {handshake.bb = 5 : ui32, handshake.name = "andi21"} : <i1>
    %167 = ori %154#0, %166 {handshake.bb = 5 : ui32, handshake.name = "ori18"} : <i1>
    %168:3 = fork [3] %167 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %cs9_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_1"} : <>
    %cs9_1c = constant %cs9_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_1", value = 1 : i32} : <>, <i32>
    %169 = cmpi slt, %161#3, %cs9_1c {handshake.bb = 5 : ui32, handshake.name = "cmpi13"} : <i32>
    %170 = andi %162, %163 {handshake.bb = 5 : ui32, handshake.name = "andi8"} : <i1>
    %171 = constant %129 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %172 = cmpi ne, %170, %171 {handshake.bb = 5 : ui32, handshake.name = "cmpi14"} : <i1>
    %173 = ori %172, %169 {handshake.bb = 5 : ui32, handshake.name = "ori8"} : <i1>
    %cs9_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_0", value = 1 : i32} : <>, <i32>
    %174 = shrsi %161#2, %cs9_0c {handshake.bb = 5 : ui32, handshake.name = "shrsi11"} : <i32>
    %175 = select %168#2[%164, %161#1] {handshake.bb = 5 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %cs8_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %176 = xori %168#1, %cs8_0c {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i1>
    %177 = andi %176, %173 {handshake.bb = 5 : ui32, handshake.name = "andi22"} : <i1>
    %178 = ori %168#0, %177 {handshake.bb = 5 : ui32, handshake.name = "ori19"} : <i1>
    %179:5 = fork [5] %178 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %179#4, %175 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %179#3, %119 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %179#2, %120 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %179#1, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %179#0, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink11"} : <i32>
    %180 = merge %trueResult_40 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %181 = merge %trueResult_42 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %182 = merge %trueResult_44 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %result_50, %index_51 = control_merge [%trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink12"} : <i1>
    %183 = br %182 {handshake.bb = 6 : ui32, handshake.name = "br8"} : <i32>
    %184 = br %181 {handshake.bb = 6 : ui32, handshake.name = "br9"} : <i32>
    %185 = br %180 {handshake.bb = 6 : ui32, handshake.name = "br10"} : <i32>
    %186 = br %result_50 {handshake.bb = 6 : ui32, handshake.name = "br11"} : <>
    %187 = mux %193#0 [%183, %falseResult_63] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %188:4 = fork [4] %187 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %189 = trunci %188#0 {handshake.bb = 7 : ui32, handshake.name = "trunci9"} : <i32> to <i1>
    %191 = mux %193#1 [%184, %falseResult_57] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = mux %193#2 [%185, %falseResult_59] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%186, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %193:3 = fork [3] %index_53 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %197 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %201 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %cs17_7s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_7"} : <>
    %cs17_7c = constant %cs17_7s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_7", value = 1 : i32} : <>, <i32>
    %203 = cmpi slt, %188#3, %cs17_7c {handshake.bb = 7 : ui32, handshake.name = "cmpi15"} : <i32>
    %cs15_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs15_0", value = true} : <>, <i1>
    %204 = andi %189, %cs15_0c {handshake.bb = 7 : ui32, handshake.name = "andi9"} : <i1>
    %cs18_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs18_0"} : <>
    %cs18_0c = constant %cs18_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs18_0", value = false} : <>, <i1>
    %206 = cmpi ne, %204, %cs18_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i1>
    %207 = ori %206, %203 {handshake.bb = 7 : ui32, handshake.name = "ori9"} : <i1>
    %208:3 = fork [3] %207 {handshake.bb = 7 : ui32, handshake.name = "fork47"} : <i1>
    %cs17_6s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_6"} : <>
    %cs17_6c = constant %cs17_6s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_6", value = 1 : i32} : <>, <i32>
    %209 = shrsi %188#2, %cs17_6c {handshake.bb = 7 : ui32, handshake.name = "shrsi12"} : <i32>
    %210:4 = fork [4] %209 {handshake.bb = 7 : ui32, handshake.name = "fork48"} : <i32>
    %211 = trunci %210#0 {handshake.bb = 7 : ui32, handshake.name = "trunci10"} : <i32> to <i1>
    %cs17_5s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_5"} : <>
    %cs17_5c = constant %cs17_5s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_5", value = 1 : i32} : <>, <i32>
    %213 = cmpi slt, %210#3, %cs17_5c {handshake.bb = 7 : ui32, handshake.name = "cmpi17"} : <i32>
    %cs19_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs19_0"} : <>
    %cs19_0c = constant %cs19_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs19_0", value = true} : <>, <i1>
    %214 = andi %211, %cs19_0c {handshake.bb = 7 : ui32, handshake.name = "andi10"} : <i1>
    %cs20_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs20_0"} : <>
    %cs20_0c = constant %cs20_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs20_0", value = false} : <>, <i1>
    %216 = cmpi ne, %214, %cs20_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi18"} : <i1>
    %217 = ori %216, %213 {handshake.bb = 7 : ui32, handshake.name = "ori10"} : <i1>
    %cs17_4s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_4"} : <>
    %cs17_4c = constant %cs17_4s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_4", value = 1 : i32} : <>, <i32>
    %218 = shrsi %210#2, %cs17_4c {handshake.bb = 7 : ui32, handshake.name = "shrsi13"} : <i32>
    %219:4 = fork [4] %218 {handshake.bb = 7 : ui32, handshake.name = "fork49"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 7 : ui32, handshake.name = "trunci11"} : <i32> to <i1>
    %222 = select %208#2[%188#1, %210#1] {handshake.bb = 7 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %cs16_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_2"} : <>
    %cs16_2c = constant %cs16_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_2", value = true} : <>, <i1>
    %223 = xori %208#1, %cs16_2c {handshake.bb = 7 : ui32, handshake.name = "xori3"} : <i1>
    %224 = andi %223, %217 {handshake.bb = 7 : ui32, handshake.name = "andi23"} : <i1>
    %225 = ori %208#0, %224 {handshake.bb = 7 : ui32, handshake.name = "ori20"} : <i1>
    %226:3 = fork [3] %225 {handshake.bb = 7 : ui32, handshake.name = "fork50"} : <i1>
    %cs17_3s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_3"} : <>
    %cs17_3c = constant %cs17_3s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_3", value = 1 : i32} : <>, <i32>
    %227 = cmpi slt, %219#3, %cs17_3c {handshake.bb = 7 : ui32, handshake.name = "cmpi19"} : <i32>
    %cs21_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs21_0"} : <>
    %cs21_0c = constant %cs21_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs21_0", value = true} : <>, <i1>
    %228 = andi %220, %cs21_0c {handshake.bb = 7 : ui32, handshake.name = "andi11"} : <i1>
    %cs22_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs22_0"} : <>
    %cs22_0c = constant %cs22_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs22_0", value = false} : <>, <i1>
    %230 = cmpi ne, %228, %cs22_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi20"} : <i1>
    %231 = ori %230, %227 {handshake.bb = 7 : ui32, handshake.name = "ori11"} : <i1>
    %cs17_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_2"} : <>
    %cs17_2c = constant %cs17_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_2", value = 1 : i32} : <>, <i32>
    %232 = shrsi %219#2, %cs17_2c {handshake.bb = 7 : ui32, handshake.name = "shrsi14"} : <i32>
    %233:4 = fork [4] %232 {handshake.bb = 7 : ui32, handshake.name = "fork51"} : <i32>
    %234 = trunci %233#0 {handshake.bb = 7 : ui32, handshake.name = "trunci12"} : <i32> to <i1>
    %235 = constant %197 {handshake.bb = 7 : ui32, handshake.name = "constant47", value = true} : <>, <i1>
    %236 = select %226#2[%222, %219#1] {handshake.bb = 7 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %cs16_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_1"} : <>
    %cs16_1c = constant %cs16_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_1", value = true} : <>, <i1>
    %237 = xori %226#1, %cs16_1c {handshake.bb = 7 : ui32, handshake.name = "xori4"} : <i1>
    %238 = andi %237, %231 {handshake.bb = 7 : ui32, handshake.name = "andi24"} : <i1>
    %239 = ori %226#0, %238 {handshake.bb = 7 : ui32, handshake.name = "ori21"} : <i1>
    %240:3 = fork [3] %239 {handshake.bb = 7 : ui32, handshake.name = "fork52"} : <i1>
    %cs17_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_1"} : <>
    %cs17_1c = constant %cs17_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_1", value = 1 : i32} : <>, <i32>
    %241 = cmpi slt, %233#3, %cs17_1c {handshake.bb = 7 : ui32, handshake.name = "cmpi21"} : <i32>
    %242 = andi %234, %235 {handshake.bb = 7 : ui32, handshake.name = "andi12"} : <i1>
    %243 = constant %201 {handshake.bb = 7 : ui32, handshake.name = "constant48", value = false} : <>, <i1>
    %244 = cmpi ne, %242, %243 {handshake.bb = 7 : ui32, handshake.name = "cmpi22"} : <i1>
    %245 = ori %244, %241 {handshake.bb = 7 : ui32, handshake.name = "ori12"} : <i1>
    %cs17_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_0"} : <>
    %cs17_0c = constant %cs17_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_0", value = 1 : i32} : <>, <i32>
    %246 = shrsi %233#2, %cs17_0c {handshake.bb = 7 : ui32, handshake.name = "shrsi15"} : <i32>
    %247 = select %240#2[%236, %233#1] {handshake.bb = 7 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %cs16_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_0", value = true} : <>, <i1>
    %248 = xori %240#1, %cs16_0c {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i1>
    %249 = andi %248, %245 {handshake.bb = 7 : ui32, handshake.name = "andi25"} : <i1>
    %250 = ori %240#0, %249 {handshake.bb = 7 : ui32, handshake.name = "ori22"} : <i1>
    %251:5 = fork [5] %250 {handshake.bb = 7 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %251#4, %247 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink13"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %251#3, %191 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %251#2, %192 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %251#1, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %251#0, %246 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink14"} : <i32>
    %252 = merge %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %253 = merge %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %254 = merge %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %255:2 = fork [2] %254 {handshake.bb = 8 : ui32, handshake.name = "fork54"} : <i32>
    %result_64, %index_65 = control_merge [%trueResult_60]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_65 {handshake.name = "sink15"} : <i1>
    %256 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %257 = constant %256 {handshake.bb = 8 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %258 = cmpi eq, %255#1, %257 {handshake.bb = 8 : ui32, handshake.name = "cmpi23"} : <i32>
    %259:4 = fork [4] %258 {handshake.bb = 8 : ui32, handshake.name = "fork55"} : <i1>
    %trueResult_66, %falseResult_67 = cond_br %259#3, %252 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %259#2, %253 {handshake.bb = 8 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %259#1, %result_64 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %259#0, %255#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink16"} : <i32>
    %260 = merge %trueResult_88 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %261:2 = fork [2] %260 {handshake.bb = 9 : ui32, handshake.name = "fork56"} : <i32>
    %262 = merge %trueResult_90 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i32>
    %263 = merge %trueResult_92 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i32>
    %264:2 = fork [2] %263 {handshake.bb = 9 : ui32, handshake.name = "fork57"} : <i32>
    %265 = merge %trueResult_94 {handshake.bb = 9 : ui32, handshake.name = "merge13"} : <i32>
    %266:2 = fork [2] %265 {handshake.bb = 9 : ui32, handshake.name = "fork58"} : <i32>
    %result_74, %index_75 = control_merge [%trueResult_96]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_75 {handshake.name = "sink17"} : <i1>
    %267 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %268 = constant %267 {handshake.bb = 9 : ui32, handshake.name = "constant22", value = 0 : i32} : <>, <i32>
    %269 = cmpi slt, %264#1, %266#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi24"} : <i32>
    %270 = select %269[%264#0, %266#0] {handshake.bb = 9 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %271 = cmpi eq, %261#1, %268 {handshake.bb = 9 : ui32, handshake.name = "cmpi25"} : <i32>
    %272:4 = fork [4] %271 {handshake.bb = 9 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %272#3, %270 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %272#2, %262 {handshake.bb = 9 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %272#1, %result_74 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <>
    %trueResult_82, %falseResult_83 = cond_br %272#0, %261#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink18"} : <i32>
    %273 = mux %278#0 [%falseResult_73, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %274:2 = fork [2] %273 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i32>
    %275 = mux %278#1 [%falseResult_67, %falseResult_77] {handshake.bb = 10 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %276:2 = fork [2] %275 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %277 = mux %278#2 [%falseResult_69, %falseResult_79] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_84, %index_85 = control_merge [%falseResult_71, %falseResult_81]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %278:3 = fork [3] %index_85 {handshake.bb = 10 : ui32, handshake.name = "fork62"} : <i1>
    %279 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %280 = constant %279 {handshake.bb = 10 : ui32, handshake.name = "constant23", value = -1 : i32} : <>, <i32>
    %281 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %282 = constant %281 {handshake.bb = 10 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %283 = subi %274#1, %276#1 {handshake.bb = 10 : ui32, handshake.name = "subi0"} : <i32>
    %284:3 = fork [3] %283 {handshake.bb = 10 : ui32, handshake.name = "fork63"} : <i32>
    %285 = cmpi sgt, %284#2, %280 {handshake.bb = 10 : ui32, handshake.name = "cmpi26"} : <i32>
    %286 = subi %282, %284#1 {handshake.bb = 10 : ui32, handshake.name = "subi1"} : <i32>
    %287 = select %285[%284#0, %286] {handshake.bb = 10 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %288 = br %287 {handshake.bb = 10 : ui32, handshake.name = "br12"} : <i32>
    %289 = br %277 {handshake.bb = 10 : ui32, handshake.name = "br13"} : <i32>
    %290 = br %274#0 {handshake.bb = 10 : ui32, handshake.name = "br14"} : <i32>
    %291 = br %276#0 {handshake.bb = 10 : ui32, handshake.name = "br15"} : <i32>
    %292 = br %result_84 {handshake.bb = 10 : ui32, handshake.name = "br16"} : <>
    %293 = mux %300#0 [%288, %falseResult_99] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %294:4 = fork [4] %293 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i32>
    %295 = trunci %294#0 {handshake.bb = 11 : ui32, handshake.name = "trunci13"} : <i32> to <i1>
    %297 = mux %300#1 [%289, %falseResult_91] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %298 = mux %300#2 [%290, %falseResult_93] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %299 = mux %300#3 [%291, %falseResult_95] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_86, %index_87 = control_merge [%292, %falseResult_97]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %300:4 = fork [4] %index_87 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %304 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %308 = source {handshake.bb = 11 : ui32, handshake.name = "source20"} : <>
    %cs25_7s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_7"} : <>
    %cs25_7c = constant %cs25_7s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_7", value = 1 : i32} : <>, <i32>
    %310 = cmpi slt, %294#3, %cs25_7c {handshake.bb = 11 : ui32, handshake.name = "cmpi27"} : <i32>
    %cs23_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs23_0"} : <>
    %cs23_0c = constant %cs23_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs23_0", value = true} : <>, <i1>
    %311 = andi %295, %cs23_0c {handshake.bb = 11 : ui32, handshake.name = "andi13"} : <i1>
    %cs26_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs26_0"} : <>
    %cs26_0c = constant %cs26_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs26_0", value = false} : <>, <i1>
    %313 = cmpi ne, %311, %cs26_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi28"} : <i1>
    %314 = ori %313, %310 {handshake.bb = 11 : ui32, handshake.name = "ori13"} : <i1>
    %315:3 = fork [3] %314 {handshake.bb = 11 : ui32, handshake.name = "fork70"} : <i1>
    %cs25_6s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_6"} : <>
    %cs25_6c = constant %cs25_6s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_6", value = 1 : i32} : <>, <i32>
    %316 = shrsi %294#2, %cs25_6c {handshake.bb = 11 : ui32, handshake.name = "shrsi16"} : <i32>
    %317:4 = fork [4] %316 {handshake.bb = 11 : ui32, handshake.name = "fork71"} : <i32>
    %318 = trunci %317#0 {handshake.bb = 11 : ui32, handshake.name = "trunci14"} : <i32> to <i1>
    %cs25_5s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_5"} : <>
    %cs25_5c = constant %cs25_5s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_5", value = 1 : i32} : <>, <i32>
    %320 = cmpi slt, %317#3, %cs25_5c {handshake.bb = 11 : ui32, handshake.name = "cmpi29"} : <i32>
    %cs27_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs27_0"} : <>
    %cs27_0c = constant %cs27_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs27_0", value = true} : <>, <i1>
    %321 = andi %318, %cs27_0c {handshake.bb = 11 : ui32, handshake.name = "andi14"} : <i1>
    %cs28_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs28_0"} : <>
    %cs28_0c = constant %cs28_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs28_0", value = false} : <>, <i1>
    %323 = cmpi ne, %321, %cs28_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi30"} : <i1>
    %324 = ori %323, %320 {handshake.bb = 11 : ui32, handshake.name = "ori14"} : <i1>
    %cs25_4s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_4"} : <>
    %cs25_4c = constant %cs25_4s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_4", value = 1 : i32} : <>, <i32>
    %325 = shrsi %317#2, %cs25_4c {handshake.bb = 11 : ui32, handshake.name = "shrsi17"} : <i32>
    %326:4 = fork [4] %325 {handshake.bb = 11 : ui32, handshake.name = "fork72"} : <i32>
    %327 = trunci %326#0 {handshake.bb = 11 : ui32, handshake.name = "trunci15"} : <i32> to <i1>
    %329 = select %315#2[%294#1, %317#1] {handshake.bb = 11 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %cs24_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_2"} : <>
    %cs24_2c = constant %cs24_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_2", value = true} : <>, <i1>
    %330 = xori %315#1, %cs24_2c {handshake.bb = 11 : ui32, handshake.name = "xori6"} : <i1>
    %331 = andi %330, %324 {handshake.bb = 11 : ui32, handshake.name = "andi26"} : <i1>
    %332 = ori %315#0, %331 {handshake.bb = 11 : ui32, handshake.name = "ori23"} : <i1>
    %333:3 = fork [3] %332 {handshake.bb = 11 : ui32, handshake.name = "fork73"} : <i1>
    %cs25_3s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_3"} : <>
    %cs25_3c = constant %cs25_3s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_3", value = 1 : i32} : <>, <i32>
    %334 = cmpi slt, %326#3, %cs25_3c {handshake.bb = 11 : ui32, handshake.name = "cmpi31"} : <i32>
    %cs29_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs29_0"} : <>
    %cs29_0c = constant %cs29_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs29_0", value = true} : <>, <i1>
    %335 = andi %327, %cs29_0c {handshake.bb = 11 : ui32, handshake.name = "andi15"} : <i1>
    %cs30_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs30_0"} : <>
    %cs30_0c = constant %cs30_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs30_0", value = false} : <>, <i1>
    %337 = cmpi ne, %335, %cs30_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi32"} : <i1>
    %338 = ori %337, %334 {handshake.bb = 11 : ui32, handshake.name = "ori15"} : <i1>
    %cs25_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_2"} : <>
    %cs25_2c = constant %cs25_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_2", value = 1 : i32} : <>, <i32>
    %339 = shrsi %326#2, %cs25_2c {handshake.bb = 11 : ui32, handshake.name = "shrsi18"} : <i32>
    %340:4 = fork [4] %339 {handshake.bb = 11 : ui32, handshake.name = "fork74"} : <i32>
    %341 = trunci %340#0 {handshake.bb = 11 : ui32, handshake.name = "trunci16"} : <i32> to <i1>
    %342 = constant %304 {handshake.bb = 11 : ui32, handshake.name = "constant55", value = true} : <>, <i1>
    %343 = select %333#2[%329, %326#1] {handshake.bb = 11 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %cs24_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_1"} : <>
    %cs24_1c = constant %cs24_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_1", value = true} : <>, <i1>
    %344 = xori %333#1, %cs24_1c {handshake.bb = 11 : ui32, handshake.name = "xori7"} : <i1>
    %345 = andi %344, %338 {handshake.bb = 11 : ui32, handshake.name = "andi27"} : <i1>
    %346 = ori %333#0, %345 {handshake.bb = 11 : ui32, handshake.name = "ori24"} : <i1>
    %347:3 = fork [3] %346 {handshake.bb = 11 : ui32, handshake.name = "fork75"} : <i1>
    %cs25_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_1"} : <>
    %cs25_1c = constant %cs25_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_1", value = 1 : i32} : <>, <i32>
    %348 = cmpi slt, %340#3, %cs25_1c {handshake.bb = 11 : ui32, handshake.name = "cmpi33"} : <i32>
    %349 = andi %341, %342 {handshake.bb = 11 : ui32, handshake.name = "andi16"} : <i1>
    %350 = constant %308 {handshake.bb = 11 : ui32, handshake.name = "constant56", value = false} : <>, <i1>
    %351 = cmpi ne, %349, %350 {handshake.bb = 11 : ui32, handshake.name = "cmpi34"} : <i1>
    %352 = ori %351, %348 {handshake.bb = 11 : ui32, handshake.name = "ori16"} : <i1>
    %cs25_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_0"} : <>
    %cs25_0c = constant %cs25_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_0", value = 1 : i32} : <>, <i32>
    %353 = shrsi %340#2, %cs25_0c {handshake.bb = 11 : ui32, handshake.name = "shrsi19"} : <i32>
    %354 = select %347#2[%343, %340#1] {handshake.bb = 11 : ui32, handshake.name = "select30"} : <i1>, <i32>
    %cs24_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_0"} : <>
    %cs24_0c = constant %cs24_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_0", value = true} : <>, <i1>
    %355 = xori %347#1, %cs24_0c {handshake.bb = 11 : ui32, handshake.name = "xori8"} : <i1>
    %356 = andi %355, %352 {handshake.bb = 11 : ui32, handshake.name = "andi28"} : <i1>
    %357 = ori %347#0, %356 {handshake.bb = 11 : ui32, handshake.name = "ori25"} : <i1>
    %358:6 = fork [6] %357 {handshake.bb = 11 : ui32, handshake.name = "fork76"} : <i1>
    %trueResult_88, %falseResult_89 = cond_br %358#5, %354 {handshake.bb = 11 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    sink %falseResult_89 {handshake.name = "sink19"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %358#4, %297 {handshake.bb = 11 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %358#3, %298 {handshake.bb = 11 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %358#2, %299 {handshake.bb = 11 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %358#1, %result_86 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %358#0, %353 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink20"} : <i32>
    %359 = mux %361#0 [%trueResult_66, %trueResult_76] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %360 = mux %361#1 [%trueResult_68, %trueResult_78] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_100, %index_101 = control_merge [%trueResult_70, %trueResult_80]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %361:2 = fork [2] %index_101 {handshake.bb = 12 : ui32, handshake.name = "fork77"} : <i1>
    %362 = shli %359, %360 {handshake.bb = 12 : ui32, handshake.name = "shli0"} : <i32>
    %363 = br %362 {handshake.bb = 12 : ui32, handshake.name = "br17"} : <i32>
    %364 = br %result_100 {handshake.bb = 12 : ui32, handshake.name = "br18"} : <>
    %365 = mux %index_103 [%trueResult, %trueResult_4, %363] {handshake.bb = 13 : ui32, handshake.name = "mux21"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_102, %index_103 = control_merge [%trueResult_0, %trueResult_6, %364]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_102 {handshake.name = "sink21"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %365, %0#0 : <i32>, <>
  }
}

