module {
  handshake.func @collatz64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i1>
    %13 = mux %15#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 6 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 7 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 8 : i32} : <>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %41 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %43 = cmpi eq, %41, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs2_32s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %cs2_32c = constant %cs2_32s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i64} : <>, <i64>
    %44 = shrsi %10#3, %cs2_32c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i64>
    %cs2_31s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %cs2_31c = constant %cs2_31s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i64} : <>, <i64>
    %45 = shli %10#2, %cs2_31c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %46 = addi %10#1, %45 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %cs2_30s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %cs2_30c = constant %cs2_30s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i64} : <>, <i64>
    %47 = addi %46, %cs2_30c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %48 = select %43[%44, %47] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %49:7 = fork [7] %48 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %50 = trunci %49#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %52 = addi %14#7, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs2_29s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %cs2_29c = constant %cs2_29s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i64} : <>, <i64>
    %53 = cmpi eq, %49#6, %cs2_29c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %54:3 = fork [3] %53 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %55 = andi %50, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %57 = cmpi eq, %55, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs2_28s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %cs2_28c = constant %cs2_28s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i64} : <>, <i64>
    %58 = shrsi %49#5, %cs2_28c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i64>
    %cs2_27s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %cs2_27c = constant %cs2_27s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i64} : <>, <i64>
    %59 = shli %49#4, %cs2_27c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %60 = addi %49#3, %59 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %cs2_26s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %cs2_26c = constant %cs2_26s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i64} : <>, <i64>
    %61 = addi %60, %cs2_26c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i64>
    %62 = select %57[%58, %61] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %63:6 = fork [6] %62 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %64 = trunci %63#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i1>
    %66 = addi %14#6, %28 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs2_25s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %cs2_25c = constant %cs2_25s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i64} : <>, <i64>
    %67 = cmpi eq, %63#5, %cs2_25c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %68 = select %54#2[%49#2, %63#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %69 = select %54#1[%52, %66] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %cs2_24s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %cs2_24c = constant %cs2_24s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i64} : <>, <i64>
    %70 = cmpi ne, %49#1, %cs2_24c {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i64>
    %71 = andi %70, %67 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %72 = ori %54#0, %71 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %73:4 = fork [4] %72 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %74 = andi %64, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %76 = cmpi eq, %74, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %cs2_23s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %cs2_23c = constant %cs2_23s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i64} : <>, <i64>
    %77 = shrsi %63#3, %cs2_23c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i64>
    %cs2_22s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %cs2_22c = constant %cs2_22s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i64} : <>, <i64>
    %78 = shli %63#2, %cs2_22c {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %79 = addi %63#1, %78 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %cs2_21s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %cs2_21c = constant %cs2_21s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i64} : <>, <i64>
    %80 = addi %79, %cs2_21c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i64>
    %81 = select %76[%77, %80] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %82:6 = fork [6] %81 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %83 = trunci %82#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i1>
    %85 = addi %14#5, %30 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %cs2_20s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %cs2_20c = constant %cs2_20s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i64} : <>, <i64>
    %86 = cmpi eq, %82#5, %cs2_20c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %87 = select %73#3[%68, %82#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %88 = select %73#2[%69, %85] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %89 = xori %73#1, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %90 = andi %89, %86 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %91 = ori %73#0, %90 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %cs8_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %93 = andi %83, %cs8_0c {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %cs9_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %95 = cmpi eq, %93, %cs9_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %cs2_19s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %cs2_19c = constant %cs2_19s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i64} : <>, <i64>
    %96 = shrsi %82#3, %cs2_19c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i64>
    %cs2_18s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %cs2_18c = constant %cs2_18s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i64} : <>, <i64>
    %97 = shli %82#2, %cs2_18c {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %98 = addi %82#1, %97 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %cs2_17s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %cs2_17c = constant %cs2_17s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i64} : <>, <i64>
    %99 = addi %98, %cs2_17c {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i64>
    %100 = select %95[%96, %99] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %101:6 = fork [6] %100 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %102 = trunci %101#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i64> to <i1>
    %104 = addi %14#4, %32 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i64} : <>, <i64>
    %105 = cmpi eq, %101#5, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %106 = select %92#3[%87, %101#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %107 = select %92#2[%88, %104] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %108 = xori %92#1, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %109 = andi %108, %105 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %110 = ori %92#0, %109 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %cs10_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %112 = andi %102, %cs10_0c {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %cs11_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %114 = cmpi eq, %112, %cs11_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i64} : <>, <i64>
    %115 = shrsi %101#3, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i64>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i64} : <>, <i64>
    %116 = shli %101#2, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %117 = addi %101#1, %116 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i64>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i64} : <>, <i64>
    %118 = addi %117, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i64>
    %119 = select %114[%115, %118] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %120:6 = fork [6] %119 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %121 = trunci %120#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i1>
    %123 = addi %14#3, %34 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i64} : <>, <i64>
    %124 = cmpi eq, %120#5, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i64>
    %125 = select %111#3[%106, %120#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %126 = select %111#2[%107, %123] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %127 = xori %111#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %128 = andi %127, %124 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %129 = ori %111#0, %128 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %130:4 = fork [4] %129 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %cs12_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %131 = andi %121, %cs12_0c {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %cs13_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %133 = cmpi eq, %131, %cs13_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i64} : <>, <i64>
    %134 = shrsi %120#3, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i64>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i64} : <>, <i64>
    %135 = shli %120#2, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %136 = addi %120#1, %135 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i64>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i64} : <>, <i64>
    %137 = addi %136, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i64>
    %138 = select %133[%134, %137] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i64>
    %139:6 = fork [6] %138 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %140 = trunci %139#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i64> to <i1>
    %142 = addi %14#2, %36 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i64} : <>, <i64>
    %143 = cmpi eq, %139#5, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i64>
    %144 = select %130#3[%125, %139#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i64>
    %145 = select %130#2[%126, %142] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %146 = xori %130#1, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %147 = andi %146, %143 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %148 = ori %130#0, %147 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %149:4 = fork [4] %148 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %cs14_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %150 = andi %140, %cs14_0c {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %cs15_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %152 = cmpi eq, %150, %cs15_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i64} : <>, <i64>
    %153 = shrsi %139#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i64>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i64} : <>, <i64>
    %154 = shli %139#2, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %155 = addi %139#1, %154 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i64>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i64} : <>, <i64>
    %156 = addi %155, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i64>
    %157 = select %152[%153, %156] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i64>
    %158:6 = fork [6] %157 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %159 = trunci %158#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i1>
    %160 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %161 = addi %14#1, %38 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i64} : <>, <i64>
    %162 = cmpi eq, %158#5, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i64>
    %163 = select %149#3[%144, %158#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i64>
    %164 = select %149#2[%145, %161] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %165 = xori %149#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %166 = andi %165, %162 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %167 = ori %149#0, %166 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %168:4 = fork [4] %167 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %169 = andi %159, %160 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %170 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %171 = cmpi eq, %169, %170 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i64} : <>, <i64>
    %172 = shrsi %158#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i64>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i64} : <>, <i64>
    %173 = shli %158#2, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %174 = addi %158#1, %173 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i64>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i64} : <>, <i64>
    %175 = addi %174, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i64>
    %176 = select %171[%172, %175] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i64>
    %177:2 = fork [2] %176 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %178 = addi %14#0, %40 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i64} : <>, <i64>
    %179 = cmpi eq, %177#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i64>
    %180 = select %168#3[%163, %177#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i64>
    %181 = select %168#2[%164, %178] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %182 = xori %168#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %183 = andi %182, %179 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %184 = ori %168#0, %183 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %185:3 = fork [3] %184 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %185#2, %181 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %185#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %185#0, %180 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %186 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %186, %0#1 : <i32>, <>
  }
}

