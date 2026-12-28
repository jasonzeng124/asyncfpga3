module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %13#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:8 = fork [8] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %13#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %39 = addi %10#7, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %cs1_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %cs1_7c = constant %cs1_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %40 = addi %12#1, %cs1_7c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %41 = andi %12#0, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %42:5 = fork [5] %41 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %43 = cmpi eq, %42#4, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %45 = addi %10#6, %26 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %cs1_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %cs1_6c = constant %cs1_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %46 = addi %42#3, %cs1_6c {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %47 = andi %42#2, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %49 = cmpi eq, %48#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %50 = select %44#2[%39, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %51 = select %44#1[%42#1, %48#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %52 = cmpi ne, %42#0, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %53 = andi %52, %49 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %54 = ori %44#0, %53 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %56 = addi %10#5, %28 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %57 = addi %48#1, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %58 = andi %48#0, %57 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %60 = cmpi eq, %59#3, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %61 = select %55#3[%50, %56] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %62 = select %55#2[%51, %59#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %cs0_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %cs0_5c = constant %cs0_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %63 = xori %55#1, %cs0_5c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %64 = andi %63, %60 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %65 = ori %55#0, %64 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %67 = addi %10#4, %30 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %68 = addi %59#1, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %69 = andi %59#0, %68 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %70:4 = fork [4] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %71 = cmpi eq, %70#3, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %72 = select %66#3[%61, %67] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %73 = select %66#2[%62, %70#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %cs0_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %cs0_4c = constant %cs0_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %74 = xori %66#1, %cs0_4c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %75 = andi %74, %71 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %76 = ori %66#0, %75 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %78 = addi %10#3, %32 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %79 = addi %70#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %80 = andi %70#0, %79 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %81:4 = fork [4] %80 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %82 = cmpi eq, %81#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %83 = select %77#3[%72, %78] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %84 = select %77#2[%73, %81#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %cs0_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %85 = xori %77#1, %cs0_3c {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %86 = andi %85, %82 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %87 = ori %77#0, %86 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %89 = addi %10#2, %34 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %90 = addi %81#1, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %91 = andi %81#0, %90 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %93 = cmpi eq, %92#3, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %94 = select %88#3[%83, %89] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %95 = select %88#2[%84, %92#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %cs0_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %96 = xori %88#1, %cs0_2c {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %97 = andi %96, %93 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %98 = ori %88#0, %97 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %100 = addi %10#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %101 = addi %92#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %102 = andi %92#0, %101 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %104 = cmpi eq, %103#3, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %105 = select %99#3[%94, %100] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %106 = select %99#2[%95, %103#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %107 = xori %99#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %108 = andi %107, %104 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %109 = ori %99#0, %108 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %110:4 = fork [4] %109 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %111 = addi %10#0, %38 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %112 = addi %103#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %113 = andi %103#0, %112 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %114:2 = fork [2] %113 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %115 = cmpi eq, %114#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %116 = select %110#3[%105, %111] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %117 = select %110#2[%106, %114#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %118 = xori %110#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %119 = andi %118, %115 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %120 = ori %110#0, %119 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %121#2, %116 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %121#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %121#0, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %122 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %122, %0#1 : <i32>, <>
  }
}

