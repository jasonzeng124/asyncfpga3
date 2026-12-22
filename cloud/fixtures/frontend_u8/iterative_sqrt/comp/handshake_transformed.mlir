module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %14#0 [%5#1, %falseResult_171] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %14#1 [%7, %falseResult_175] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = mux %14#2 [%5#0, %falseResult_177] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_173]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %17 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = shrsi %17, %16 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %20 = muli %19#1, %19#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %21 = cmpi eq, %20, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#4, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %22#1, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %22#0, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %25 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %26 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %27 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %33 = muli %28#2, %28#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %34 = cmpi slt, %33, %24#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %36 = addi %28#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = addi %28#0, %30 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %38 = select %35#1[%36, %26] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %40 = select %35#0[%25, %37] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %42 = cmpi sgt, %39#1, %41#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %43#3, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %43#2, %result_14 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %43#1, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %43#0, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink6"} : <i32>
    %44 = merge %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %46 = merge %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %48 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %result_24, %index_25 = control_merge [%falseResult_19]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_25 {handshake.name = "sink7"} : <i1>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %52 = addi %47#1, %49#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %53 = shrsi %52, %51 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %55 = muli %54#1, %54#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %56 = cmpi eq, %55, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %57:5 = fork [5] %56 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %57#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %57#3, %result_24 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %57#2, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink8"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %57#1, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink9"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %57#0, %49#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %58 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %60 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %61 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %62 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink11"} : <i1>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %66 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %68 = muli %63#2, %63#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %69 = cmpi slt, %68, %59#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %71 = addi %63#1, %67 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %72 = addi %63#0, %65 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %73 = select %70#1[%71, %60] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %74:2 = fork [2] %73 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %75 = select %70#0[%61, %72] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %76:2 = fork [2] %75 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %77 = cmpi sgt, %74#1, %76#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %78:4 = fork [4] %77 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %78#3, %76#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %78#2, %result_36 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %78#1, %59#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink12"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %78#0, %74#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink13"} : <i32>
    %79 = merge %falseResult_43 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %81 = merge %falseResult_45 {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %83 = merge %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %result_46, %index_47 = control_merge [%falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_47 {handshake.name = "sink14"} : <i1>
    %85 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %86 = constant %85 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %87 = addi %82#1, %84#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %88 = shrsi %87, %86 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %90 = muli %89#1, %89#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %91 = cmpi eq, %90, %80#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %92:5 = fork [5] %91 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %92#4, %89#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %92#3, %result_46 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_52, %falseResult_53 = cond_br %92#2, %80#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_52 {handshake.name = "sink15"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %92#1, %82#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink16"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %92#0, %84#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink17"} : <i32>
    %93 = merge %falseResult_53 {handshake.bb = 6 : ui32, handshake.name = "merge14"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %95 = merge %falseResult_55 {handshake.bb = 6 : ui32, handshake.name = "merge15"} : <i32>
    %96 = merge %falseResult_57 {handshake.bb = 6 : ui32, handshake.name = "merge16"} : <i32>
    %97 = merge %falseResult_49 {handshake.bb = 6 : ui32, handshake.name = "merge17"} : <i32>
    %98:4 = fork [4] %97 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %result_58, %index_59 = control_merge [%falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink18"} : <i1>
    %99 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %100 = constant %99 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %101 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %102 = constant %101 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %103 = muli %98#2, %98#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %104 = cmpi slt, %103, %94#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %106 = addi %98#1, %102 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %107 = addi %98#0, %100 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %108 = select %105#1[%106, %95] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %109:2 = fork [2] %108 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %110 = select %105#0[%96, %107] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %111:2 = fork [2] %110 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %112 = cmpi sgt, %109#1, %111#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %113#3, %111#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %113#2, %result_58 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_64, %falseResult_65 = cond_br %113#1, %94#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink19"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %113#0, %109#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink20"} : <i32>
    %114 = merge %falseResult_65 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %116 = merge %falseResult_67 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %118 = merge %falseResult_61 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %result_68, %index_69 = control_merge [%falseResult_63]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_69 {handshake.name = "sink21"} : <i1>
    %120 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %122 = addi %117#1, %119#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %123 = shrsi %122, %121 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %125 = muli %124#1, %124#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %126 = cmpi eq, %125, %115#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %127:5 = fork [5] %126 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %127#4, %124#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %127#3, %result_68 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_74, %falseResult_75 = cond_br %127#2, %115#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink22"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %127#1, %117#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_76 {handshake.name = "sink23"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %127#0, %119#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_78 {handshake.name = "sink24"} : <i32>
    %128 = merge %falseResult_75 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %130 = merge %falseResult_77 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i32>
    %131 = merge %falseResult_79 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i32>
    %132 = merge %falseResult_71 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i32>
    %133:4 = fork [4] %132 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %result_80, %index_81 = control_merge [%falseResult_73]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_81 {handshake.name = "sink25"} : <i1>
    %134 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %135 = constant %134 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %136 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %137 = constant %136 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %138 = muli %133#2, %133#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %139 = cmpi slt, %138, %129#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %141 = addi %133#1, %137 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %142 = addi %133#0, %135 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %143 = select %140#1[%141, %130] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %144:2 = fork [2] %143 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %145 = select %140#0[%131, %142] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %146:2 = fork [2] %145 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %147 = cmpi sgt, %144#1, %146#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %148:4 = fork [4] %147 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %148#3, %146#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %148#2, %result_80 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_86, %falseResult_87 = cond_br %148#1, %129#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_86 {handshake.name = "sink26"} : <i32>
    %trueResult_88, %falseResult_89 = cond_br %148#0, %144#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_88 {handshake.name = "sink27"} : <i32>
    %149 = merge %falseResult_87 {handshake.bb = 9 : ui32, handshake.name = "merge25"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %151 = merge %falseResult_89 {handshake.bb = 9 : ui32, handshake.name = "merge26"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %153 = merge %falseResult_83 {handshake.bb = 9 : ui32, handshake.name = "merge27"} : <i32>
    %154:2 = fork [2] %153 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %result_90, %index_91 = control_merge [%falseResult_85]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_91 {handshake.name = "sink28"} : <i1>
    %155 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %156 = constant %155 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %157 = addi %152#1, %154#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %158 = shrsi %157, %156 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %159:3 = fork [3] %158 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %160 = muli %159#1, %159#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %161 = cmpi eq, %160, %150#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %162:5 = fork [5] %161 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_92, %falseResult_93 = cond_br %162#4, %159#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %162#3, %result_90 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_96, %falseResult_97 = cond_br %162#2, %150#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_96 {handshake.name = "sink29"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %162#1, %152#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink30"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %162#0, %154#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink31"} : <i32>
    %163 = merge %falseResult_97 {handshake.bb = 10 : ui32, handshake.name = "merge28"} : <i32>
    %164:2 = fork [2] %163 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %165 = merge %falseResult_99 {handshake.bb = 10 : ui32, handshake.name = "merge29"} : <i32>
    %166 = merge %falseResult_101 {handshake.bb = 10 : ui32, handshake.name = "merge30"} : <i32>
    %167 = merge %falseResult_93 {handshake.bb = 10 : ui32, handshake.name = "merge31"} : <i32>
    %168:4 = fork [4] %167 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %result_102, %index_103 = control_merge [%falseResult_95]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    sink %index_103 {handshake.name = "sink32"} : <i1>
    %169 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %170 = constant %169 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %171 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %172 = constant %171 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %173 = muli %168#2, %168#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %174 = cmpi slt, %173, %164#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %176 = addi %168#1, %172 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %177 = addi %168#0, %170 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %178 = select %175#1[%176, %165] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %179:2 = fork [2] %178 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %180 = select %175#0[%166, %177] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %181:2 = fork [2] %180 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %182 = cmpi sgt, %179#1, %181#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %183:4 = fork [4] %182 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %183#3, %181#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %183#2, %result_102 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %183#1, %164#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink33"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %183#0, %179#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink34"} : <i32>
    %184 = merge %falseResult_109 {handshake.bb = 11 : ui32, handshake.name = "merge32"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %186 = merge %falseResult_111 {handshake.bb = 11 : ui32, handshake.name = "merge33"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %188 = merge %falseResult_105 {handshake.bb = 11 : ui32, handshake.name = "merge34"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %result_112, %index_113 = control_merge [%falseResult_107]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>] to <>, <i1>
    sink %index_113 {handshake.name = "sink35"} : <i1>
    %190 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %191 = constant %190 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %192 = addi %187#1, %189#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %193 = shrsi %192, %191 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %194:3 = fork [3] %193 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %195 = muli %194#1, %194#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %196 = cmpi eq, %195, %185#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %197:5 = fork [5] %196 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_114, %falseResult_115 = cond_br %197#4, %194#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %197#3, %result_112 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_118, %falseResult_119 = cond_br %197#2, %185#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink36"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %197#1, %187#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink37"} : <i32>
    %trueResult_122, %falseResult_123 = cond_br %197#0, %189#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_122 {handshake.name = "sink38"} : <i32>
    %198 = merge %falseResult_119 {handshake.bb = 12 : ui32, handshake.name = "merge35"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %200 = merge %falseResult_121 {handshake.bb = 12 : ui32, handshake.name = "merge36"} : <i32>
    %201 = merge %falseResult_123 {handshake.bb = 12 : ui32, handshake.name = "merge37"} : <i32>
    %202 = merge %falseResult_115 {handshake.bb = 12 : ui32, handshake.name = "merge38"} : <i32>
    %203:4 = fork [4] %202 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %result_124, %index_125 = control_merge [%falseResult_117]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>] to <>, <i1>
    sink %index_125 {handshake.name = "sink39"} : <i1>
    %204 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %205 = constant %204 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %206 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %207 = constant %206 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %208 = muli %203#2, %203#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %209 = cmpi slt, %208, %199#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %210:2 = fork [2] %209 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %211 = addi %203#1, %207 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %212 = addi %203#0, %205 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %213 = select %210#1[%211, %200] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %214:2 = fork [2] %213 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %215 = select %210#0[%201, %212] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %216:2 = fork [2] %215 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %217 = cmpi sgt, %214#1, %216#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %218:4 = fork [4] %217 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_126, %falseResult_127 = cond_br %218#3, %216#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_128, %falseResult_129 = cond_br %218#2, %result_124 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_130, %falseResult_131 = cond_br %218#1, %199#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_130 {handshake.name = "sink40"} : <i32>
    %trueResult_132, %falseResult_133 = cond_br %218#0, %214#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_132 {handshake.name = "sink41"} : <i32>
    %219 = merge %falseResult_131 {handshake.bb = 13 : ui32, handshake.name = "merge39"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %221 = merge %falseResult_133 {handshake.bb = 13 : ui32, handshake.name = "merge40"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %223 = merge %falseResult_127 {handshake.bb = 13 : ui32, handshake.name = "merge41"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %result_134, %index_135 = control_merge [%falseResult_129]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>] to <>, <i1>
    sink %index_135 {handshake.name = "sink42"} : <i1>
    %225 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %226 = constant %225 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %227 = addi %222#1, %224#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %228 = shrsi %227, %226 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %229:3 = fork [3] %228 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %230 = muli %229#1, %229#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %231 = cmpi eq, %230, %220#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %232:5 = fork [5] %231 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_136, %falseResult_137 = cond_br %232#4, %229#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %trueResult_138, %falseResult_139 = cond_br %232#3, %result_134 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_140, %falseResult_141 = cond_br %232#2, %220#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_140 {handshake.name = "sink43"} : <i32>
    %trueResult_142, %falseResult_143 = cond_br %232#1, %222#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_142 {handshake.name = "sink44"} : <i32>
    %trueResult_144, %falseResult_145 = cond_br %232#0, %224#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink45"} : <i32>
    %233 = merge %falseResult_141 {handshake.bb = 14 : ui32, handshake.name = "merge42"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %235 = merge %falseResult_143 {handshake.bb = 14 : ui32, handshake.name = "merge43"} : <i32>
    %236 = merge %falseResult_145 {handshake.bb = 14 : ui32, handshake.name = "merge44"} : <i32>
    %237 = merge %falseResult_137 {handshake.bb = 14 : ui32, handshake.name = "merge45"} : <i32>
    %238:4 = fork [4] %237 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %result_146, %index_147 = control_merge [%falseResult_139]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>] to <>, <i1>
    sink %index_147 {handshake.name = "sink46"} : <i1>
    %239 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %240 = constant %239 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %241 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %242 = constant %241 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %243 = muli %238#2, %238#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %244 = cmpi slt, %243, %234#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %245:2 = fork [2] %244 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %246 = addi %238#1, %242 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %247 = addi %238#0, %240 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %248 = select %245#1[%246, %235] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %249:2 = fork [2] %248 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %250 = select %245#0[%236, %247] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %251:2 = fork [2] %250 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %252 = cmpi sgt, %249#1, %251#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %253:4 = fork [4] %252 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_148, %falseResult_149 = cond_br %253#3, %251#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_150, %falseResult_151 = cond_br %253#2, %result_146 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_152, %falseResult_153 = cond_br %253#1, %234#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_152 {handshake.name = "sink47"} : <i32>
    %trueResult_154, %falseResult_155 = cond_br %253#0, %249#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_154 {handshake.name = "sink48"} : <i32>
    %254 = merge %falseResult_153 {handshake.bb = 15 : ui32, handshake.name = "merge46"} : <i32>
    %255:2 = fork [2] %254 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %256 = merge %falseResult_155 {handshake.bb = 15 : ui32, handshake.name = "merge47"} : <i32>
    %257:2 = fork [2] %256 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %258 = merge %falseResult_149 {handshake.bb = 15 : ui32, handshake.name = "merge48"} : <i32>
    %259:2 = fork [2] %258 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %result_156, %index_157 = control_merge [%falseResult_151]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>] to <>, <i1>
    sink %index_157 {handshake.name = "sink49"} : <i1>
    %260 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %261 = constant %260 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %262 = addi %257#1, %259#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %263 = shrsi %262, %261 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %264:3 = fork [3] %263 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %265 = muli %264#1, %264#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %266 = cmpi eq, %265, %255#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %267:5 = fork [5] %266 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_158, %falseResult_159 = cond_br %267#4, %264#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_160, %falseResult_161 = cond_br %267#3, %result_156 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_162, %falseResult_163 = cond_br %267#2, %255#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_162 {handshake.name = "sink50"} : <i32>
    %trueResult_164, %falseResult_165 = cond_br %267#1, %257#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_164 {handshake.name = "sink51"} : <i32>
    %trueResult_166, %falseResult_167 = cond_br %267#0, %259#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_166 {handshake.name = "sink52"} : <i32>
    %268 = merge %falseResult_163 {handshake.bb = 16 : ui32, handshake.name = "merge49"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %270 = merge %falseResult_165 {handshake.bb = 16 : ui32, handshake.name = "merge50"} : <i32>
    %271 = merge %falseResult_167 {handshake.bb = 16 : ui32, handshake.name = "merge51"} : <i32>
    %272 = merge %falseResult_159 {handshake.bb = 16 : ui32, handshake.name = "merge52"} : <i32>
    %273:4 = fork [4] %272 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %result_168, %index_169 = control_merge [%falseResult_161]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>] to <>, <i1>
    sink %index_169 {handshake.name = "sink53"} : <i1>
    %274 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %275 = constant %274 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %276 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %277 = constant %276 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %278 = muli %273#2, %273#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %279 = cmpi slt, %278, %269#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %280:2 = fork [2] %279 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %281 = addi %273#1, %277 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %282 = addi %273#0, %275 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %283 = select %280#1[%281, %270] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %284:2 = fork [2] %283 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %285 = select %280#0[%271, %282] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %286:2 = fork [2] %285 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %287 = cmpi sgt, %284#1, %286#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %288:4 = fork [4] %287 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_170, %falseResult_171 = cond_br %288#3, %286#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_172, %falseResult_173 = cond_br %288#2, %result_168 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_174, %falseResult_175 = cond_br %288#1, %284#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_174 {handshake.name = "sink54"} : <i32>
    %trueResult_176, %falseResult_177 = cond_br %288#0, %269#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_176 {handshake.name = "sink55"} : <i32>
    %289 = mux %index_179 [%trueResult, %trueResult_4, %trueResult_16, %trueResult_26, %trueResult_38, %trueResult_48, %trueResult_60, %trueResult_70, %trueResult_82, %trueResult_92, %trueResult_104, %trueResult_114, %trueResult_126, %trueResult_136, %trueResult_148, %trueResult_158, %trueResult_170] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_178, %index_179 = control_merge [%trueResult_0, %trueResult_6, %trueResult_18, %trueResult_28, %trueResult_40, %trueResult_50, %trueResult_62, %trueResult_72, %trueResult_84, %trueResult_94, %trueResult_106, %trueResult_116, %trueResult_128, %trueResult_138, %trueResult_150, %trueResult_160, %trueResult_172]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_178 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %289, %0#1 : <i32>, <>
  }
}

