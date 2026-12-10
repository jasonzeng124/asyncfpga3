module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %6 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %11 = cmpi eq, %8#1, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %12#2, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %12#0, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %13 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %15 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink3"} : <i1>
    %17:3 = fork [3] %result_10 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %19 = ori %14#1, %16#1 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i32>
    %20 = trunci %19 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %21 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %22 = andi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %23 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %24 = cmpi eq, %22, %23 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %25#0, %14#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %25#1, %16#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %26 = constant %17#1 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %25#3, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    %27 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %25#2, %17#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %29 = mux %33#0 [%trueResult_12, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %33#1 [%trueResult_14, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %33#2 [%28, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %33:3 = fork [3] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %36 = constant %35#1 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %37:3 = fork [3] %36 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %39 = shrsi %29, %37#2 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %41 = shrsi %30, %37#1 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %43 = addi %32#1, %37#0 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %44 = ori %40#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %45 = trunci %44 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %46 = constant %35#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %47 = andi %45, %46 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %48 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %49 = cmpi eq, %47, %48 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %50:5 = fork [5] %49 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %50#0, %32#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink4"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %50#1, %40#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %50#2, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %50#3, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %50#4, %43 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink5"} : <i32>
    %51 = merge %trueResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %52 = merge %trueResult_24 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %53 = merge %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_28]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_33 {handshake.name = "sink6"} : <i1>
    %54 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %55 = constant %54 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %56 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %57:2 = fork [2] %56 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <>
    %58 = constant %57#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i32>
    %60 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %61 = shrsi %52, %59#1 {handshake.bb = 4 : ui32, handshake.name = "shrsi2"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i32>
    %63 = shrsi %53, %59#0 {handshake.bb = 4 : ui32, handshake.name = "shrsi3"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %65 = addi %51, %55 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %66 = ori %62#1, %64#1 {handshake.bb = 4 : ui32, handshake.name = "ori2"} : <i32>
    %67 = trunci %66 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %68 = constant %57#0 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = true} : <>, <i1>
    %69 = andi %67, %68 {handshake.bb = 4 : ui32, handshake.name = "andi2"} : <i1>
    %70 = constant %60 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = false} : <>, <i1>
    %71 = cmpi eq, %69, %70 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i1>
    %72:4 = fork [4] %71 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %72#0, %62#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %72#1, %64#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %72#2, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %72#3, %result_32 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %73 = mux %76#0 [%27, %falseResult_31, %falseResult_39] {handshake.bb = 5 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %74 = mux %76#1 [%falseResult_15, %falseResult_27, %falseResult_37] {handshake.bb = 5 : ui32, handshake.name = "mux4"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %75 = mux %76#2 [%falseResult_13, %falseResult_25, %falseResult_35] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_42, %index_43 = control_merge [%falseResult_19, %falseResult_29, %falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>] to <>, <i2>
    %76:3 = fork [3] %index_43 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i2>
    %77 = br %75 {handshake.bb = 5 : ui32, handshake.name = "br4"} : <i32>
    %78 = br %73 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %79 = br %74 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %80 = br %result_42 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %81 = mux %87#0 [%77, %falseResult_67] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %82:4 = fork [4] %81 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %83 = trunci %82#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %84 = constant %89#0 {handshake.bb = 6 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %85 = mux %87#1 [%78, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %86 = mux %87#2 [%79, %falseResult_63] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%80, %falseResult_65]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %87:3 = fork [3] %index_45 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %88 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %89:2 = fork [2] %88 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <>
    %90 = constant %89#1 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %91:2 = fork [2] %90 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %92 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %93 = cmpi slt, %82#3, %91#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %94 = andi %83, %84 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i1>
    %95 = constant %92 {handshake.bb = 6 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %96 = cmpi ne, %94, %95 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i1>
    %97 = ori %96, %93 {handshake.bb = 6 : ui32, handshake.name = "ori3"} : <i1>
    %98:5 = fork [5] %97 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i1>
    %99 = shrsi %82#2, %91#0 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %98#4, %82#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink7"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %98#3, %85 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %98#2, %86 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %98#1, %result_44 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %98#0, %99 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink8"} : <i32>
    %100 = merge %falseResult_49 {handshake.bb = 7 : ui32, handshake.name = "merge7"} : <i32>
    %101 = merge %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "merge8"} : <i32>
    %102 = merge %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "merge9"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 7 : ui32, handshake.name = "fork27"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 7 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %105 = constant %107#0 {handshake.bb = 7 : ui32, handshake.name = "constant34", value = true} : <>, <i1>
    %result_56, %index_57 = control_merge [%falseResult_53]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_57 {handshake.name = "sink9"} : <i1>
    %106 = source {handshake.bb = 7 : ui32, handshake.name = "source10"} : <>
    %107:2 = fork [2] %106 {handshake.bb = 7 : ui32, handshake.name = "fork28"} : <>
    %108 = constant %107#1 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %109:2 = fork [2] %108 {handshake.bb = 7 : ui32, handshake.name = "fork29"} : <i32>
    %110 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %111 = cmpi slt, %103#3, %109#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi7"} : <i32>
    %112 = andi %104, %105 {handshake.bb = 7 : ui32, handshake.name = "andi4"} : <i1>
    %113 = constant %110 {handshake.bb = 7 : ui32, handshake.name = "constant35", value = false} : <>, <i1>
    %114 = cmpi ne, %112, %113 {handshake.bb = 7 : ui32, handshake.name = "cmpi8"} : <i1>
    %115 = ori %114, %111 {handshake.bb = 7 : ui32, handshake.name = "ori4"} : <i1>
    %116:5 = fork [5] %115 {handshake.bb = 7 : ui32, handshake.name = "fork30"} : <i1>
    %117 = shrsi %103#2, %109#0 {handshake.bb = 7 : ui32, handshake.name = "shrsi5"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %116#4, %103#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %falseResult_59 {handshake.name = "sink10"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %116#3, %100 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %116#2, %101 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %116#1, %result_56 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %116#0, %117 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink11"} : <i32>
    %118 = mux %121#0 [%trueResult_46, %trueResult_58] {handshake.bb = 8 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = mux %121#1 [%trueResult_48, %trueResult_60] {handshake.bb = 8 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %120 = mux %121#2 [%trueResult_50, %trueResult_62] {handshake.bb = 8 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%trueResult_52, %trueResult_64]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    %121:3 = fork [3] %index_69 {handshake.bb = 8 : ui32, handshake.name = "fork31"} : <i1>
    %122 = br %120 {handshake.bb = 8 : ui32, handshake.name = "br8"} : <i32>
    %123 = br %119 {handshake.bb = 8 : ui32, handshake.name = "br9"} : <i32>
    %124 = br %118 {handshake.bb = 8 : ui32, handshake.name = "br10"} : <i32>
    %125 = br %result_68 {handshake.bb = 8 : ui32, handshake.name = "br11"} : <>
    %126 = mux %132#0 [%122, %falseResult_93] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %127:4 = fork [4] %126 {handshake.bb = 9 : ui32, handshake.name = "fork32"} : <i32>
    %128 = trunci %127#0 {handshake.bb = 9 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %129 = constant %134#0 {handshake.bb = 9 : ui32, handshake.name = "constant36", value = true} : <>, <i1>
    %130 = mux %132#1 [%123, %falseResult_87] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %132#2 [%124, %falseResult_89] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%125, %falseResult_91]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %132:3 = fork [3] %index_71 {handshake.bb = 9 : ui32, handshake.name = "fork33"} : <i1>
    %133 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %134:2 = fork [2] %133 {handshake.bb = 9 : ui32, handshake.name = "fork34"} : <>
    %135 = constant %134#1 {handshake.bb = 9 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %136:2 = fork [2] %135 {handshake.bb = 9 : ui32, handshake.name = "fork35"} : <i32>
    %137 = source {handshake.bb = 9 : ui32, handshake.name = "source13"} : <>
    %138 = cmpi slt, %127#3, %136#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi9"} : <i32>
    %139 = andi %128, %129 {handshake.bb = 9 : ui32, handshake.name = "andi5"} : <i1>
    %140 = constant %137 {handshake.bb = 9 : ui32, handshake.name = "constant37", value = false} : <>, <i1>
    %141 = cmpi ne, %139, %140 {handshake.bb = 9 : ui32, handshake.name = "cmpi10"} : <i1>
    %142 = ori %141, %138 {handshake.bb = 9 : ui32, handshake.name = "ori5"} : <i1>
    %143:5 = fork [5] %142 {handshake.bb = 9 : ui32, handshake.name = "fork36"} : <i1>
    %144 = shrsi %127#2, %136#0 {handshake.bb = 9 : ui32, handshake.name = "shrsi6"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %143#4, %127#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink12"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %143#3, %130 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %143#2, %131 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %143#1, %result_70 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %143#0, %144 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink13"} : <i32>
    %145 = merge %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "merge10"} : <i32>
    %146 = merge %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "merge11"} : <i32>
    %147 = merge %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "merge12"} : <i32>
    %148:4 = fork [4] %147 {handshake.bb = 10 : ui32, handshake.name = "fork37"} : <i32>
    %149 = trunci %148#0 {handshake.bb = 10 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %150 = constant %152#0 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = true} : <>, <i1>
    %result_82, %index_83 = control_merge [%falseResult_79]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    sink %index_83 {handshake.name = "sink14"} : <i1>
    %151 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %152:2 = fork [2] %151 {handshake.bb = 10 : ui32, handshake.name = "fork38"} : <>
    %153 = constant %152#1 {handshake.bb = 10 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %154:2 = fork [2] %153 {handshake.bb = 10 : ui32, handshake.name = "fork39"} : <i32>
    %155 = source {handshake.bb = 10 : ui32, handshake.name = "source15"} : <>
    %156 = cmpi slt, %148#3, %154#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi11"} : <i32>
    %157 = andi %149, %150 {handshake.bb = 10 : ui32, handshake.name = "andi6"} : <i1>
    %158 = constant %155 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %159 = cmpi ne, %157, %158 {handshake.bb = 10 : ui32, handshake.name = "cmpi12"} : <i1>
    %160 = ori %159, %156 {handshake.bb = 10 : ui32, handshake.name = "ori6"} : <i1>
    %161:5 = fork [5] %160 {handshake.bb = 10 : ui32, handshake.name = "fork40"} : <i1>
    %162 = shrsi %148#2, %154#0 {handshake.bb = 10 : ui32, handshake.name = "shrsi7"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %161#4, %148#1 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink15"} : <i32>
    %trueResult_86, %falseResult_87 = cond_br %161#3, %145 {handshake.bb = 10 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %161#2, %146 {handshake.bb = 10 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %161#1, %result_82 {handshake.bb = 10 : ui32, handshake.name = "cond_br50"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %161#0, %162 {handshake.bb = 10 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink16"} : <i32>
    %163 = mux %167#0 [%trueResult_72, %trueResult_84] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = mux %167#1 [%trueResult_74, %trueResult_86] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = mux %167#2 [%trueResult_76, %trueResult_88] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %166:2 = fork [2] %165 {handshake.bb = 11 : ui32, handshake.name = "fork41"} : <i32>
    %result_94, %index_95 = control_merge [%trueResult_78, %trueResult_90]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %167:3 = fork [3] %index_95 {handshake.bb = 11 : ui32, handshake.name = "fork42"} : <i1>
    %168 = source {handshake.bb = 11 : ui32, handshake.name = "source16"} : <>
    %169 = constant %168 {handshake.bb = 11 : ui32, handshake.name = "constant20", value = 0 : i32} : <>, <i32>
    %170 = cmpi eq, %166#1, %169 {handshake.bb = 11 : ui32, handshake.name = "cmpi13"} : <i32>
    %171:4 = fork [4] %170 {handshake.bb = 11 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %171#3, %163 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %171#2, %164 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_100, %falseResult_101 = cond_br %171#1, %result_94 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <>
    %trueResult_102, %falseResult_103 = cond_br %171#0, %166#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink17"} : <i32>
    %172 = mux %179#0 [%trueResult_118, %trueResult_132] {handshake.bb = 12 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %173:2 = fork [2] %172 {handshake.bb = 12 : ui32, handshake.name = "fork44"} : <i32>
    %174 = mux %179#1 [%trueResult_120, %trueResult_134] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = mux %179#2 [%trueResult_122, %trueResult_136] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %176:2 = fork [2] %175 {handshake.bb = 12 : ui32, handshake.name = "fork45"} : <i32>
    %177 = mux %179#3 [%trueResult_124, %trueResult_138] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %178:2 = fork [2] %177 {handshake.bb = 12 : ui32, handshake.name = "fork46"} : <i32>
    %result_104, %index_105 = control_merge [%trueResult_126, %trueResult_140]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %179:4 = fork [4] %index_105 {handshake.bb = 12 : ui32, handshake.name = "fork47"} : <i1>
    %180 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %181 = constant %180 {handshake.bb = 12 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %182 = cmpi slt, %176#1, %178#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi14"} : <i32>
    %183 = select %182[%176#0, %178#0] {handshake.bb = 12 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %184 = cmpi eq, %173#1, %181 {handshake.bb = 12 : ui32, handshake.name = "cmpi15"} : <i32>
    %185:4 = fork [4] %184 {handshake.bb = 12 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_106, %falseResult_107 = cond_br %185#3, %183 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %185#2, %174 {handshake.bb = 12 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %trueResult_110, %falseResult_111 = cond_br %185#1, %result_104 {handshake.bb = 12 : ui32, handshake.name = "cond_br58"} : <i1>, <>
    %trueResult_112, %falseResult_113 = cond_br %185#0, %173#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_112 {handshake.name = "sink18"} : <i32>
    %186 = mux %191#0 [%falseResult_103, %falseResult_113] {handshake.bb = 13 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %187:2 = fork [2] %186 {handshake.bb = 13 : ui32, handshake.name = "fork49"} : <i32>
    %188 = mux %191#1 [%falseResult_97, %falseResult_107] {handshake.bb = 13 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %189:2 = fork [2] %188 {handshake.bb = 13 : ui32, handshake.name = "fork50"} : <i32>
    %190 = mux %191#2 [%falseResult_99, %falseResult_109] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %result_114, %index_115 = control_merge [%falseResult_101, %falseResult_111]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    %191:3 = fork [3] %index_115 {handshake.bb = 13 : ui32, handshake.name = "fork51"} : <i1>
    %192 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %193 = constant %192 {handshake.bb = 13 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %194 = source {handshake.bb = 13 : ui32, handshake.name = "source19"} : <>
    %195 = constant %194 {handshake.bb = 13 : ui32, handshake.name = "constant23", value = 0 : i32} : <>, <i32>
    %196 = subi %187#1, %189#1 {handshake.bb = 13 : ui32, handshake.name = "subi0"} : <i32>
    %197:3 = fork [3] %196 {handshake.bb = 13 : ui32, handshake.name = "fork52"} : <i32>
    %198 = cmpi sgt, %197#2, %193 {handshake.bb = 13 : ui32, handshake.name = "cmpi16"} : <i32>
    %199 = subi %195, %197#1 {handshake.bb = 13 : ui32, handshake.name = "subi1"} : <i32>
    %200 = select %198[%197#0, %199] {handshake.bb = 13 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %201 = br %200 {handshake.bb = 13 : ui32, handshake.name = "br12"} : <i32>
    %202 = br %190 {handshake.bb = 13 : ui32, handshake.name = "br13"} : <i32>
    %203 = br %187#0 {handshake.bb = 13 : ui32, handshake.name = "br14"} : <i32>
    %204 = br %189#0 {handshake.bb = 13 : ui32, handshake.name = "br15"} : <i32>
    %205 = br %result_114 {handshake.bb = 13 : ui32, handshake.name = "br16"} : <>
    %206 = mux %213#0 [%201, %falseResult_143] {handshake.bb = 14 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %207:4 = fork [4] %206 {handshake.bb = 14 : ui32, handshake.name = "fork53"} : <i32>
    %208 = trunci %207#0 {handshake.bb = 14 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %209 = constant %215#0 {handshake.bb = 14 : ui32, handshake.name = "constant40", value = true} : <>, <i1>
    %210 = mux %213#1 [%202, %falseResult_135] {handshake.bb = 14 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %211 = mux %213#2 [%203, %falseResult_137] {handshake.bb = 14 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %212 = mux %213#3 [%204, %falseResult_139] {handshake.bb = 14 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %result_116, %index_117 = control_merge [%205, %falseResult_141]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>, <>] to <>, <i1>
    %213:4 = fork [4] %index_117 {handshake.bb = 14 : ui32, handshake.name = "fork54"} : <i1>
    %214 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %215:2 = fork [2] %214 {handshake.bb = 14 : ui32, handshake.name = "fork55"} : <>
    %216 = constant %215#1 {handshake.bb = 14 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %217:2 = fork [2] %216 {handshake.bb = 14 : ui32, handshake.name = "fork56"} : <i32>
    %218 = source {handshake.bb = 14 : ui32, handshake.name = "source21"} : <>
    %219 = cmpi slt, %207#3, %217#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi17"} : <i32>
    %220 = andi %208, %209 {handshake.bb = 14 : ui32, handshake.name = "andi7"} : <i1>
    %221 = constant %218 {handshake.bb = 14 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %222 = cmpi ne, %220, %221 {handshake.bb = 14 : ui32, handshake.name = "cmpi18"} : <i1>
    %223 = ori %222, %219 {handshake.bb = 14 : ui32, handshake.name = "ori7"} : <i1>
    %224:6 = fork [6] %223 {handshake.bb = 14 : ui32, handshake.name = "fork57"} : <i1>
    %225 = shrsi %207#2, %217#0 {handshake.bb = 14 : ui32, handshake.name = "shrsi8"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %224#5, %207#1 {handshake.bb = 14 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %falseResult_119 {handshake.name = "sink19"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %224#4, %210 {handshake.bb = 14 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_122, %falseResult_123 = cond_br %224#3, %211 {handshake.bb = 14 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %224#2, %212 {handshake.bb = 14 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    %trueResult_126, %falseResult_127 = cond_br %224#1, %result_116 {handshake.bb = 14 : ui32, handshake.name = "cond_br64"} : <i1>, <>
    %trueResult_128, %falseResult_129 = cond_br %224#0, %225 {handshake.bb = 14 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink20"} : <i32>
    %226 = merge %falseResult_121 {handshake.bb = 15 : ui32, handshake.name = "merge13"} : <i32>
    %227 = merge %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "merge14"} : <i32>
    %228 = merge %falseResult_125 {handshake.bb = 15 : ui32, handshake.name = "merge15"} : <i32>
    %229 = merge %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "merge16"} : <i32>
    %230:4 = fork [4] %229 {handshake.bb = 15 : ui32, handshake.name = "fork58"} : <i32>
    %231 = trunci %230#0 {handshake.bb = 15 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %232 = constant %234#0 {handshake.bb = 15 : ui32, handshake.name = "constant42", value = true} : <>, <i1>
    %result_130, %index_131 = control_merge [%falseResult_127]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>] to <>, <i1>
    sink %index_131 {handshake.name = "sink21"} : <i1>
    %233 = source {handshake.bb = 15 : ui32, handshake.name = "source22"} : <>
    %234:2 = fork [2] %233 {handshake.bb = 15 : ui32, handshake.name = "fork59"} : <>
    %235 = constant %234#1 {handshake.bb = 15 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %236:2 = fork [2] %235 {handshake.bb = 15 : ui32, handshake.name = "fork60"} : <i32>
    %237 = source {handshake.bb = 15 : ui32, handshake.name = "source23"} : <>
    %238 = cmpi slt, %230#3, %236#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi19"} : <i32>
    %239 = andi %231, %232 {handshake.bb = 15 : ui32, handshake.name = "andi8"} : <i1>
    %240 = constant %237 {handshake.bb = 15 : ui32, handshake.name = "constant43", value = false} : <>, <i1>
    %241 = cmpi ne, %239, %240 {handshake.bb = 15 : ui32, handshake.name = "cmpi20"} : <i1>
    %242 = ori %241, %238 {handshake.bb = 15 : ui32, handshake.name = "ori8"} : <i1>
    %243:6 = fork [6] %242 {handshake.bb = 15 : ui32, handshake.name = "fork61"} : <i1>
    %244 = shrsi %230#2, %236#0 {handshake.bb = 15 : ui32, handshake.name = "shrsi9"} : <i32>
    %trueResult_132, %falseResult_133 = cond_br %243#5, %230#1 {handshake.bb = 15 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    sink %falseResult_133 {handshake.name = "sink22"} : <i32>
    %trueResult_134, %falseResult_135 = cond_br %243#4, %226 {handshake.bb = 15 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    %trueResult_136, %falseResult_137 = cond_br %243#3, %227 {handshake.bb = 15 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    %trueResult_138, %falseResult_139 = cond_br %243#2, %228 {handshake.bb = 15 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    %trueResult_140, %falseResult_141 = cond_br %243#1, %result_130 {handshake.bb = 15 : ui32, handshake.name = "cond_br70"} : <i1>, <>
    %trueResult_142, %falseResult_143 = cond_br %243#0, %244 {handshake.bb = 15 : ui32, handshake.name = "cond_br71"} : <i1>, <i32>
    sink %trueResult_142 {handshake.name = "sink23"} : <i32>
    %245 = mux %247#0 [%trueResult_96, %trueResult_106] {handshake.bb = 16 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %246 = mux %247#1 [%trueResult_98, %trueResult_108] {handshake.bb = 16 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_144, %index_145 = control_merge [%trueResult_100, %trueResult_110]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>, <>] to <>, <i1>
    %247:2 = fork [2] %index_145 {handshake.bb = 16 : ui32, handshake.name = "fork62"} : <i1>
    %248 = shli %245, %246 {handshake.bb = 16 : ui32, handshake.name = "shli0"} : <i32>
    %249 = br %248 {handshake.bb = 16 : ui32, handshake.name = "br17"} : <i32>
    %250 = br %result_144 {handshake.bb = 16 : ui32, handshake.name = "br18"} : <>
    %251 = mux %index_147 [%trueResult, %trueResult_4, %249] {handshake.bb = 17 : ui32, handshake.name = "mux31"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_146, %index_147 = control_merge [%trueResult_0, %trueResult_6, %250]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>] to <>, <i2>
    sink %result_146 {handshake.name = "sink24"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %251, %0#0 : <i32>, <>
  }
}

