module {
  handshake.func @collatz(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %9 = mux %15#0 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = mux %15#1 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:8 = fork [8] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %34 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %39 = andi %11, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %41 = cmpi eq, %39, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %cs2_33s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_33"} : <>
    %cs2_33c = constant %cs2_33s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_33", value = 1 : i32} : <>, <i32>
    %42 = shrsi %10#3, %cs2_33c {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %cs2_32s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_32"} : <>
    %cs2_32c = constant %cs2_32s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_32", value = 1 : i32} : <>, <i32>
    %43 = shli %10#2, %cs2_32c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %44 = addi %10#1, %43 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %cs2_31s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_31"} : <>
    %cs2_31c = constant %cs2_31s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_31", value = 1 : i32} : <>, <i32>
    %45 = addi %44, %cs2_31c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %46 = select %41[%42, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47:7 = fork [7] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %48 = trunci %47#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs2_30s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_30"} : <>
    %cs2_30c = constant %cs2_30s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_30", value = 1 : i32} : <>, <i32>
    %50 = addi %14#7, %cs2_30c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %cs2_29s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_29"} : <>
    %cs2_29c = constant %cs2_29s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_29", value = 1 : i32} : <>, <i32>
    %51 = cmpi eq, %47#6, %cs2_29c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %53 = andi %48, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %cs5_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %55 = cmpi eq, %53, %cs5_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs2_28s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_28"} : <>
    %cs2_28c = constant %cs2_28s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_28", value = 1 : i32} : <>, <i32>
    %56 = shrsi %47#5, %cs2_28c {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %cs2_27s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_27"} : <>
    %cs2_27c = constant %cs2_27s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_27", value = 1 : i32} : <>, <i32>
    %57 = shli %47#4, %cs2_27c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %58 = addi %47#3, %57 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %cs2_26s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_26"} : <>
    %cs2_26c = constant %cs2_26s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_26", value = 1 : i32} : <>, <i32>
    %59 = addi %58, %cs2_26c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %60 = select %55[%56, %59] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %61:6 = fork [6] %60 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %64 = addi %14#6, %28 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs2_25s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_25"} : <>
    %cs2_25c = constant %cs2_25s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_25", value = 1 : i32} : <>, <i32>
    %65 = cmpi eq, %61#5, %cs2_25c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %66 = select %52#2[%47#2, %61#4] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %67 = select %52#1[%50, %64] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %cs2_24s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_24"} : <>
    %cs2_24c = constant %cs2_24s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_24", value = 1 : i32} : <>, <i32>
    %68 = cmpi ne, %47#1, %cs2_24c {handshake.bb = 1 : ui32, handshake.name = "cmpi17"} : <i32>
    %69 = andi %68, %65 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %70 = ori %52#0, %69 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %71:4 = fork [4] %70 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %cs6_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %72 = andi %62, %cs6_0c {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %cs7_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %74 = cmpi eq, %72, %cs7_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %cs2_23s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_23"} : <>
    %cs2_23c = constant %cs2_23s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_23", value = 1 : i32} : <>, <i32>
    %75 = shrsi %61#3, %cs2_23c {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %cs2_22s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_22"} : <>
    %cs2_22c = constant %cs2_22s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_22", value = 1 : i32} : <>, <i32>
    %76 = shli %61#2, %cs2_22c {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %77 = addi %61#1, %76 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %cs2_21s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_21"} : <>
    %cs2_21c = constant %cs2_21s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_21", value = 1 : i32} : <>, <i32>
    %78 = addi %77, %cs2_21c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %79 = select %74[%75, %78] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %80:6 = fork [6] %79 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %83 = addi %14#5, %20 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %cs2_20s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_20"} : <>
    %cs2_20c = constant %cs2_20s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_20", value = 1 : i32} : <>, <i32>
    %84 = cmpi eq, %80#5, %cs2_20c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %85 = select %71#3[%66, %80#4] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %86 = select %71#2[%67, %83] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %cs1_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %cs1_5c = constant %cs1_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %87 = xori %71#1, %cs1_5c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %88 = andi %87, %84 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %89 = ori %71#0, %88 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %cs8_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %91 = andi %81, %cs8_0c {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %cs9_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %93 = cmpi eq, %91, %cs9_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %cs2_19s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_19"} : <>
    %cs2_19c = constant %cs2_19s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_19", value = 1 : i32} : <>, <i32>
    %94 = shrsi %80#3, %cs2_19c {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %cs2_18s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_18"} : <>
    %cs2_18c = constant %cs2_18s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_18", value = 1 : i32} : <>, <i32>
    %95 = shli %80#2, %cs2_18c {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %96 = addi %80#1, %95 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %cs2_17s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_17"} : <>
    %cs2_17c = constant %cs2_17s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_17", value = 1 : i32} : <>, <i32>
    %97 = addi %96, %cs2_17c {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %98 = select %93[%94, %97] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %99:6 = fork [6] %98 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %100 = trunci %99#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %102 = addi %14#4, %30 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %cs2_16s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_16"} : <>
    %cs2_16c = constant %cs2_16s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_16", value = 1 : i32} : <>, <i32>
    %103 = cmpi eq, %99#5, %cs2_16c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %104 = select %90#3[%85, %99#4] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %105 = select %90#2[%86, %102] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %cs1_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %cs1_4c = constant %cs1_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %106 = xori %90#1, %cs1_4c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %107 = andi %106, %103 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %108 = ori %90#0, %107 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %109:4 = fork [4] %108 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %cs10_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %110 = andi %100, %cs10_0c {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %cs11_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %112 = cmpi eq, %110, %cs11_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %cs2_15s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_15"} : <>
    %cs2_15c = constant %cs2_15s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_15", value = 1 : i32} : <>, <i32>
    %113 = shrsi %99#3, %cs2_15c {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %cs2_14s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_14"} : <>
    %cs2_14c = constant %cs2_14s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_14", value = 1 : i32} : <>, <i32>
    %114 = shli %99#2, %cs2_14c {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %115 = addi %99#1, %114 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %cs2_13s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_13"} : <>
    %cs2_13c = constant %cs2_13s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_13", value = 1 : i32} : <>, <i32>
    %116 = addi %115, %cs2_13c {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %117 = select %112[%113, %116] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %118:6 = fork [6] %117 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %119 = trunci %118#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %121 = addi %14#3, %32 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %cs2_12s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_12"} : <>
    %cs2_12c = constant %cs2_12s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_12", value = 1 : i32} : <>, <i32>
    %122 = cmpi eq, %118#5, %cs2_12c {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %123 = select %109#3[%104, %118#4] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %124 = select %109#2[%105, %121] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %125 = xori %109#1, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %126 = andi %125, %122 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %127 = ori %109#0, %126 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %cs12_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %129 = andi %119, %cs12_0c {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %cs13_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %131 = cmpi eq, %129, %cs13_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %cs2_11s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_11"} : <>
    %cs2_11c = constant %cs2_11s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_11", value = 1 : i32} : <>, <i32>
    %132 = shrsi %118#3, %cs2_11c {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %cs2_10s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_10"} : <>
    %cs2_10c = constant %cs2_10s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_10", value = 1 : i32} : <>, <i32>
    %133 = shli %118#2, %cs2_10c {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %134 = addi %118#1, %133 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %cs2_9s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_9"} : <>
    %cs2_9c = constant %cs2_9s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_9", value = 1 : i32} : <>, <i32>
    %135 = addi %134, %cs2_9c {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %136 = select %131[%132, %135] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %137:6 = fork [6] %136 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %138 = trunci %137#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %140 = addi %14#2, %34 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %cs2_8s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %141 = cmpi eq, %137#5, %cs2_8c {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %142 = select %128#3[%123, %137#4] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %143 = select %128#2[%124, %140] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %144 = xori %128#1, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %145 = andi %144, %141 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %146 = ori %128#0, %145 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %147:4 = fork [4] %146 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %cs14_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %148 = andi %138, %cs14_0c {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %cs15_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %150 = cmpi eq, %148, %cs15_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %cs2_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %151 = shrsi %137#3, %cs2_7c {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %cs2_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %152 = shli %137#2, %cs2_6c {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %153 = addi %137#1, %152 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %cs2_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %154 = addi %153, %cs2_5c {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %155 = select %150[%151, %154] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %156:6 = fork [6] %155 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %157 = trunci %156#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %158 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %159 = addi %14#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %cs2_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %160 = cmpi eq, %156#5, %cs2_4c {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %161 = select %147#3[%142, %156#4] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %162 = select %147#2[%143, %159] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %163 = xori %147#1, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %164 = andi %163, %160 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %165 = ori %147#0, %164 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %166:4 = fork [4] %165 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i1>
    %167 = andi %157, %158 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %168 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %169 = cmpi eq, %167, %168 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %170 = shrsi %156#3, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %171 = shli %156#2, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %172 = addi %156#1, %171 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %173 = addi %172, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %174 = select %169[%170, %173] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %175:2 = fork [2] %174 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %176 = addi %14#0, %38 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %177 = cmpi eq, %175#1, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %178 = select %166#3[%161, %175#0] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %179 = select %166#2[%162, %176] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %180 = xori %166#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %181 = andi %180, %177 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %182 = ori %166#0, %181 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %183:3 = fork [3] %182 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %183#2, %179 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %183#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %183#0, %178 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %184 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_10 {handshake.name = "sink2"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %184, %0#1 : <i32>, <>
  }
}

