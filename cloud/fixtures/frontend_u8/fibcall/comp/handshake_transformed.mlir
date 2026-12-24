module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %8 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %10:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %18 = addi %9#1, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %21 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %22 = addi %9#0, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %23 = andi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %24 = cmpi ult, %22, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %26 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %25#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %27 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %29 = constant %10#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %25#2, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %25#0, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %25#4, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %25#3, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %31 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %32 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i3>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i3>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink6"} : <i1>
    %35:3 = fork [3] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %36 = subi %31, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %38 = br %37 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %44 = br %33#0 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i3>
    %45 = br %36 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %46 = br %35#2 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <>
    %47 = mux %54#1 [%40#0, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %54#2 [%43, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %54#3 [%40#1, %falseResult_27] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = mux %54#0 [%44, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %52 = mux %54#4 [%45, %falseResult_29] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result_16, %index_17 = control_merge [%46, %falseResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %54:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 8 : i32} : <>, <i32>
    %57 = addi %49#1, %47 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = addi %58#1, %49#0 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = addi %60#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %63 = addi %62#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %65 = addi %64#1, %62#0 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %67 = addi %66#1, %64#0 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %69 = addi %68#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %71 = addi %70#1, %68#0 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %72 = addi %50, %56 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %74 = cmpi eq, %73#1, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %75:6 = fork [6] %74 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %75#5, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %76:2 = fork [2] %trueResult_18 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %75#4, %70#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %75#0, %51 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %75#3, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %75#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink7"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %75#1, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink8"} : <i32>
    %77 = mux %82#1 [%28#0, %76#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = mux %82#2 [%28#1, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = mux %82#3 [%30, %76#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %80 = mux %82#0 [%trueResult_8, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i3>
    %result_30, %index_31 = control_merge [%trueResult_10, %trueResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %82:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %83:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %84 = constant %83#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i3} : <>, <i3>
    %85 = cmpi ne, %81#1, %84 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %86:6 = fork [6] %85 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %86#1, %78 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink9"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %86#2, %79 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink10"} : <i32>
    %87 = constant %83#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %86#5, %87 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink11"} : <i1>
    %88 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %86#0, %81#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i3>
    sink %falseResult_39 {handshake.name = "sink12"} : <i3>
    %trueResult_40, %falseResult_41 = cond_br %86#3, %83#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %86#4, %77 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink13"} : <i32>
    %89 = mux %96#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %96#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %91:2 = fork [2] %90 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %92 = mux %96#3 [%88, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %96#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %94:2 = fork [2] %93 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i3>
    %95 = extui %94#1 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %96:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %97 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %98 = constant %97 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %99 = addi %91#1, %89 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %100 = addi %92, %98 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i32>
    %102 = cmpi ne, %101#1, %95 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %103:5 = fork [5] %102 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %103#4, %91#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %103#3, %99 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %103#2, %101#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink15"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %103#0, %94#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_53 {handshake.name = "sink16"} : <i3>
    %trueResult_54, %falseResult_55 = cond_br %103#1, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %104 = mux %index_57 [%7, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_56, %index_57 = control_merge [%trueResult_0, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink17"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %104, %0#1 : <i32>, <>
  }
}

