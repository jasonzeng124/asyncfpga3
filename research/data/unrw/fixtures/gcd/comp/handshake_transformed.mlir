module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %6 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 0 : i32} : <>, <i32>
    %11 = cmpi eq, %8#1, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %12#2, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %12#0, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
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
    %23 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %24 = cmpi eq, %22, %23 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %25#0, %14#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %25#1, %16#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %26 = constant %17#1 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %25#3, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i1>
    %27 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %25#2, %17#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %29 = mux %33#0 [%trueResult_12, %falseResult_31] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %33#1 [%trueResult_14, %falseResult_33] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %33#2 [%28, %falseResult_35] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %falseResult_29]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %33:3 = fork [3] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %37:3 = fork [3] %36 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %38 = constant %37#2 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %39:5 = fork [5] %38 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <>
    %42 = shrsi %29, %39#4 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %43:3 = fork [3] %42 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %44 = shrsi %30, %39#3 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %46 = addi %32#1, %39#2 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %47 = ori %43#2, %45#2 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %48 = trunci %47 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %49 = constant %37#0 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = true} : <>, <i1>
    %50 = andi %48, %49 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %51 = constant %41#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %52 = cmpi ne, %50, %51 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %54 = shrsi %43#1, %39#1 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %56 = shrsi %45#1, %39#0 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %58 = addi %32#0, %35 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %60 = ori %55#2, %57#2 {handshake.bb = 3 : ui32, handshake.name = "ori2"} : <i32>
    %61 = trunci %60 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %62 = constant %37#1 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = true} : <>, <i1>
    %63 = andi %61, %62 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %64 = constant %41#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %65 = cmpi ne, %63, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i1>
    %66 = ori %53#0, %65 {handshake.bb = 3 : ui32, handshake.name = "ori3"} : <i1>
    %67:7 = fork [7] %66 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %68 = select %53#1[%46, %59#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %69 = select %53#2[%45#0, %57#1] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %70 = select %53#3[%43#0, %55#1] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %67#6, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink4"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %67#5, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink5"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %67#4, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink6"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %67#3, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %67#2, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink7"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %67#1, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink8"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %67#0, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink9"} : <i32>
    %71 = mux %74#0 [%27, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = mux %74#1 [%falseResult_15, %trueResult_24] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = mux %74#2 [%falseResult_13, %trueResult_26] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%falseResult_19, %trueResult_28]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %74:3 = fork [3] %index_37 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %75 = br %73 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %76 = br %71 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %77 = br %72 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %78 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %79 = mux %85#0 [%75, %falseResult_61] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %80:4 = fork [4] %79 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i32>
    %81 = trunci %80#0 {handshake.bb = 5 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %82 = constant %87#0 {handshake.bb = 5 : ui32, handshake.name = "constant30", value = true} : <>, <i1>
    %83 = mux %85#1 [%76, %falseResult_55] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %84 = mux %85#2 [%77, %falseResult_57] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%78, %falseResult_59]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %85:3 = fork [3] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %86 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %87:2 = fork [2] %86 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %88 = constant %87#1 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %89:2 = fork [2] %88 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %90 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %91 = cmpi slt, %80#3, %89#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %92 = andi %81, %82 {handshake.bb = 5 : ui32, handshake.name = "andi3"} : <i1>
    %93 = constant %90 {handshake.bb = 5 : ui32, handshake.name = "constant31", value = false} : <>, <i1>
    %94 = cmpi ne, %92, %93 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i1>
    %95 = ori %94, %91 {handshake.bb = 5 : ui32, handshake.name = "ori4"} : <i1>
    %96:5 = fork [5] %95 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %97 = shrsi %80#2, %89#0 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %96#4, %80#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %96#3, %83 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %96#2, %84 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %96#1, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %96#0, %97 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink11"} : <i32>
    %98 = merge %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %99 = merge %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %100 = merge %falseResult_49 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %102 = trunci %101#0 {handshake.bb = 6 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %103 = constant %105#0 {handshake.bb = 6 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %result_50, %index_51 = control_merge [%falseResult_47]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink12"} : <i1>
    %104 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %105:2 = fork [2] %104 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <>
    %106 = constant %105#1 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %107:2 = fork [2] %106 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %108 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %109 = cmpi slt, %101#3, %107#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %110 = andi %102, %103 {handshake.bb = 6 : ui32, handshake.name = "andi4"} : <i1>
    %111 = constant %108 {handshake.bb = 6 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %112 = cmpi ne, %110, %111 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i1>
    %113 = ori %112, %109 {handshake.bb = 6 : ui32, handshake.name = "ori5"} : <i1>
    %114:5 = fork [5] %113 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %115 = shrsi %101#2, %107#0 {handshake.bb = 6 : ui32, handshake.name = "shrsi5"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %114#4, %101#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink13"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %114#3, %98 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %114#2, %99 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %114#1, %result_50 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %trueResult_60, %falseResult_61 = cond_br %114#0, %115 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink14"} : <i32>
    %116 = mux %119#0 [%trueResult_40, %trueResult_52] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %117 = mux %119#1 [%trueResult_42, %trueResult_54] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = mux %119#2 [%trueResult_44, %trueResult_56] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%trueResult_46, %trueResult_58]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %119:3 = fork [3] %index_63 {handshake.bb = 7 : ui32, handshake.name = "fork31"} : <i1>
    %120 = br %118 {handshake.bb = 7 : ui32, handshake.name = "br8"} : <i32>
    %121 = br %117 {handshake.bb = 7 : ui32, handshake.name = "br9"} : <i32>
    %122 = br %116 {handshake.bb = 7 : ui32, handshake.name = "br10"} : <i32>
    %123 = br %result_62 {handshake.bb = 7 : ui32, handshake.name = "br11"} : <>
    %124 = mux %130#0 [%120, %falseResult_87] {handshake.bb = 8 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %125:4 = fork [4] %124 {handshake.bb = 8 : ui32, handshake.name = "fork32"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 8 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %127 = constant %132#0 {handshake.bb = 8 : ui32, handshake.name = "constant34", value = true} : <>, <i1>
    %128 = mux %130#1 [%121, %falseResult_81] {handshake.bb = 8 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %130#2 [%122, %falseResult_83] {handshake.bb = 8 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_64, %index_65 = control_merge [%123, %falseResult_85]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    %130:3 = fork [3] %index_65 {handshake.bb = 8 : ui32, handshake.name = "fork33"} : <i1>
    %131 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %132:2 = fork [2] %131 {handshake.bb = 8 : ui32, handshake.name = "fork34"} : <>
    %133 = constant %132#1 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %134:2 = fork [2] %133 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %135 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %136 = cmpi slt, %125#3, %134#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi9"} : <i32>
    %137 = andi %126, %127 {handshake.bb = 8 : ui32, handshake.name = "andi5"} : <i1>
    %138 = constant %135 {handshake.bb = 8 : ui32, handshake.name = "constant35", value = false} : <>, <i1>
    %139 = cmpi ne, %137, %138 {handshake.bb = 8 : ui32, handshake.name = "cmpi10"} : <i1>
    %140 = ori %139, %136 {handshake.bb = 8 : ui32, handshake.name = "ori6"} : <i1>
    %141:5 = fork [5] %140 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i1>
    %142 = shrsi %125#2, %134#0 {handshake.bb = 8 : ui32, handshake.name = "shrsi6"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %141#4, %125#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    sink %falseResult_67 {handshake.name = "sink15"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %141#3, %128 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %141#2, %129 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %141#1, %result_64 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <>
    %trueResult_74, %falseResult_75 = cond_br %141#0, %142 {handshake.bb = 8 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink16"} : <i32>
    %143 = merge %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "merge7"} : <i32>
    %144 = merge %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "merge8"} : <i32>
    %145 = merge %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "merge9"} : <i32>
    %146:4 = fork [4] %145 {handshake.bb = 9 : ui32, handshake.name = "fork37"} : <i32>
    %147 = trunci %146#0 {handshake.bb = 9 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %148 = constant %150#0 {handshake.bb = 9 : ui32, handshake.name = "constant36", value = true} : <>, <i1>
    %result_76, %index_77 = control_merge [%falseResult_73]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_77 {handshake.name = "sink17"} : <i1>
    %149 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %150:2 = fork [2] %149 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <>
    %151 = constant %150#1 {handshake.bb = 9 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %152:2 = fork [2] %151 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %153 = source {handshake.bb = 9 : ui32, handshake.name = "source13"} : <>
    %154 = cmpi slt, %146#3, %152#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi11"} : <i32>
    %155 = andi %147, %148 {handshake.bb = 9 : ui32, handshake.name = "andi6"} : <i1>
    %156 = constant %153 {handshake.bb = 9 : ui32, handshake.name = "constant37", value = false} : <>, <i1>
    %157 = cmpi ne, %155, %156 {handshake.bb = 9 : ui32, handshake.name = "cmpi12"} : <i1>
    %158 = ori %157, %154 {handshake.bb = 9 : ui32, handshake.name = "ori7"} : <i1>
    %159:5 = fork [5] %158 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i1>
    %160 = shrsi %146#2, %152#0 {handshake.bb = 9 : ui32, handshake.name = "shrsi7"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %159#4, %146#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    sink %falseResult_79 {handshake.name = "sink18"} : <i32>
    %trueResult_80, %falseResult_81 = cond_br %159#3, %143 {handshake.bb = 9 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %159#2, %144 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %159#1, %result_76 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %trueResult_86, %falseResult_87 = cond_br %159#0, %160 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %trueResult_86 {handshake.name = "sink19"} : <i32>
    %161 = mux %165#0 [%trueResult_66, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %162 = mux %165#1 [%trueResult_68, %trueResult_80] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %163 = mux %165#2 [%trueResult_70, %trueResult_82] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %164:2 = fork [2] %163 {handshake.bb = 10 : ui32, handshake.name = "fork41"} : <i32>
    %result_88, %index_89 = control_merge [%trueResult_72, %trueResult_84]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %165:3 = fork [3] %index_89 {handshake.bb = 10 : ui32, handshake.name = "fork42"} : <i1>
    %166 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %167 = constant %166 {handshake.bb = 10 : ui32, handshake.name = "constant18", value = 0 : i32} : <>, <i32>
    %168 = cmpi eq, %164#1, %167 {handshake.bb = 10 : ui32, handshake.name = "cmpi13"} : <i32>
    %169:4 = fork [4] %168 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_90, %falseResult_91 = cond_br %169#3, %161 {handshake.bb = 10 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %169#2, %162 {handshake.bb = 10 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    %trueResult_94, %falseResult_95 = cond_br %169#1, %result_88 {handshake.bb = 10 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_96, %falseResult_97 = cond_br %169#0, %164#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_96 {handshake.name = "sink20"} : <i32>
    %170 = mux %177#0 [%trueResult_112, %trueResult_126] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %171:2 = fork [2] %170 {handshake.bb = 11 : ui32, handshake.name = "fork44"} : <i32>
    %172 = mux %177#1 [%trueResult_114, %trueResult_128] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %173 = mux %177#2 [%trueResult_116, %trueResult_130] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %174:2 = fork [2] %173 {handshake.bb = 11 : ui32, handshake.name = "fork45"} : <i32>
    %175 = mux %177#3 [%trueResult_118, %trueResult_132] {handshake.bb = 11 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %176:2 = fork [2] %175 {handshake.bb = 11 : ui32, handshake.name = "fork46"} : <i32>
    %result_98, %index_99 = control_merge [%trueResult_120, %trueResult_134]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %177:4 = fork [4] %index_99 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %178 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %179 = constant %178 {handshake.bb = 11 : ui32, handshake.name = "constant19", value = 0 : i32} : <>, <i32>
    %180 = cmpi slt, %174#1, %176#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi14"} : <i32>
    %181 = select %180[%174#0, %176#0] {handshake.bb = 11 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %182 = cmpi eq, %171#1, %179 {handshake.bb = 11 : ui32, handshake.name = "cmpi15"} : <i32>
    %183:4 = fork [4] %182 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_100, %falseResult_101 = cond_br %183#3, %181 {handshake.bb = 11 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %183#2, %172 {handshake.bb = 11 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %183#1, %result_98 {handshake.bb = 11 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %trueResult_106, %falseResult_107 = cond_br %183#0, %171#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    sink %trueResult_106 {handshake.name = "sink21"} : <i32>
    %184 = mux %189#0 [%falseResult_97, %falseResult_107] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %185:2 = fork [2] %184 {handshake.bb = 12 : ui32, handshake.name = "fork49"} : <i32>
    %186 = mux %189#1 [%falseResult_91, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %187:2 = fork [2] %186 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i32>
    %188 = mux %189#2 [%falseResult_93, %falseResult_103] {handshake.bb = 12 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %result_108, %index_109 = control_merge [%falseResult_95, %falseResult_105]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %189:3 = fork [3] %index_109 {handshake.bb = 12 : ui32, handshake.name = "fork51"} : <i1>
    %190 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %191 = constant %190 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = -1 : i32} : <>, <i32>
    %192 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %193 = constant %192 {handshake.bb = 12 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %194 = subi %185#1, %187#1 {handshake.bb = 12 : ui32, handshake.name = "subi0"} : <i32>
    %195:3 = fork [3] %194 {handshake.bb = 12 : ui32, handshake.name = "fork52"} : <i32>
    %196 = cmpi sgt, %195#2, %191 {handshake.bb = 12 : ui32, handshake.name = "cmpi16"} : <i32>
    %197 = subi %193, %195#1 {handshake.bb = 12 : ui32, handshake.name = "subi1"} : <i32>
    %198 = select %196[%195#0, %197] {handshake.bb = 12 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %199 = br %198 {handshake.bb = 12 : ui32, handshake.name = "br12"} : <i32>
    %200 = br %188 {handshake.bb = 12 : ui32, handshake.name = "br13"} : <i32>
    %201 = br %185#0 {handshake.bb = 12 : ui32, handshake.name = "br14"} : <i32>
    %202 = br %187#0 {handshake.bb = 12 : ui32, handshake.name = "br15"} : <i32>
    %203 = br %result_108 {handshake.bb = 12 : ui32, handshake.name = "br16"} : <>
    %204 = mux %211#0 [%199, %falseResult_137] {handshake.bb = 13 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %205:4 = fork [4] %204 {handshake.bb = 13 : ui32, handshake.name = "fork53"} : <i32>
    %206 = trunci %205#0 {handshake.bb = 13 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %207 = constant %213#0 {handshake.bb = 13 : ui32, handshake.name = "constant38", value = true} : <>, <i1>
    %208 = mux %211#1 [%200, %falseResult_129] {handshake.bb = 13 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %209 = mux %211#2 [%201, %falseResult_131] {handshake.bb = 13 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %210 = mux %211#3 [%202, %falseResult_133] {handshake.bb = 13 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %result_110, %index_111 = control_merge [%203, %falseResult_135]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    %211:4 = fork [4] %index_111 {handshake.bb = 13 : ui32, handshake.name = "fork54"} : <i1>
    %212 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %213:2 = fork [2] %212 {handshake.bb = 13 : ui32, handshake.name = "fork55"} : <>
    %214 = constant %213#1 {handshake.bb = 13 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %215:2 = fork [2] %214 {handshake.bb = 13 : ui32, handshake.name = "fork56"} : <i32>
    %216 = source {handshake.bb = 13 : ui32, handshake.name = "source19"} : <>
    %217 = cmpi slt, %205#3, %215#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi17"} : <i32>
    %218 = andi %206, %207 {handshake.bb = 13 : ui32, handshake.name = "andi7"} : <i1>
    %219 = constant %216 {handshake.bb = 13 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %220 = cmpi ne, %218, %219 {handshake.bb = 13 : ui32, handshake.name = "cmpi18"} : <i1>
    %221 = ori %220, %217 {handshake.bb = 13 : ui32, handshake.name = "ori8"} : <i1>
    %222:6 = fork [6] %221 {handshake.bb = 13 : ui32, handshake.name = "fork57"} : <i1>
    %223 = shrsi %205#2, %215#0 {handshake.bb = 13 : ui32, handshake.name = "shrsi8"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %222#5, %205#1 {handshake.bb = 13 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    sink %falseResult_113 {handshake.name = "sink22"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %222#4, %208 {handshake.bb = 13 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %222#3, %209 {handshake.bb = 13 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_118, %falseResult_119 = cond_br %222#2, %210 {handshake.bb = 13 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_120, %falseResult_121 = cond_br %222#1, %result_110 {handshake.bb = 13 : ui32, handshake.name = "cond_br61"} : <i1>, <>
    %trueResult_122, %falseResult_123 = cond_br %222#0, %223 {handshake.bb = 13 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %trueResult_122 {handshake.name = "sink23"} : <i32>
    %224 = merge %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "merge10"} : <i32>
    %225 = merge %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "merge11"} : <i32>
    %226 = merge %falseResult_119 {handshake.bb = 14 : ui32, handshake.name = "merge12"} : <i32>
    %227 = merge %falseResult_123 {handshake.bb = 14 : ui32, handshake.name = "merge13"} : <i32>
    %228:4 = fork [4] %227 {handshake.bb = 14 : ui32, handshake.name = "fork58"} : <i32>
    %229 = trunci %228#0 {handshake.bb = 14 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %230 = constant %232#0 {handshake.bb = 14 : ui32, handshake.name = "constant40", value = true} : <>, <i1>
    %result_124, %index_125 = control_merge [%falseResult_121]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>] to <>, <i1>
    sink %index_125 {handshake.name = "sink24"} : <i1>
    %231 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %232:2 = fork [2] %231 {handshake.bb = 14 : ui32, handshake.name = "fork59"} : <>
    %233 = constant %232#1 {handshake.bb = 14 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %234:2 = fork [2] %233 {handshake.bb = 14 : ui32, handshake.name = "fork60"} : <i32>
    %235 = source {handshake.bb = 14 : ui32, handshake.name = "source21"} : <>
    %236 = cmpi slt, %228#3, %234#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi19"} : <i32>
    %237 = andi %229, %230 {handshake.bb = 14 : ui32, handshake.name = "andi8"} : <i1>
    %238 = constant %235 {handshake.bb = 14 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %239 = cmpi ne, %237, %238 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i1>
    %240 = ori %239, %236 {handshake.bb = 14 : ui32, handshake.name = "ori9"} : <i1>
    %241:6 = fork [6] %240 {handshake.bb = 14 : ui32, handshake.name = "fork61"} : <i1>
    %242 = shrsi %228#2, %234#0 {handshake.bb = 14 : ui32, handshake.name = "shrsi9"} : <i32>
    %trueResult_126, %falseResult_127 = cond_br %241#5, %228#1 {handshake.bb = 14 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %falseResult_127 {handshake.name = "sink25"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %241#4, %224 {handshake.bb = 14 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    %trueResult_130, %falseResult_131 = cond_br %241#3, %225 {handshake.bb = 14 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %241#2, %226 {handshake.bb = 14 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    %trueResult_134, %falseResult_135 = cond_br %241#1, %result_124 {handshake.bb = 14 : ui32, handshake.name = "cond_br67"} : <i1>, <>
    %trueResult_136, %falseResult_137 = cond_br %241#0, %242 {handshake.bb = 14 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink26"} : <i32>
    %243 = mux %245#0 [%trueResult_90, %trueResult_100] {handshake.bb = 15 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %244 = mux %245#1 [%trueResult_92, %trueResult_102] {handshake.bb = 15 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_138, %index_139 = control_merge [%trueResult_94, %trueResult_104]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>, <>] to <>, <i1>
    %245:2 = fork [2] %index_139 {handshake.bb = 15 : ui32, handshake.name = "fork62"} : <i1>
    %246 = shli %243, %244 {handshake.bb = 15 : ui32, handshake.name = "shli0"} : <i32>
    %247 = br %246 {handshake.bb = 15 : ui32, handshake.name = "br17"} : <i32>
    %248 = br %result_138 {handshake.bb = 15 : ui32, handshake.name = "br18"} : <>
    %249 = mux %index_141 [%trueResult, %trueResult_4, %247] {handshake.bb = 16 : ui32, handshake.name = "mux31"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_140, %index_141 = control_merge [%trueResult_0, %trueResult_6, %248]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>, <>, <>] to <>, <i2>
    sink %result_140 {handshake.name = "sink27"} : <>
    end {handshake.bb = 16 : ui32, handshake.name = "end0"} %249, %0#0 : <i32>, <>
  }
}

