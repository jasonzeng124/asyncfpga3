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
    %17 = merge %falseResult_69 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %18:3 = fork [3] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %19 = merge %falseResult_71 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_67]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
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
    %43:6 = fork [6] %42 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i32>
    %result_24, %index_25 = control_merge [%37, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %44:4 = fork [4] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i1>
    %51 = cmpi sgt, %39#3, %43#5 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i1>
    %cs1_3s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %53 = shli %39#2, %cs1_3c {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %55 = cmpi sgt, %54#2, %43#4 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %cs1_2s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %56 = shli %54#1, %cs1_2c {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %58 = select %52#1[%39#1, %54#0] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %59 = cmpi sle, %39#0, %43#3 {handshake.bb = 4 : ui32, handshake.name = "cmpi17"} : <i32>
    %60 = andi %59, %55 {handshake.bb = 4 : ui32, handshake.name = "andi0"} : <i1>
    %61 = ori %52#0, %60 {handshake.bb = 4 : ui32, handshake.name = "ori0"} : <i1>
    %62:3 = fork [3] %61 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %63 = cmpi sgt, %57#2, %43#2 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %cs1_1s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %64 = shli %57#1, %cs1_1c {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %66 = select %62#2[%58, %57#0] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %cs0_1s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %67 = xori %62#1, %cs0_1c {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i1>
    %68 = andi %67, %63 {handshake.bb = 4 : ui32, handshake.name = "andi1"} : <i1>
    %69 = ori %62#0, %68 {handshake.bb = 4 : ui32, handshake.name = "ori1"} : <i1>
    %70:3 = fork [3] %69 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %71 = cmpi sgt, %65#2, %43#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %cs1_0s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %72 = shli %65#1, %cs1_0c {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i32>
    %73 = select %70#2[%66, %65#0] {handshake.bb = 4 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %cs0_0s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %74 = xori %70#1, %cs0_0c {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i1>
    %75 = andi %74, %71 {handshake.bb = 4 : ui32, handshake.name = "andi2"} : <i1>
    %76 = ori %70#0, %75 {handshake.bb = 4 : ui32, handshake.name = "ori2"} : <i1>
    %77:6 = fork [6] %76 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %77#5, %73 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink10"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %77#4, %40 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %77#3, %41 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %77#2, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %77#1, %72 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %77#0, %43#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %78 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %80 = merge %trueResult_28 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %81 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %result_38, %index_39 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink13"} : <i1>
    %83 = cmpi slt, %79#1, %82#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %84:4 = fork [4] %83 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %84#3, %80 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %85:2 = fork [2] %falseResult_41 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %86:2 = fork [2] %trueResult_40 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %84#2, %82#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %84#1, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %84#0, %79#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink14"} : <i32>
    %87 = mux %94#0 [%falseResult_47, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %88:3 = fork [3] %87 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %89 = mux %94#1 [%85#1, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %90:3 = fork [3] %89 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %91 = mux %94#2 [%85#0, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %94#3 [%falseResult_43, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %93:6 = fork [6] %92 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %result_48, %index_49 = control_merge [%falseResult_45, %falseResult_57]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %94:4 = fork [4] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %101 = cmpi slt, %90#2, %88#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %102 = subi %90#1, %88#1 {handshake.bb = 6 : ui32, handshake.name = "subi0"} : <i32>
    %103 = select %101[%90#0, %102] {handshake.bb = 6 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %104:4 = fork [4] %103 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %cs3_3s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_3"} : <>
    %cs3_3c = constant %cs3_3s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_3", value = 1 : i32} : <>, <i32>
    %105 = shrsi %88#0, %cs3_3c {handshake.bb = 6 : ui32, handshake.name = "shrsi1"} : <i32>
    %106:5 = fork [5] %105 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i32>
    %107 = cmpi slt, %106#4, %93#5 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %109 = cmpi slt, %104#3, %106#3 {handshake.bb = 6 : ui32, handshake.name = "cmpi10"} : <i32>
    %110 = subi %104#2, %106#2 {handshake.bb = 6 : ui32, handshake.name = "subi1"} : <i32>
    %111 = select %109[%104#1, %110] {handshake.bb = 6 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %112:4 = fork [4] %111 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %cs3_2s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_2"} : <>
    %cs3_2c = constant %cs3_2s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_2", value = 1 : i32} : <>, <i32>
    %113 = shrsi %106#1, %cs3_2c {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %114:4 = fork [4] %113 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %115 = cmpi slt, %114#3, %93#4 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %116 = select %108#1[%104#0, %112#3] {handshake.bb = 6 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %117 = cmpi sge, %106#0, %93#3 {handshake.bb = 6 : ui32, handshake.name = "cmpi18"} : <i32>
    %118 = andi %117, %115 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i1>
    %119 = ori %108#0, %118 {handshake.bb = 6 : ui32, handshake.name = "ori3"} : <i1>
    %120:3 = fork [3] %119 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i1>
    %121 = cmpi slt, %112#2, %114#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi12"} : <i32>
    %122 = subi %112#1, %114#1 {handshake.bb = 6 : ui32, handshake.name = "subi2"} : <i32>
    %123 = select %121[%112#0, %122] {handshake.bb = 6 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %124:4 = fork [4] %123 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %cs3_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_1", value = 1 : i32} : <>, <i32>
    %125 = shrsi %114#0, %cs3_1c {handshake.bb = 6 : ui32, handshake.name = "shrsi3"} : <i32>
    %126:4 = fork [4] %125 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %127 = cmpi slt, %126#3, %93#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi13"} : <i32>
    %128 = select %120#2[%116, %124#3] {handshake.bb = 6 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %cs2_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_1", value = true} : <>, <i1>
    %129 = xori %120#1, %cs2_1c {handshake.bb = 6 : ui32, handshake.name = "xori2"} : <i1>
    %130 = andi %129, %127 {handshake.bb = 6 : ui32, handshake.name = "andi4"} : <i1>
    %131 = ori %120#0, %130 {handshake.bb = 6 : ui32, handshake.name = "ori4"} : <i1>
    %132:3 = fork [3] %131 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i1>
    %133 = cmpi slt, %124#2, %126#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi14"} : <i32>
    %134 = subi %124#1, %126#1 {handshake.bb = 6 : ui32, handshake.name = "subi3"} : <i32>
    %135 = select %133[%124#0, %134] {handshake.bb = 6 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i32>
    %cs3_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_0", value = 1 : i32} : <>, <i32>
    %137 = shrsi %126#0, %cs3_0c {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i32>
    %139 = cmpi slt, %138#1, %93#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi15"} : <i32>
    %140 = select %132#2[%128, %136#1] {handshake.bb = 6 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %cs2_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_0", value = true} : <>, <i1>
    %141 = xori %132#1, %cs2_0c {handshake.bb = 6 : ui32, handshake.name = "xori3"} : <i1>
    %142 = andi %141, %139 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i1>
    %143 = ori %132#0, %142 {handshake.bb = 6 : ui32, handshake.name = "ori5"} : <i1>
    %144:6 = fork [6] %143 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %144#5, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink15"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %144#4, %91 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %144#3, %93#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %144#2, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %144#1, %138#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink16"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %144#0, %136#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink17"} : <i32>
    %145 = mux %148#0 [%86#1, %trueResult_50] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %148#1 [%86#0, %trueResult_52] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %148#2 [%trueResult_42, %trueResult_54] {handshake.bb = 7 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%trueResult_44, %trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %148:3 = fork [3] %index_63 {handshake.bb = 7 : ui32, handshake.name = "fork48"} : <i1>
    %149:3 = fork [3] %result_62 {handshake.bb = 7 : ui32, handshake.name = "fork49"} : <>
    %150 = constant %149#2 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %151 = source {handshake.bb = 7 : ui32, handshake.name = "source7"} : <>
    %152 = constant %151 {handshake.bb = 7 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %153 = cmpi eq, %145, %150 {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i32>
    %154:4 = fork [4] %153 {handshake.bb = 7 : ui32, handshake.name = "fork50"} : <i1>
    %155 = addi %147, %152 {handshake.bb = 7 : ui32, handshake.name = "addi0"} : <i32>
    %156 = constant %149#0 {handshake.bb = 7 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %trueResult_64, %falseResult_65 = cond_br %154#0, %156 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <i1>
    sink %falseResult_65 {handshake.name = "sink18"} : <i1>
    %trueResult_66, %falseResult_67 = cond_br %154#3, %149#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %154#2, %155 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_68 {handshake.name = "sink19"} : <i32>
    %trueResult_70, %falseResult_71 = cond_br %154#1, %146 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_70 {handshake.name = "sink20"} : <i32>
    %157 = mux %index_73 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_64] {handshake.bb = 8 : ui32, handshake.name = "mux13"} : <i2>, [<i1>, <i1>, <i1>, <i1>] to <i1>
    %158 = extui %157 {handshake.bb = 8 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_72, %index_73 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_66]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>, <>] to <>, <i2>
    sink %result_72 {handshake.name = "sink21"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %158, %0#1 : <i32>, <>
  }
}

