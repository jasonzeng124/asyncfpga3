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
    %20:9 = fork [9] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %21 = mux %23#4 [%falseResult_7, %falseResult_19] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %22:17 = fork [17] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i64>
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
    %cs2_39s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_39"} : <>
    %cs2_39c = constant %cs2_39s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_39", value = 1 : i64} : <>, <i64>
    %39 = shrui %16#3, %cs2_39c {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %cs2_38s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_38"} : <>
    %cs2_38c = constant %cs2_38s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_38", value = 1 : i64} : <>, <i64>
    %40 = shrui %14#1, %cs2_38c {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %41 = xori %16#2, %22#16 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %cs2_37s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_37"} : <>
    %cs2_37c = constant %cs2_37s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_37", value = 1 : i64} : <>, <i64>
    %42 = shrui %41, %cs2_37c {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i64>
    %43 = andi %16#1, %22#15 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %44 = addi %42, %43 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %cs2_36s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_36"} : <>
    %cs2_36c = constant %cs2_36s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_36", value = 1 : i64} : <>, <i64>
    %45 = shrui %14#0, %cs2_36c {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i64>
    %46 = addi %45, %20#8 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %47 = select %38#0[%39, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %48:5 = fork [5] %47 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %49 = trunci %48#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %51 = select %38#1[%40, %46] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %cs2_35s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_35"} : <>
    %cs2_35c = constant %cs2_35s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_35", value = 1 : i64} : <>, <i64>
    %53 = shrui %12, %cs2_35c {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i64>
    %54:4 = fork [4] %53 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %cs3_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_8"} : <>
    %cs3_8c = constant %cs3_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_8", value = 0 : i64} : <>, <i64>
    %55 = cmpi eq, %54#3, %cs3_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %56:4 = fork [4] %55 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %57 = andi %49, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %59 = cmpi eq, %57, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %cs2_34s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_34"} : <>
    %cs2_34c = constant %cs2_34s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_34", value = 1 : i64} : <>, <i64>
    %61 = shrui %48#4, %cs2_34c {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i64>
    %cs2_33s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %cs2_33c = constant %cs2_33s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i64} : <>, <i64>
    %62 = shrui %52#2, %cs2_33c {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i64>
    %63 = xori %48#3, %22#14 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %cs2_32s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %cs2_32c = constant %cs2_32s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %64 = shrui %63, %cs2_32c {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i64>
    %65 = andi %48#2, %22#13 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %66 = addi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %cs2_31s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %cs2_31c = constant %cs2_31s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %67 = shrui %52#1, %cs2_31c {handshake.bb = 1 : ui32, handshake.name = "shrui8"} : <i64>
    %68 = addi %67, %20#7 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %69 = select %60#0[%61, %66] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %70:5 = fork [5] %69 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %71 = trunci %70#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %73 = select %60#1[%62, %68] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %74:3 = fork [3] %73 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %cs2_30s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %cs2_30c = constant %cs2_30s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %75 = shrui %54#2, %cs2_30c {handshake.bb = 1 : ui32, handshake.name = "shrui9"} : <i64>
    %76:3 = fork [3] %75 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %cs3_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_7"} : <>
    %cs3_7c = constant %cs3_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_7", value = 0 : i64} : <>, <i64>
    %77 = cmpi eq, %76#2, %cs3_7c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %78 = select %56#3[%48#1, %70#4] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %79 = select %56#2[%52#0, %74#2] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %80 = select %56#1[%54#1, %76#1] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %cs3_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_6"} : <>
    %cs3_6c = constant %cs3_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_6", value = 0 : i64} : <>, <i64>
    %81 = cmpi ne, %54#0, %cs3_6c {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %82 = andi %81, %77 {handshake.bb = 1 : ui32, handshake.name = "andi16"} : <i1>
    %83 = ori %56#0, %82 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %84:5 = fork [5] %83 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %85 = andi %71, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %cs8_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %87 = cmpi eq, %85, %cs8_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %cs2_29s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %cs2_29c = constant %cs2_29s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %89 = shrui %70#3, %cs2_29c {handshake.bb = 1 : ui32, handshake.name = "shrui10"} : <i64>
    %cs2_28s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %cs2_28c = constant %cs2_28s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %90 = shrui %74#1, %cs2_28c {handshake.bb = 1 : ui32, handshake.name = "shrui11"} : <i64>
    %91 = xori %70#2, %22#12 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i64>
    %cs2_27s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %cs2_27c = constant %cs2_27s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %92 = shrui %91, %cs2_27c {handshake.bb = 1 : ui32, handshake.name = "shrui12"} : <i64>
    %93 = andi %70#1, %22#11 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %94 = addi %92, %93 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %cs2_26s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %cs2_26c = constant %cs2_26s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %95 = shrui %74#0, %cs2_26c {handshake.bb = 1 : ui32, handshake.name = "shrui13"} : <i64>
    %96 = addi %95, %20#6 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %97 = select %88#0[%89, %94] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %98:5 = fork [5] %97 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i64>
    %99 = trunci %98#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %101 = select %88#1[%90, %96] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %102:3 = fork [3] %101 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %cs2_25s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %cs2_25c = constant %cs2_25s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %103 = shrui %76#0, %cs2_25c {handshake.bb = 1 : ui32, handshake.name = "shrui14"} : <i64>
    %104:3 = fork [3] %103 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %cs3_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_5"} : <>
    %cs3_5c = constant %cs3_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_5", value = 0 : i64} : <>, <i64>
    %105 = cmpi eq, %104#2, %cs3_5c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %106 = select %84#4[%78, %98#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %107 = select %84#3[%79, %102#2] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %108 = select %84#2[%80, %104#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %109 = xori %84#1, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "xori11"} : <i1>
    %110 = andi %109, %105 {handshake.bb = 1 : ui32, handshake.name = "andi17"} : <i1>
    %111 = ori %84#0, %110 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %112:5 = fork [5] %111 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %cs9_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = true} : <>, <i1>
    %113 = andi %99, %cs9_0c {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %cs10_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = false} : <>, <i1>
    %115 = cmpi eq, %113, %cs10_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i1>
    %cs2_24s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %cs2_24c = constant %cs2_24s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %117 = shrui %98#3, %cs2_24c {handshake.bb = 1 : ui32, handshake.name = "shrui15"} : <i64>
    %cs2_23s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %cs2_23c = constant %cs2_23s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %118 = shrui %102#1, %cs2_23c {handshake.bb = 1 : ui32, handshake.name = "shrui16"} : <i64>
    %119 = xori %98#2, %22#10 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i64>
    %cs2_22s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %cs2_22c = constant %cs2_22s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %120 = shrui %119, %cs2_22c {handshake.bb = 1 : ui32, handshake.name = "shrui17"} : <i64>
    %121 = andi %98#1, %22#9 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %122 = addi %120, %121 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %cs2_21s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %cs2_21c = constant %cs2_21s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %123 = shrui %102#0, %cs2_21c {handshake.bb = 1 : ui32, handshake.name = "shrui18"} : <i64>
    %124 = addi %123, %20#5 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %125 = select %116#0[%117, %122] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %126:5 = fork [5] %125 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %127 = trunci %126#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %129 = select %116#1[%118, %124] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %130:3 = fork [3] %129 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i64>
    %cs2_20s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %cs2_20c = constant %cs2_20s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %131 = shrui %104#0, %cs2_20c {handshake.bb = 1 : ui32, handshake.name = "shrui19"} : <i64>
    %132:3 = fork [3] %131 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i64>
    %cs3_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %cs3_4c = constant %cs3_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 0 : i64} : <>, <i64>
    %133 = cmpi eq, %132#2, %cs3_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %134 = select %112#4[%106, %126#4] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %135 = select %112#3[%107, %130#2] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %136 = select %112#2[%108, %132#1] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %137 = xori %112#1, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "xori12"} : <i1>
    %138 = andi %137, %133 {handshake.bb = 1 : ui32, handshake.name = "andi18"} : <i1>
    %139 = ori %112#0, %138 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %140:5 = fork [5] %139 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i1>
    %cs11_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = true} : <>, <i1>
    %141 = andi %127, %cs11_0c {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %cs12_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = false} : <>, <i1>
    %143 = cmpi eq, %141, %cs12_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %144:2 = fork [2] %143 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %cs2_19s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %cs2_19c = constant %cs2_19s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %145 = shrui %126#3, %cs2_19c {handshake.bb = 1 : ui32, handshake.name = "shrui20"} : <i64>
    %cs2_18s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %cs2_18c = constant %cs2_18s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %146 = shrui %130#1, %cs2_18c {handshake.bb = 1 : ui32, handshake.name = "shrui21"} : <i64>
    %147 = xori %126#2, %22#8 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i64>
    %cs2_17s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %cs2_17c = constant %cs2_17s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %148 = shrui %147, %cs2_17c {handshake.bb = 1 : ui32, handshake.name = "shrui22"} : <i64>
    %149 = andi %126#1, %22#7 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i64>
    %150 = addi %148, %149 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %151 = shrui %130#0, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "shrui23"} : <i64>
    %152 = addi %151, %20#4 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %153 = select %144#0[%145, %150] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i64>
    %154:5 = fork [5] %153 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i64>
    %155 = trunci %154#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %157 = select %144#1[%146, %152] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %158:3 = fork [3] %157 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i64>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %159 = shrui %132#0, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "shrui24"} : <i64>
    %160:3 = fork [3] %159 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i64>
    %cs3_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %cs3_3c = constant %cs3_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 0 : i64} : <>, <i64>
    %161 = cmpi eq, %160#2, %cs3_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %162 = select %140#4[%134, %154#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %163 = select %140#3[%135, %158#2] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i64>
    %164 = select %140#2[%136, %160#1] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i64>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %165 = xori %140#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "xori13"} : <i1>
    %166 = andi %165, %161 {handshake.bb = 1 : ui32, handshake.name = "andi19"} : <i1>
    %167 = ori %140#0, %166 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %168:5 = fork [5] %167 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %cs13_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = true} : <>, <i1>
    %169 = andi %155, %cs13_0c {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %cs14_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = false} : <>, <i1>
    %171 = cmpi eq, %169, %cs14_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %172:2 = fork [2] %171 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i1>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %173 = shrui %154#3, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "shrui25"} : <i64>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %174 = shrui %158#1, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "shrui26"} : <i64>
    %175 = xori %154#2, %22#6 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i64>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %176 = shrui %175, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "shrui27"} : <i64>
    %177 = andi %154#1, %22#5 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i64>
    %178 = addi %176, %177 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %179 = shrui %158#0, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shrui28"} : <i64>
    %180 = addi %179, %20#3 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %181 = select %172#0[%173, %178] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %182:5 = fork [5] %181 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i64>
    %183 = trunci %182#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %185 = select %172#1[%174, %180] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i64>
    %186:3 = fork [3] %185 {handshake.bb = 1 : ui32, handshake.name = "fork41"} : <i64>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %187 = shrui %160#0, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "shrui29"} : <i64>
    %188:3 = fork [3] %187 {handshake.bb = 1 : ui32, handshake.name = "fork42"} : <i64>
    %cs3_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %cs3_2c = constant %cs3_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 0 : i64} : <>, <i64>
    %189 = cmpi eq, %188#2, %cs3_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %190 = select %168#4[%162, %182#4] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i64>
    %191 = select %168#3[%163, %186#2] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i64>
    %192 = select %168#2[%164, %188#1] {handshake.bb = 1 : ui32, handshake.name = "select30"} : <i1>, <i64>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %193 = xori %168#1, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "xori14"} : <i1>
    %194 = andi %193, %189 {handshake.bb = 1 : ui32, handshake.name = "andi20"} : <i1>
    %195 = ori %168#0, %194 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %196:5 = fork [5] %195 {handshake.bb = 1 : ui32, handshake.name = "fork43"} : <i1>
    %cs15_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = true} : <>, <i1>
    %197 = andi %183, %cs15_0c {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %cs16_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs16_0", value = false} : <>, <i1>
    %199 = cmpi eq, %197, %cs16_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %200:2 = fork [2] %199 {handshake.bb = 1 : ui32, handshake.name = "fork44"} : <i1>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %201 = shrui %182#3, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "shrui30"} : <i64>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %202 = shrui %186#1, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "shrui31"} : <i64>
    %203 = xori %182#2, %22#4 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i64>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %204 = shrui %203, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrui32"} : <i64>
    %205 = andi %182#1, %22#3 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i64>
    %206 = addi %204, %205 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %207 = shrui %186#0, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shrui33"} : <i64>
    %208 = addi %207, %20#2 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %209 = select %200#0[%201, %206] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i64>
    %210:5 = fork [5] %209 {handshake.bb = 1 : ui32, handshake.name = "fork45"} : <i64>
    %211 = trunci %210#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i64> to <i1>
    %212 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = true} : <>, <i1>
    %213 = select %200#1[%202, %208] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i64>
    %214:3 = fork [3] %213 {handshake.bb = 1 : ui32, handshake.name = "fork46"} : <i64>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %215 = shrui %188#0, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "shrui34"} : <i64>
    %216:3 = fork [3] %215 {handshake.bb = 1 : ui32, handshake.name = "fork47"} : <i64>
    %cs3_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 0 : i64} : <>, <i64>
    %217 = cmpi eq, %216#2, %cs3_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %218 = select %196#4[%190, %210#4] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i64>
    %219 = select %196#3[%191, %214#2] {handshake.bb = 1 : ui32, handshake.name = "select35"} : <i1>, <i64>
    %220 = select %196#2[%192, %216#1] {handshake.bb = 1 : ui32, handshake.name = "select36"} : <i1>, <i64>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %221 = xori %196#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori15"} : <i1>
    %222 = andi %221, %217 {handshake.bb = 1 : ui32, handshake.name = "andi21"} : <i1>
    %223 = ori %196#0, %222 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %224:5 = fork [5] %223 {handshake.bb = 1 : ui32, handshake.name = "fork48"} : <i1>
    %225 = andi %211, %212 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %226 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = false} : <>, <i1>
    %227 = cmpi eq, %225, %226 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %228:2 = fork [2] %227 {handshake.bb = 1 : ui32, handshake.name = "fork49"} : <i1>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %229 = shrui %210#3, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "shrui35"} : <i64>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %230 = shrui %214#1, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrui36"} : <i64>
    %231 = xori %210#2, %22#2 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i64>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %232 = shrui %231, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shrui37"} : <i64>
    %233 = andi %210#1, %22#1 {handshake.bb = 1 : ui32, handshake.name = "andi15"} : <i64>
    %234 = addi %232, %233 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %235 = shrui %214#0, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "shrui38"} : <i64>
    %236 = addi %235, %20#1 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %237 = select %228#0[%229, %234] {handshake.bb = 1 : ui32, handshake.name = "select38"} : <i1>, <i64>
    %238 = select %228#1[%230, %236] {handshake.bb = 1 : ui32, handshake.name = "select39"} : <i1>, <i64>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %239 = shrui %216#0, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "shrui39"} : <i64>
    %240:2 = fork [2] %239 {handshake.bb = 1 : ui32, handshake.name = "fork50"} : <i64>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 0 : i64} : <>, <i64>
    %241 = cmpi eq, %240#1, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %242 = select %224#4[%218, %237] {handshake.bb = 1 : ui32, handshake.name = "select40"} : <i1>, <i64>
    %243 = select %224#3[%219, %238] {handshake.bb = 1 : ui32, handshake.name = "select41"} : <i1>, <i64>
    %244 = select %224#2[%220, %240#0] {handshake.bb = 1 : ui32, handshake.name = "select42"} : <i1>, <i64>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %245 = xori %224#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori16"} : <i1>
    %246 = andi %245, %241 {handshake.bb = 1 : ui32, handshake.name = "andi22"} : <i1>
    %247 = ori %224#0, %246 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %248:6 = fork [6] %247 {handshake.bb = 1 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %248#5, %242 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %248#4, %243 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %248#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %248#2, %244 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %248#1, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %248#0, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %trueResult_18 {handshake.name = "sink4"} : <i64>
    %249 = mux %253#0 [%7, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %250:2 = fork [2] %249 {handshake.bb = 2 : ui32, handshake.name = "fork52"} : <i64>
    %251 = mux %253#1 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %252:2 = fork [2] %251 {handshake.bb = 2 : ui32, handshake.name = "fork53"} : <i64>
    %result_20, %index_21 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %253:2 = fork [2] %index_21 {handshake.bb = 2 : ui32, handshake.name = "fork54"} : <i1>
    sink %result_20 {handshake.name = "sink5"} : <>
    %254 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %255 = constant %254 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 32 : i64} : <>, <i64>
    %256 = xori %250#1, %252#1 {handshake.bb = 2 : ui32, handshake.name = "xori8"} : <i64>
    %257 = shrui %256, %255 {handshake.bb = 2 : ui32, handshake.name = "shrui40"} : <i64>
    %258 = xori %252#0, %257 {handshake.bb = 2 : ui32, handshake.name = "xori9"} : <i64>
    %259 = xori %258, %250#0 {handshake.bb = 2 : ui32, handshake.name = "xori10"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %260, %0#2 : <i32>, <>
  }
}

