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
    %17 = merge %falseResult_67 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %18:3 = fork [3] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %19 = merge %falseResult_69 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_65]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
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
    %52:3 = fork [3] %51 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i1>
    %cs1_3s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %53 = shli %39#2, %cs1_3c {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %55 = cmpi sgt, %54#3, %43#4 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %cs1_2s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %56 = shli %54#2, %cs1_2c {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %58 = select %52#2[%39#1, %54#1] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %59 = select %52#1[%54#0, %57#3] {handshake.bb = 4 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %60 = cmpi sle, %39#0, %43#3 {handshake.bb = 4 : ui32, handshake.name = "cmpi17"} : <i32>
    %61 = andi %60, %55 {handshake.bb = 4 : ui32, handshake.name = "andi0"} : <i1>
    %62 = ori %52#0, %61 {handshake.bb = 4 : ui32, handshake.name = "ori0"} : <i1>
    %63:4 = fork [4] %62 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %64 = cmpi sgt, %57#2, %43#2 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %cs1_1s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %65 = shli %57#1, %cs1_1c {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i32>
    %66:4 = fork [4] %65 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %67 = select %63#3[%58, %57#0] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %68 = select %63#2[%59, %66#3] {handshake.bb = 4 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %cs0_1s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %69 = xori %63#1, %cs0_1c {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i1>
    %70 = andi %69, %64 {handshake.bb = 4 : ui32, handshake.name = "andi1"} : <i1>
    %71 = ori %63#0, %70 {handshake.bb = 4 : ui32, handshake.name = "ori1"} : <i1>
    %72:4 = fork [4] %71 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %73 = cmpi sgt, %66#2, %43#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %cs1_0s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 4 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %74 = shli %66#1, %cs1_0c {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i32>
    %75 = select %72#3[%67, %66#0] {handshake.bb = 4 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %76 = select %72#2[%68, %74] {handshake.bb = 4 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %cs0_0s = source {handshake.bb = 4 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 4 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %77 = xori %72#1, %cs0_0c {handshake.bb = 4 : ui32, handshake.name = "xori1"} : <i1>
    %78 = andi %77, %73 {handshake.bb = 4 : ui32, handshake.name = "andi2"} : <i1>
    %79 = ori %72#0, %78 {handshake.bb = 4 : ui32, handshake.name = "ori2"} : <i1>
    %80:6 = fork [6] %79 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %80#5, %75 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink10"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %80#4, %40 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %80#3, %41 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %80#2, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %80#1, %76 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %80#0, %43#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %81 = merge %trueResult_26 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %83 = merge %trueResult_28 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %84 = merge %trueResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %result_38, %index_39 = control_merge [%trueResult_32]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink13"} : <i1>
    %86 = cmpi slt, %82#1, %85#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %87#3, %83 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %88:2 = fork [2] %falseResult_41 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %89:2 = fork [2] %trueResult_40 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %87#2, %85#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %87#1, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %87#0, %82#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink14"} : <i32>
    %90 = mux %97#0 [%falseResult_47, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %91:3 = fork [3] %90 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %92 = mux %97#1 [%88#1, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %93:3 = fork [3] %92 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %94 = mux %97#2 [%88#0, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %95 = mux %97#3 [%falseResult_43, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %96:6 = fork [6] %95 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %result_48, %index_49 = control_merge [%falseResult_45, %falseResult_57]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %97:4 = fork [4] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %104 = cmpi slt, %93#2, %91#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %105 = subi %93#1, %91#1 {handshake.bb = 6 : ui32, handshake.name = "subi0"} : <i32>
    %106 = select %104[%93#0, %105] {handshake.bb = 6 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %107:4 = fork [4] %106 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %cs3_3s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_3"} : <>
    %cs3_3c = constant %cs3_3s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_3", value = 1 : i32} : <>, <i32>
    %108 = shrsi %91#0, %cs3_3c {handshake.bb = 6 : ui32, handshake.name = "shrsi1"} : <i32>
    %109:6 = fork [6] %108 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i32>
    %110 = cmpi slt, %109#5, %96#5 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %112 = cmpi slt, %107#3, %109#4 {handshake.bb = 6 : ui32, handshake.name = "cmpi10"} : <i32>
    %113 = subi %107#2, %109#3 {handshake.bb = 6 : ui32, handshake.name = "subi1"} : <i32>
    %114 = select %112[%107#1, %113] {handshake.bb = 6 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %115:4 = fork [4] %114 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %cs3_2s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_2"} : <>
    %cs3_2c = constant %cs3_2s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_2", value = 1 : i32} : <>, <i32>
    %116 = shrsi %109#2, %cs3_2c {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %117:5 = fork [5] %116 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %118 = cmpi slt, %117#4, %96#4 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %119 = select %111#2[%107#0, %115#3] {handshake.bb = 6 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %120 = select %111#1[%109#1, %117#3] {handshake.bb = 6 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %121 = cmpi sge, %109#0, %96#3 {handshake.bb = 6 : ui32, handshake.name = "cmpi18"} : <i32>
    %122 = andi %121, %118 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i1>
    %123 = ori %111#0, %122 {handshake.bb = 6 : ui32, handshake.name = "ori3"} : <i1>
    %124:4 = fork [4] %123 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i1>
    %125 = cmpi slt, %115#2, %117#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi12"} : <i32>
    %126 = subi %115#1, %117#1 {handshake.bb = 6 : ui32, handshake.name = "subi2"} : <i32>
    %127 = select %125[%115#0, %126] {handshake.bb = 6 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %128:4 = fork [4] %127 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %cs3_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_1", value = 1 : i32} : <>, <i32>
    %129 = shrsi %117#0, %cs3_1c {handshake.bb = 6 : ui32, handshake.name = "shrsi3"} : <i32>
    %130:5 = fork [5] %129 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %131 = cmpi slt, %130#4, %96#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi13"} : <i32>
    %132 = select %124#3[%119, %128#3] {handshake.bb = 6 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %133 = select %124#2[%120, %130#3] {handshake.bb = 6 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %cs2_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_1", value = true} : <>, <i1>
    %134 = xori %124#1, %cs2_1c {handshake.bb = 6 : ui32, handshake.name = "xori2"} : <i1>
    %135 = andi %134, %131 {handshake.bb = 6 : ui32, handshake.name = "andi4"} : <i1>
    %136 = ori %124#0, %135 {handshake.bb = 6 : ui32, handshake.name = "ori4"} : <i1>
    %137:4 = fork [4] %136 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i1>
    %138 = cmpi slt, %128#2, %130#2 {handshake.bb = 6 : ui32, handshake.name = "cmpi14"} : <i32>
    %139 = subi %128#1, %130#1 {handshake.bb = 6 : ui32, handshake.name = "subi3"} : <i32>
    %140 = select %138[%128#0, %139] {handshake.bb = 6 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %cs3_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_0", value = 1 : i32} : <>, <i32>
    %141 = shrsi %130#0, %cs3_0c {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i32>
    %143 = cmpi slt, %142#1, %96#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi15"} : <i32>
    %144 = select %137#3[%132, %140] {handshake.bb = 6 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %145 = select %137#2[%133, %142#0] {handshake.bb = 6 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %cs2_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_0", value = true} : <>, <i1>
    %146 = xori %137#1, %cs2_0c {handshake.bb = 6 : ui32, handshake.name = "xori3"} : <i1>
    %147 = andi %146, %143 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i1>
    %148 = ori %137#0, %147 {handshake.bb = 6 : ui32, handshake.name = "ori5"} : <i1>
    %149:5 = fork [5] %148 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %149#4, %144 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %149#3, %94 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %149#2, %96#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %149#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %149#0, %145 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink15"} : <i32>
    %150 = mux %153#0 [%89#1, %trueResult_50] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %153#1 [%89#0, %trueResult_52] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = mux %153#2 [%trueResult_42, %trueResult_54] {handshake.bb = 7 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%trueResult_44, %trueResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %153:3 = fork [3] %index_61 {handshake.bb = 7 : ui32, handshake.name = "fork47"} : <i1>
    %154:3 = fork [3] %result_60 {handshake.bb = 7 : ui32, handshake.name = "fork48"} : <>
    %155 = constant %154#2 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 0 : i32} : <>, <i32>
    %156 = source {handshake.bb = 7 : ui32, handshake.name = "source7"} : <>
    %157 = constant %156 {handshake.bb = 7 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %158 = cmpi eq, %150, %155 {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 7 : ui32, handshake.name = "fork49"} : <i1>
    %160 = addi %152, %157 {handshake.bb = 7 : ui32, handshake.name = "addi0"} : <i32>
    %161 = constant %154#0 {handshake.bb = 7 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %trueResult_62, %falseResult_63 = cond_br %159#0, %161 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i1>
    sink %falseResult_63 {handshake.name = "sink16"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %159#3, %154#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %159#2, %160 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink17"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %159#1, %151 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_68 {handshake.name = "sink18"} : <i32>
    %162 = mux %index_71 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_62] {handshake.bb = 8 : ui32, handshake.name = "mux13"} : <i2>, [<i1>, <i1>, <i1>, <i1>] to <i1>
    %163 = extui %162 {handshake.bb = 8 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_70, %index_71 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>, <>] to <>, <i2>
    sink %result_70 {handshake.name = "sink19"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %163, %0#1 : <i32>, <>
  }
}

