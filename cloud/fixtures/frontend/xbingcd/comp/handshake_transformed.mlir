module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %11:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %12 = mux %23#0 [%11#1, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %23#1 [%9, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %15 = mux %23#2 [%6, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16:4 = fork [4] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %19 = mux %23#3 [%11#0, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %21 = mux %23#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %22:9 = fork [9] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %35 = andi %17, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %37 = cmpi eq, %35, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %cs2_19s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %cs2_19c = constant %cs2_19s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %39 = shrui %16#3, %cs2_19c {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %cs2_18s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %cs2_18c = constant %cs2_18s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %40 = shrui %14#1, %cs2_18c {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %41 = xori %16#2, %22#8 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %cs2_17s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %cs2_17c = constant %cs2_17s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %42 = shrui %41, %cs2_17c {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %43 = andi %16#1, %22#7 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %44 = addi %42, %43 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %45 = shrui %14#0, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %46 = addi %45, %20#4 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %47 = select %38#0[%39, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %48:5 = fork [5] %47 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %49 = trunci %48#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %51 = select %38#1[%40, %46] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %53 = shrui %12, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %cs3_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %cs3_4c = constant %cs3_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %55 = cmpi eq, %54#3, %cs3_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %56:4 = fork [4] %55 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %57 = andi %49, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %59 = cmpi eq, %57, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %61 = shrui %48#4, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %62 = shrui %52#2, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %63 = xori %48#3, %22#6 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %64 = shrui %63, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %65 = andi %48#2, %22#5 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %66 = addi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %67 = shrui %52#1, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %68 = addi %67, %20#3 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %69 = select %60#0[%61, %66] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %70:5 = fork [5] %69 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %71 = trunci %70#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %73 = select %60#1[%62, %68] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %74:3 = fork [3] %73 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %75 = shrui %54#2, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %cs3_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %cs3_3c = constant %cs3_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %77 = cmpi eq, %76#2, %cs3_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %78 = select %56#3[%48#1, %70#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %79 = select %56#2[%52#0, %74#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %80 = select %56#1[%54#1, %76#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %cs3_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %cs3_2c = constant %cs3_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %81 = cmpi ne, %54#0, %cs3_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %82 = andi %81, %77 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %83 = ori %56#0, %82 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %84:5 = fork [5] %83 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %85 = andi %71, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %cs8_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %87 = cmpi eq, %85, %cs8_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %89 = shrui %70#3, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %90 = shrui %74#1, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %91 = xori %70#2, %22#4 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %92 = shrui %91, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %93 = andi %70#1, %22#3 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %94 = addi %92, %93 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %95 = shrui %74#0, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %96 = addi %95, %20#2 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %97 = select %88#0[%89, %94] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %98:5 = fork [5] %97 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %100 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %101 = select %88#1[%90, %96] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %103 = shrui %76#0, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %104:3 = fork [3] %103 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %cs3_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %105 = cmpi eq, %104#2, %cs3_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %106 = select %84#4[%78, %98#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %107 = select %84#3[%79, %102#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %108 = select %84#2[%80, %104#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %109 = xori %84#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i1>
    %110 = andi %109, %105 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %111 = ori %84#0, %110 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %112:5 = fork [5] %111 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %113 = andi %99, %100 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %114 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %115 = cmpi eq, %113, %114 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %117 = shrui %98#3, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %118 = shrui %102#1, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %119 = xori %98#2, %22#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %120 = shrui %119, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %121 = andi %98#1, %22#1 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %122 = addi %120, %121 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %123 = shrui %102#0, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %124 = addi %123, %20#1 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %125 = select %116#0[%117, %122] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %126 = select %116#1[%118, %124] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %127 = shrui %104#0, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %128:2 = fork [2] %127 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %129 = cmpi eq, %128#1, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %130 = select %112#4[%106, %125] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %131 = select %112#3[%107, %126] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %132 = select %112#2[%108, %128#0] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %133 = xori %112#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori8"} : <i1>
    %134 = andi %133, %129 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %135 = ori %112#0, %134 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %136:6 = fork [6] %135 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %136#5, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %136#4, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %136#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %136#2, %132 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %136#1, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %136#0, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %137 = mux %141#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %138:2 = fork [2] %137 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i64>
    %139 = mux %141#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %140:2 = fork [2] %139 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %141:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork34"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %142 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %143 = constant %142 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %144 = xori %138#1, %140#1 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i64>
    %145 = shrui %144, %143 {handshake.bb = 2 : ui32, handshake.name = "shrui20"} : <i64>
    %146 = xori %140#0, %145 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i64>
    %147 = xori %146, %138#0 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %148, %0#2 : <i32>, <>
  }
}

