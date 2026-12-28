module {
  handshake.func @isprime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %7 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %9:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i32} : <>, <i32>
    %12 = cmpi slt, %8#1, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %14 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %13#0, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %13#3, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %15 = constant %9#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = -2 : i2} : <>, <i2>
    %trueResult_8, %falseResult_9 = cond_br %13#1, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i2>
    sink %trueResult_8 {handshake.name = "sink4"} : <i2>
    %16 = extui %falseResult_9 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i2> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %13#2, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink5"} : <i32>
    %17 = merge %falseResult_93 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %19 = merge %falseResult_95 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %20:3 = fork [3] %19 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_91]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink6"} : <i1>
    %21:2 = fork [2] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %22 = muli %20#1, %20#2 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %23 = cmpi sgt, %22, %18#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %25 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %24#0, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink7"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %24#3, %21#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %24#2, %20#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %24#1, %18#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink9"} : <i32>
    %26 = mux %29#0 [%16, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %29#1 [%falseResult_11, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result_22, %index_23 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %29:2 = fork [2] %index_23 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %30 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %31 = constant %30 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %32 = shrsi %28#1, %31 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %33 = br %26 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %35 = br %28#0 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <i32>
    %36 = br %32 {handshake.bb = 3 : ui32, handshake.name = "br3"} : <i32>
    %37 = br %result_22 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <>
    %38 = mux %44#0 [%34#1, %falseResult_49] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39:3 = fork [3] %38 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i32>
    %40 = mux %44#1 [%35, %falseResult_43] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %44#2 [%34#0, %falseResult_45] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %44#3 [%36, %falseResult_51] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43:2 = fork [2] %42 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i32>
    %result_24, %index_25 = control_merge [%37, %falseResult_47]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %44:4 = fork [4] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i1>
    %45 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %47 = cmpi sgt, %39#2, %43#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %48:6 = fork [6] %47 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i1>
    %49 = shli %39#1, %46 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %48#5, %39#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink10"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %48#4, %40 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %48#3, %41 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %48#2, %result_24 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %48#1, %43#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %48#0, %49 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %50 = merge %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %51 = merge %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %52 = merge %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i32>
    %54 = merge %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_33]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink13"} : <i1>
    %56 = source {handshake.bb = 5 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %58 = cmpi sgt, %55#2, %53#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %59:6 = fork [6] %58 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %60 = shli %55#1, %57 {handshake.bb = 5 : ui32, handshake.name = "shli1"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %59#5, %55#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %59#4, %50 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %59#3, %51 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %59#2, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %59#1, %60 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %59#0, %53#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_50 {handshake.name = "sink16"} : <i32>
    %61 = mux %66#0 [%trueResult_26, %trueResult_40] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %62:2 = fork [2] %61 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i32>
    %63 = mux %66#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %66#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %65:2 = fork [2] %64 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i32>
    %result_52, %index_53 = control_merge [%trueResult_32, %trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %66:3 = fork [3] %index_53 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i1>
    %67 = cmpi slt, %62#1, %65#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %68:4 = fork [4] %67 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %68#3, %63 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %69:2 = fork [2] %falseResult_55 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i32>
    %70:2 = fork [2] %trueResult_54 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %68#2, %65#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %68#1, %result_52 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_60, %falseResult_61 = cond_br %68#0, %62#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink17"} : <i32>
    %71 = mux %78#0 [%falseResult_61, %falseResult_85] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %72:3 = fork [3] %71 {handshake.bb = 7 : ui32, handshake.name = "fork26"} : <i32>
    %73 = mux %78#1 [%69#1, %falseResult_77] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %74:3 = fork [3] %73 {handshake.bb = 7 : ui32, handshake.name = "fork27"} : <i32>
    %75 = mux %78#2 [%69#0, %falseResult_79] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = mux %78#3 [%falseResult_57, %falseResult_81] {handshake.bb = 7 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %77:2 = fork [2] %76 {handshake.bb = 7 : ui32, handshake.name = "fork28"} : <i32>
    %result_62, %index_63 = control_merge [%falseResult_59, %falseResult_83]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %78:4 = fork [4] %index_63 {handshake.bb = 7 : ui32, handshake.name = "fork29"} : <i1>
    %79 = source {handshake.bb = 7 : ui32, handshake.name = "source5"} : <>
    %80 = constant %79 {handshake.bb = 7 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %81 = cmpi slt, %74#2, %72#2 {handshake.bb = 7 : ui32, handshake.name = "cmpi6"} : <i32>
    %82 = subi %74#1, %72#1 {handshake.bb = 7 : ui32, handshake.name = "subi0"} : <i32>
    %83 = select %81[%74#0, %82] {handshake.bb = 7 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %84 = shrsi %72#0, %80 {handshake.bb = 7 : ui32, handshake.name = "shrsi1"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 7 : ui32, handshake.name = "fork30"} : <i32>
    %86 = cmpi slt, %85#1, %77#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi7"} : <i32>
    %87:5 = fork [5] %86 {handshake.bb = 7 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %87#4, %83 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %87#3, %75 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_68, %falseResult_69 = cond_br %87#2, %77#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %87#1, %result_62 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %87#0, %85#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink18"} : <i32>
    %88 = merge %falseResult_67 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %89 = merge %falseResult_69 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 8 : ui32, handshake.name = "fork32"} : <i32>
    %91 = merge %falseResult_65 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 8 : ui32, handshake.name = "fork33"} : <i32>
    %93 = merge %falseResult_73 {handshake.bb = 8 : ui32, handshake.name = "merge10"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 8 : ui32, handshake.name = "fork34"} : <i32>
    %result_74, %index_75 = control_merge [%falseResult_71]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_75 {handshake.name = "sink19"} : <i1>
    %95 = source {handshake.bb = 8 : ui32, handshake.name = "source6"} : <>
    %96 = constant %95 {handshake.bb = 8 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %97 = cmpi slt, %92#2, %94#2 {handshake.bb = 8 : ui32, handshake.name = "cmpi8"} : <i32>
    %98 = subi %92#1, %94#1 {handshake.bb = 8 : ui32, handshake.name = "subi1"} : <i32>
    %99 = select %97[%92#0, %98] {handshake.bb = 8 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %100 = shrsi %94#0, %96 {handshake.bb = 8 : ui32, handshake.name = "shrsi2"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %102 = cmpi slt, %101#1, %90#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi9"} : <i32>
    %103:5 = fork [5] %102 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %103#4, %99 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %103#3, %88 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %103#2, %90#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %103#1, %result_74 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_84, %falseResult_85 = cond_br %103#0, %101#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink20"} : <i32>
    %104 = mux %107#0 [%70#1, %trueResult_64, %trueResult_76] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %105 = mux %107#1 [%70#0, %trueResult_66, %trueResult_78] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %106 = mux %107#2 [%trueResult_56, %trueResult_68, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_86, %index_87 = control_merge [%trueResult_58, %trueResult_70, %trueResult_82]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>] to <>, <i2>
    %107:3 = fork [3] %index_87 {handshake.bb = 9 : ui32, handshake.name = "fork37"} : <i2>
    %108:3 = fork [3] %result_86 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <>
    %109 = constant %108#2 {handshake.bb = 9 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %110 = source {handshake.bb = 9 : ui32, handshake.name = "source7"} : <>
    %111 = constant %110 {handshake.bb = 9 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %112 = cmpi eq, %104, %109 {handshake.bb = 9 : ui32, handshake.name = "cmpi10"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i1>
    %114 = addi %106, %111 {handshake.bb = 9 : ui32, handshake.name = "addi0"} : <i32>
    %115 = constant %108#0 {handshake.bb = 9 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %trueResult_88, %falseResult_89 = cond_br %113#0, %115 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i1>
    sink %falseResult_89 {handshake.name = "sink21"} : <i1>
    %trueResult_90, %falseResult_91 = cond_br %113#3, %108#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %113#2, %105 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink22"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %113#1, %114 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_94 {handshake.name = "sink23"} : <i32>
    %116 = mux %index_97 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_88] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i2>, [<i1>, <i1>, <i1>, <i1>] to <i1>
    %117 = extui %116 {handshake.bb = 10 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_96, %index_97 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_90]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>, <>, <>] to <>, <i2>
    sink %result_96 {handshake.name = "sink24"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %117, %0#1 : <i32>, <>
  }
}

